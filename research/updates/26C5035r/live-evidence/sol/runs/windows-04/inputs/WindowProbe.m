#import <AppKit/AppKit.h>
#import <ApplicationServices/ApplicationServices.h>
#import <QuartzCore/QuartzCore.h>
#import <ScreenCaptureKit/ScreenCaptureKit.h>
#import <CommonCrypto/CommonDigest.h>
#import <objc/message.h>
#import <objc/runtime.h>
#include <dlfcn.h>
#include <unistd.h>

static NSArray<NSWindow *> *owned;
static int32_t (*connectionID)(void);
static CFTypeRef (*createTransaction)(int32_t);
static void (*commitTransaction)(CFTypeRef, int32_t);
static void (*setOccludes)(CFTypeRef, uint32_t, bool);
static void (*setNoncomp)(CFTypeRef, uint32_t, bool);
static CGError (*isOrdered)(int32_t, uint32_t, uint8_t *);
static pid_t targetPID;
static NSArray<NSNumber *> *allowedIDs;
static NSString *captureDirectory;
static CALayer *gainLayer;
static CALayer *exclusionLayer;
static BOOL reportedReady;

@interface ResearchHelpTagWindow : NSWindow
@end
@implementation ResearchHelpTagWindow
- (NSString *)accessibilityRole { return NSAccessibilityHelpTagRole; }
@end

@interface ResearchColorView : NSView
@property BOOL changed;
@property NSUInteger drawCount;
@end
@implementation ResearchColorView
- (BOOL)isOpaque { return YES; }
- (void)drawRect:(NSRect)dirtyRect {
    self.drawCount++;
    [(self.changed ? NSColor.systemPurpleColor : NSColor.systemOrangeColor) setFill];
    NSRectFill(dirtyRect);
}
@end

static void EmitWindow(NSDictionary *value) {
    NSError *error = nil;
    NSData *data = [NSJSONSerialization dataWithJSONObject:value options:0 error:&error];
    if (!data) { fprintf(stderr, "%s\n", error.description.UTF8String); exit(20); }
    fwrite(data.bytes, 1, data.length, stdout);
    fputc('\n', stdout);
    fflush(stdout);
}

static NSArray *Rectangle(NSRect r) {
    return @[@(r.origin.x), @(r.origin.y), @(r.size.width), @(r.size.height)];
}

static NSDictionary *ServerState(uint32_t wid) {
    NSArray *list = CFBridgingRelease(CGWindowListCopyWindowInfo(kCGWindowListOptionIncludingWindow, wid));
    NSDictionary *info = list.count == 1 ? list[0] : nil;
    uint8_t ordered = 0;
    CGError status = isOrdered(connectionID(), wid, &ordered);
    return @{@"wid":@(wid), @"owner_matches":@([info[(id)kCGWindowOwnerPID] intValue] == targetPID && [info[(id)kCGWindowNumber] unsignedIntValue] == wid),
             @"info":info ?: NSNull.null, @"ordered_status":@(status), @"ordered":@(ordered)};
}

static NSDictionary *State(void) {
    NSMutableArray *native = [NSMutableArray array];
    for (NSWindow *window in owned) {
        [native addObject:@{@"wid":@(window.windowNumber), @"native_frame":Rectangle(window.frame),
                           @"content_bounds":Rectangle(window.contentView.bounds), @"visible":@(window.visible),
                           @"accessibility_role":window.accessibilityRole, @"draw_count":@(((ResearchColorView *)window.contentView).drawCount),
                           @"level":@(window.level), @"alpha":@(window.alphaValue), @"miniaturized":@(window.miniaturized)}];
    }
    NSMutableArray *server = [NSMutableArray array];
    for (NSNumber *wid in allowedIDs) [server addObject:ServerState(wid.unsignedIntValue)];
    return @{@"pid":@(getpid()), @"cid":@(connectionID()), @"target_pid":@(targetPID),
             @"native":native, @"server":server, @"ax_trusted":@(AXIsProcessTrusted())};
}

static void ReportVisibleOwner(void) {
    if (reportedReady || owned.count != 2) return;
    for (NSWindow *window in owned) if (!(window.occlusionState & NSWindowOcclusionStateVisible)) return;
    NSDictionary *state = State();
    for (NSDictionary *server in state[@"server"]) if (![server[@"owner_matches"] boolValue]) {
        EmitWindow(@{@"error":@"visible_window_not_published", @"state":state});
        return;
    }
    reportedReady = YES;
    EmitWindow(@{@"op":@"ready", @"readiness":@"all owned windows received visible occlusion state and have matching CGWindow publication", @"state":state});
}

static BOOL HasEncoding(id receiver, NSString *name, const char *encoding) {
    Method method = class_getInstanceMethod([receiver class], NSSelectorFromString(name));
    return method && strcmp(method_getTypeEncoding(method), encoding) == 0;
}

static BOOL EnsureLayers(void) {
    if (gainLayer && exclusionLayer) return YES;
    Class gain = NSClassFromString(@"CAGainMapLayer");
    Class exclusion = NSClassFromString(@"CAGainMapExclusionLayer");
    if (!gain || !exclusion || ![gain isSubclassOfClass:CALayer.class] || ![exclusion isSubclassOfClass:CALayer.class]) return NO;
    gainLayer = [gain layer]; exclusionLayer = [exclusion layer];
    if (!HasEncoding(gainLayer, @"setRenderMode:", "v24@0:8@16") || !HasEncoding(gainLayer, @"renderMode", "@16@0:8")) return NO;
    if (!HasEncoding(gainLayer, @"setMaskableByExclusionLayers:", "v20@0:8B16") || !HasEncoding(gainLayer, @"maskableByExclusionLayers", "B16@0:8")) return NO;
    ((void (*)(id, SEL, BOOL))objc_msgSend)(gainLayer, NSSelectorFromString(@"setMaskableByExclusionLayers:"), YES);
    gainLayer.frame = CGRectMake(60, 50, 180, 140);
    gainLayer.backgroundColor = NSColor.systemGreenColor.CGColor;
    ((void (*)(id, SEL, id))objc_msgSend)(gainLayer, NSSelectorFromString(@"setRenderMode:"), @"none");
    exclusionLayer.frame = CGRectMake(60, 50, 90, 140);
    exclusionLayer.hidden = YES;
    [owned[0].contentView.layer addSublayer:gainLayer];
    [owned[0].contentView.layer addSublayer:exclusionLayer];
    return YES;
}

static void Capture(NSDictionary *request) {
    uint32_t wid = [request[@"wid"] unsignedIntValue];
    NSString *name = request[@"name"];
    if (![allowedIDs containsObject:@(wid)] || ![ServerState(wid)[@"owner_matches"] boolValue] ||
        !name.length || ![name.lastPathComponent isEqual:name] || ![name.pathExtension isEqual:@"png"]) {
        EmitWindow(@{@"error":@"invalid_capture_target_or_name"}); exit(32);
    }
    if (!CGPreflightScreenCaptureAccess()) { EmitWindow(@{@"error":@"capture_permission_absent"}); exit(33); }
    [SCShareableContent getShareableContentExcludingDesktopWindows:YES onScreenWindowsOnly:NO completionHandler:^(SCShareableContent *content, NSError *error) {
        SCWindow *selected = nil;
        for (SCWindow *candidate in content.windows)
            if (candidate.windowID == wid && candidate.owningApplication.processID == targetPID) selected = candidate;
        if (error || !selected) {
            EmitWindow(@{@"error":error.description ?: @"capture_window_not_found", @"request":request[@"request"]});
            return;
        }
        SCContentFilter *filter = [[SCContentFilter alloc] initWithDesktopIndependentWindow:selected];
        SCStreamConfiguration *config = [SCStreamConfiguration new];
        config.width = (size_t)selected.frame.size.width;
        config.height = (size_t)selected.frame.size.height;
        config.showsCursor = NO;
        config.ignoreShadowsSingleWindow = YES;
        [SCScreenshotManager captureImageWithFilter:filter configuration:config completionHandler:^(CGImageRef image, NSError *captureError) {
            NSMutableDictionary *result = [@{@"op":@"capture", @"request":request[@"request"], @"wid":@(wid)} mutableCopy];
            if (!image || captureError) result[@"error"] = captureError.description ?: @"empty_capture";
            else {
                size_t width = CGImageGetWidth(image), height = CGImageGetHeight(image);
                if (!width || !height || width != config.width || height != config.height || width > SIZE_MAX / 4 / height) { result[@"error"] = @"capture_dimensions_do_not_match_requested_fixture_image"; }
                else {
                    NSMutableData *pixels = [NSMutableData dataWithLength:width * height * 4];
                    CGColorSpaceRef space = CGColorSpaceCreateDeviceRGB();
                    CGContextRef ctx = CGBitmapContextCreate(pixels.mutableBytes, width, height, 8, width * 4, space, kCGImageAlphaPremultipliedLast | kCGBitmapByteOrder32Big);
                    CGColorSpaceRelease(space);
                    if (!ctx) { result[@"error"] = @"capture_bitmap_creation_failed"; }
                    else {
                        CGContextDrawImage(ctx, CGRectMake(0, 0, width, height), image);
                        CGContextRelease(ctx);
                        unsigned char hash[CC_SHA256_DIGEST_LENGTH];
                        CC_SHA256(pixels.bytes, (CC_LONG)pixels.length, hash);
                        NSMutableString *hex = [NSMutableString string];
                        for (NSUInteger index = 0; index < sizeof(hash); index++) [hex appendFormat:@"%02x", hash[index]];
                        NSBitmapImageRep *rep = [[NSBitmapImageRep alloc] initWithCGImage:image];
                        NSData *png = [rep representationUsingType:NSBitmapImageFileTypePNG properties:@{}];
                        NSString *path = [captureDirectory stringByAppendingPathComponent:name];
                        NSError *writeError = nil;
                        if (!png || ![png writeToFile:path options:NSDataWritingAtomic error:&writeError]) result[@"error"] = writeError.description ?: @"png_encoding_failed";
                        else {
                            result[@"path"] = path;
                            result[@"pixel_sha256"] = hex;
                            result[@"width"] = @(width); result[@"height"] = @(height);
                            result[@"scope"] = @"fixture-only captured RGBA image; not a hardware gain-map/scanout measurement";
                        }
                    }
                }
            }
            dispatch_async(dispatch_get_main_queue(), ^{ result[@"state"] = State(); EmitWindow(result); });
        }];
    }];
}

static void Command(NSDictionary *request) {
    NSString *op = request[@"op"];
    NSMutableDictionary *response = [NSMutableDictionary dictionary];
    if ([op isEqual:@"capture"]) { Capture(request); return; }
    if ([op isEqual:@"layer-mode"]) {
        if (!owned.count || !EnsureLayers()) { EmitWindow(@{@"error":@"gainmap_layers_unavailable"}); exit(34); }
        NSString *mode = request[@"mode"];
        if (![@[@"none", @"gainBorder", @"gainFill", @"gainBorderRenderFill"] containsObject:mode]) exit(35);
        [CATransaction begin];
        [CATransaction setDisableActions:YES];
        ((void (*)(id, SEL, id))objc_msgSend)(gainLayer, NSSelectorFromString(@"setRenderMode:"), mode);
        exclusionLayer.hidden = ![request[@"exclude"] boolValue];
        [CATransaction commit];
        [CATransaction flush];
        response[@"mode_readback"] = ((id (*)(id, SEL))objc_msgSend)(gainLayer, NSSelectorFromString(@"renderMode"));
        response[@"maskable_readback"] = @(((BOOL (*)(id, SEL))objc_msgSend)(gainLayer, NSSelectorFromString(@"maskableByExclusionLayers")));
        response[@"exclusion_hidden"] = @(exclusionLayer.hidden);
    } else if ([op isEqual:@"color-control"]) {
        if (!owned.count) exit(36);
        [CATransaction begin];
        [CATransaction setDisableActions:YES];
        ResearchColorView *view = (ResearchColorView *)owned[0].contentView;
        view.changed = [request[@"changed"] boolValue];
        view.needsDisplay = YES;
        [view displayIfNeeded];
        [CATransaction commit];
        [CATransaction flush];
    } else if ([op isEqual:@"set"]) {
        uint32_t wid = [request[@"wid"] unsignedIntValue];
        if (![allowedIDs containsObject:@(wid)] || ![ServerState(wid)[@"owner_matches"] boolValue]) {
            EmitWindow(@{@"error":@"target_ownership_mismatch"}); exit(21);
        }
        NSString *property = request[@"property"];
        BOOL occludes = [property isEqual:@"occludes"];
        if (!occludes && ![property isEqual:@"noncomp"]) { EmitWindow(@{@"error":@"unknown_property"}); exit(22); }
        response[@"before"] = State();
        CFTypeRef transaction = createTransaction(connectionID());
        if (!transaction) { EmitWindow(@{@"error":@"transaction_creation_failed"}); exit(23); }
        bool enabled = [request[@"enabled"] boolValue];
        if (occludes) setOccludes(transaction, wid, enabled);
        else setNoncomp(transaction, wid, enabled);
        commitTransaction(transaction, 0);
        CFRelease(transaction);
        response[@"submission"] = @{@"property":property, @"wid":@(wid), @"enabled":@(enabled),
                                    @"acceptance_status":@"unavailable: setter and commit used as void",
                                    @"gainmap_flag_readback":@"unavailable; geometry is not flag readback"};
    } else if ([op isEqual:@"native-control"]) {
        if (!owned.count) { EmitWindow(@{@"error":@"native_control_requires_owner"}); exit(24); }
        NSWindow *window = owned[0];
        NSRect original = window.frame;
        NSRect changed = original;
        changed.size.width += [request[@"delta"] doubleValue];
        [window setFrame:changed display:YES];
        response[@"control_changed"] = State();
        [window setFrame:original display:YES];
    } else if ([op isEqual:@"quit"]) {
        for (NSWindow *window in owned) [window close];
        response[@"closed_owned_windows"] = @(owned.count);
    } else if (![op isEqual:@"state"]) { EmitWindow(@{@"error":@"unknown_operation"}); exit(25); }
    response[@"state"] = State();
    response[@"request"] = request[@"request"];
    response[@"op"] = op;
    EmitWindow(response);
    if ([op isEqual:@"quit"]) [NSApp terminate:nil];
}

int main(int argc, const char **argv) {
    @autoreleasepool {
        NSApplication *app = NSApplication.sharedApplication;
        [app setActivationPolicy:NSApplicationActivationPolicyAccessory];
        void *sky = dlopen("/System/Library/PrivateFrameworks/SkyLight.framework/SkyLight", RTLD_NOW);
        if (!sky) return 26;
        connectionID = dlsym(sky, "SLSMainConnectionID");
        createTransaction = dlsym(sky, "SLSTransactionCreate");
        commitTransaction = dlsym(sky, "SLSTransactionCommit");
        setOccludes = dlsym(sky, "SLSTransactionSetWindowGainMapFullyOccludesContent");
        setNoncomp = dlsym(sky, "SLSTransactionSetWindowSupportsNonCompositingGainMapMode");
        isOrdered = dlsym(sky, "SLSWindowIsOrderedIn");
        if (!connectionID || !createTransaction || !commitTransaction || !setOccludes || !setNoncomp || !isOrdered) return 27;
        if (argc == 2) {
            captureDirectory = @(argv[1]);
            NSMutableArray *windows = [NSMutableArray array];
            NSMutableArray *ids = [NSMutableArray array];
            targetPID = getpid();
            for (NSUInteger index = 0; index < 2; index++) {
                NSRect rect = NSMakeRect(80 + index * 400, 120, 340, 240);
                NSWindow *window = [[ResearchHelpTagWindow alloc] initWithContentRect:rect
                    styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable | NSWindowStyleMaskMiniaturizable | NSWindowStyleMaskResizable
                    backing:NSBackingStoreBuffered defer:NO];
                window.releasedWhenClosed = NO;
                window.animationBehavior = NSWindowAnimationBehaviorNone;
                window.title = [NSString stringWithFormat:@"New API SIP-on fixture %@", index ? @"sentinel" : @"target"];
                window.backgroundColor = index ? NSColor.systemBlueColor : NSColor.systemOrangeColor;
                window.contentView = [[ResearchColorView alloc] initWithFrame:NSMakeRect(0, 0, rect.size.width, rect.size.height)];
                window.contentView.wantsLayer = YES;
                window.hasShadow = NO;
                [window orderFront:nil];
                [windows addObject:window];
                [ids addObject:@(window.windowNumber)];
            }
            owned = windows;
            allowedIDs = ids;
        } else if (argc == 5) {
            captureDirectory = @(argv[4]);
            targetPID = (pid_t)strtol(argv[1], NULL, 10);
            allowedIDs = @[@(strtoul(argv[2], NULL, 10)), @(strtoul(argv[3], NULL, 10))];
            if (targetPID <= 0 || targetPID == getpid()) return 28;
            for (NSNumber *wid in allowedIDs) if (![ServerState(wid.unsignedIntValue)[@"owner_matches"] boolValue]) return 29;
        } else return 30;
        [app finishLaunching];
        if (owned.count) {
            [[NSNotificationCenter defaultCenter] addObserverForName:NSWindowDidChangeOcclusionStateNotification object:nil queue:NSOperationQueue.mainQueue
                usingBlock:^(NSNotification *notification) { (void)notification; ReportVisibleOwner(); }];
            ReportVisibleOwner();
        } else EmitWindow(@{@"op":@"ready", @"state":State()});
        [NSThread detachNewThreadWithBlock:^{
            char *line = NULL;
            size_t capacity = 0;
            while (getline(&line, &capacity, stdin) != -1) {
                @autoreleasepool {
                    NSDictionary *request = [NSJSONSerialization JSONObjectWithData:[NSData dataWithBytes:line length:strlen(line)] options:0 error:NULL];
                    if (![request isKindOfClass:NSDictionary.class]) exit(31);
                    dispatch_sync(dispatch_get_main_queue(), ^{ Command(request); });
                }
            }
            free(line);
            dispatch_async(dispatch_get_main_queue(), ^{ for (NSWindow *window in owned) [window close]; [NSApp terminate:nil]; });
        }];
        [app run];
    }
    return 0;
}
