#import "ResizeSPI.h"
#import <dlfcn.h>
#import <objc/runtime.h>
#include <unistd.h>

static pid_t targetPID;
static id retainedClient;
static NSArray *retainedNativeObjects;

@interface NSObject (ResizeTransactionContract)
- (id)initWithWindowID:(NSString *)identifier tilingPosition:(NSUInteger)position;
+ (id)actionForRequestTilingPositionActionInfo:(id)info fences:(id)fences;
- (void)addAction:(id)action;
- (void)performWindowTransaction:(id)transaction;
@end

static NSArray *serverState(NSArray<NSNumber *> *ids, BOOL allowUnpublished) {
    NSMutableArray *result = [NSMutableArray array];
    for (NSNumber *number in ids) {
        NSArray *info = CFBridgingRelease(CGWindowListCopyWindowInfo(kCGWindowListOptionIncludingWindow, number.unsignedIntValue));
        if (!info.count && allowUnpublished) {
            [result addObject:@{@"wid":number, @"unpublished":@YES}];
            continue;
        }
        if (info.count != 1 || [info[0][(id)kCGWindowOwnerPID] intValue] != targetPID) exit(50);
        [result addObject:@{@"wid":number, @"owner_pid":info[0][(id)kCGWindowOwnerPID],
                           @"bounds":info[0][(id)kCGWindowBounds], @"layer":info[0][(id)kCGWindowLayer],
                           @"sls_bounds":ReadResizeBounds(number.unsignedIntValue)}];
    }
    return result;
}

static NSDictionary *setAX(NSArray<NSNumber *> *ids, NSArray<NSArray<NSNumber *> *> *rectangles) {
    if (ids.count != rectangles.count) exit(66);
    if (!AXIsProcessTrusted()) exit(51);
    AXUIElementRef app = AXUIElementCreateApplication(targetPID);
    CFTypeRef raw = NULL;
    AXError listError = AXUIElementCopyAttributeValue(app, kAXWindowsAttribute, &raw);
    if (listError != kAXErrorSuccess || !raw || CFGetTypeID(raw) != CFArrayGetTypeID()) exit(52);
    NSArray *elements = (__bridge NSArray *)raw;
    void *handle = dlopen("/System/Library/Frameworks/ApplicationServices.framework/ApplicationServices", RTLD_NOW | RTLD_LOCAL);
    AXError (*getWindow)(AXUIElementRef, CGWindowID *) = handle ? dlsym(handle, "_AXUIElementGetWindow") : NULL;
    if (!getWindow) exit(53);
    NSMutableArray *results = [NSMutableArray array];
    for (NSUInteger i = 0; i < ids.count; i++) {
        AXUIElementRef matched = NULL;
        for (id element in elements) {
            CGWindowID wid = 0;
            if (getWindow((__bridge AXUIElementRef)element, &wid) == kAXErrorSuccess && wid == ids[i].unsignedIntValue) {
                if (matched) exit(54);
                matched = (__bridge AXUIElementRef)element;
            }
        }
        if (!matched) exit(55);
        CGSize size = CGSizeMake(rectangles[i][2].doubleValue, rectangles[i][3].doubleValue);
        AXValueRef value = AXValueCreate(kAXValueCGSizeType, &size);
        if (!value) exit(56);
        Boolean settable = false;
        AXError query = AXUIElementIsAttributeSettable(matched, kAXSizeAttribute, &settable);
        AXError error = AXUIElementSetAttributeValue(matched, kAXSizeAttribute, value);
        [results addObject:@{@"wid":ids[i], @"setter_error":@(error), @"settable_error":@(query), @"settable":@(settable)}];
        CFRelease(value);
    }
    CFRelease(raw);
    CFRelease(app);
    return @{@"per_window_results":results, @"mode":@"individual synchronous public AXSize setters"};
}

static NSDictionary *nativeTile(NSString *identifier) {
    if (![identifier isKindOfClass:NSString.class] || !identifier.length) exit(57);
    if (!dlopen("/System/Library/PrivateFrameworks/WindowManagement.framework/WindowManagement", RTLD_NOW | RTLD_LOCAL)) {
        return @{@"submitted":@NO, @"inconclusive":@"WindowManagement library unavailable"};
    }
    NSDictionary *contracts = @{
        @"WMWindowTransaction":@{@"init":@"@16@0:8", @"addAction:":@"v24@0:8@16"},
        @"WMClientWindowManager":@{@"init":@"@16@0:8", @"performWindowTransaction:":@"v24@0:8@16"},
        @"_WMRequestTilingPositionActionInfo":@{@"initWithWindowID:tilingPosition:":@"@32@0:8@16Q24"}
    };
    for (NSString *name in contracts) {
        for (NSString *selector in contracts[name]) {
            Method method = class_getInstanceMethod(NSClassFromString(name), NSSelectorFromString(selector));
            if (!method || strcmp(method_getTypeEncoding(method), [contracts[name][selector] UTF8String])) {
                return @{@"submitted":@NO, @"inconclusive":@"Native method ABI contract unavailable", @"class":name, @"selector":selector};
            }
        }
    }
    Method factory = class_getClassMethod(NSClassFromString(@"WMWindowTransactionAction"), @selector(actionForRequestTilingPositionActionInfo:fences:));
    if (!factory || strcmp(method_getTypeEncoding(factory), "@32@0:8@16@24")) {
        return @{@"submitted":@NO, @"inconclusive":@"Native action factory ABI contract unavailable"};
    }
    retainedClient = [[NSClassFromString(@"WMClientWindowManager") alloc] init];
    id tx = [[NSClassFromString(@"WMWindowTransaction") alloc] init];
    id request = [[NSClassFromString(@"_WMRequestTilingPositionActionInfo") alloc] initWithWindowID:identifier tilingPosition:2];
    id action = [NSClassFromString(@"WMWindowTransactionAction") actionForRequestTilingPositionActionInfo:request fences:nil];
    if (!retainedClient || !tx || !request || !action) {
        return @{@"submitted":@NO, @"inconclusive":@"native request object construction failed"};
    }
    retainedNativeObjects = @[retainedClient, tx, request, action];
    [tx addAction:action];
    [retainedClient performWindowTransaction:tx];
    return @{@"submitted":@YES, @"identifier":identifier, @"position":@2, @"return_contract":@"void; no acceptance acknowledgement"};
}

static void command(NSDictionary *value) {
    NSString *op = value[@"op"];
    if ([op isEqual:@"quit"]) {
        EmitResizeJSON(@{@"operation":op, @"pid":@(getpid()), @"request":value[@"request"]});
        [NSApp terminate:nil];
        return;
    }
    NSArray<NSNumber *> *ids = value[@"ids"];
    if (![ids isKindOfClass:NSArray.class] || !ids.count || ids.count > 3) exit(61);
    NSArray *before = serverState(ids, [op isEqual:@"state"]);
    id extra = nil;
    if ([op isEqual:@"ax"]) extra = setAX(ids, value[@"rectangles"]);
    else if ([op isEqual:@"private"]) extra = ApplyResizeSPI(value[@"operation"], ids, value[@"rectangles"]);
    else if ([op isEqual:@"nativeTile"]) extra = nativeTile(value[@"identifier"]);
    else if (![op isEqual:@"state"]) exit(62);
    EmitResizeJSON(@{@"operation":op, @"pid":@(getpid()), @"target_pid":@(targetPID),
                     @"cid":@(ResizeConnectionID()), @"ax_trusted":@(AXIsProcessTrusted()),
                     @"before":before, @"after":serverState(ids, [op isEqual:@"state"]), @"extra":extra ?: NSNull.null,
                     @"request":value[@"request"]});
}

int main(int argc, const char **argv) {
    @autoreleasepool {
        if (argc != 2) return 63;
        targetPID = (pid_t)strtol(argv[1], NULL, 10);
        if (targetPID <= 0 || targetPID == getpid()) return 64;
        setbuf(stdout, NULL);
        NSApplication *app = NSApplication.sharedApplication;
        [app setActivationPolicy:NSApplicationActivationPolicyProhibited];
        [app finishLaunching];
        EmitResizeJSON(@{@"operation":@"ready", @"pid":@(getpid()), @"target_pid":@(targetPID),
                         @"cid":@(ResizeConnectionID()), @"ax_trusted":@(AXIsProcessTrusted())});
        [NSThread detachNewThreadWithBlock:^{
            char *line = NULL;
            size_t capacity = 0;
            while (getline(&line, &capacity, stdin) != -1) {
                @autoreleasepool {
                    NSDictionary *value = [NSJSONSerialization JSONObjectWithData:[NSData dataWithBytes:line length:strlen(line)] options:0 error:NULL];
                    if (![value isKindOfClass:NSDictionary.class]) exit(65);
                    dispatch_sync(dispatch_get_main_queue(), ^{ command(value); });
                }
            }
            free(line);
            dispatch_async(dispatch_get_main_queue(), ^{ [NSApp terminate:nil]; });
        }];
        [app run];
    }
    return 0;
}
