#import <AppKit/AppKit.h>
#import <ScreenCaptureKit/ScreenCaptureKit.h>
#import <QuartzCore/QuartzCore.h>
#import <mach/mach_time.h>

@interface SCShareableContent (G2Private)
+ (void)fetchWindowForWindowID:(uint32_t)windowID withCompletionHandler:(void (^)(SCWindow *window, NSError *error))handler;
+ (SCWindow *)getWindowForWindowId:(uint32_t)windowID;
+ (void)fetchShareableContentWithOption:(uint32_t)option windowID:(uint32_t)windowID transactionID:(id)transactionID completionHandler:(void (^)(SCShareableContent *content, NSError *error))handler;
@end

@interface SCContentFilter (G2Private)
- (instancetype)initWithWindowId:(uint32_t)windowID;
@end

static int outcome = 1;
static const double kDeadlineSeconds = 10;

static double msBetween(uint64_t a, uint64_t b) {
    static mach_timebase_info_data_t tb;
    if (!tb.denom) mach_timebase_info(&tb);
    return (double)(b - a) * tb.numer / tb.denom / 1e6;
}

static NSDictionary *stats(NSArray<NSNumber *> *values) {
    if (values.count == 0) return @{@"n": @0};
    NSArray<NSNumber *> *s = [values sortedArrayUsingSelector:@selector(compare:)];
    NSUInteger n = s.count;
    double sum = 0;
    for (NSNumber *v in s) sum += v.doubleValue;
    double median = n % 2 ? s[n / 2].doubleValue : (s[n / 2 - 1].doubleValue + s[n / 2].doubleValue) / 2;
    NSUInteger p90 = (NSUInteger)ceil(0.9 * n) - 1;
    return @{@"n": @(n), @"median_ms": @(median), @"p90_ms": s[p90], @"mean_ms": @(sum / n),
             @"min_ms": s.firstObject, @"max_ms": s.lastObject};
}

@interface PatternView : NSView
@end
@implementation PatternView
- (BOOL)isOpaque { return YES; }
- (void)drawRect:(NSRect)dirtyRect {
    NSArray<NSColor *> *colors = @[
        [NSColor colorWithSRGBRed:1 green:0 blue:0 alpha:1], [NSColor colorWithSRGBRed:0 green:1 blue:0 alpha:1],
        [NSColor colorWithSRGBRed:0 green:0 blue:1 alpha:1], [NSColor colorWithSRGBRed:1 green:1 blue:0 alpha:1]
    ];
    for (NSUInteger i = 0; i < 4; i++) {
        [colors[i] setFill];
        NSRectFill(NSMakeRect((i % 2) * 160, (i / 2) * 100, 160, 100));
    }
}
@end

@interface BenchPanel : NSPanel
@end
@implementation BenchPanel
- (BOOL)canBecomeKeyWindow { return NO; }
- (BOOL)canBecomeMainWindow { return NO; }
- (NSRect)constrainFrameRect:(NSRect)frameRect toScreen:(NSScreen *)screen { return frameRect; }
@end

@interface Bench : NSObject <NSApplicationDelegate>
@property BenchPanel *panel;
@property NSString *output;
@property NSString *mode;
@property NSUInteger iterations;
@property uint32_t ownID;
@property CGFloat scale;
@property NSMutableDictionary *result;
@property dispatch_queue_t worker;
@property BOOL finished;
@end

@implementation Bench

- (void)finish:(NSString *)reason success:(BOOL)success {
    dispatch_async(dispatch_get_main_queue(), ^{
        if (self.finished) return;
        self.finished = YES;
        [self.panel orderOut:nil];
        self.result[@"reason"] = reason;
        self.result[@"success"] = @(success);
        self.result[@"cleanup_panel_visible"] = @(self.panel.isVisible);
        self.result[@"permission_requested"] = @NO;
        self.result[@"external_input_posted"] = @NO;
        NSData *json = [NSJSONSerialization dataWithJSONObject:self.result options:NSJSONWritingPrettyPrinted | NSJSONWritingSortedKeys error:nil];
        [json writeToFile:[self.output stringByAppendingPathComponent:[NSString stringWithFormat:@"result-%@.json", self.mode]] atomically:YES];
        outcome = success ? 0 : 2;
        [NSApp stop:nil];
        [NSApp postEvent:[NSEvent otherEventWithType:NSEventTypeApplicationDefined location:NSZeroPoint modifierFlags:0 timestamp:0 windowNumber:0 context:nil subtype:0 data1:0 data2:0] atStart:YES];
    });
}

- (void)applicationDidFinishLaunching:(NSNotification *)notification {
    self.result = [NSMutableDictionary dictionary];
    self.result[@"mode"] = self.mode;
    self.result[@"screen_capture_permission_preflight"] = @(CGPreflightScreenCaptureAccess());
    if (!CGPreflightScreenCaptureAccess()) { [self finish:@"no Screen Recording permission (preflight false); not requested" success:NO]; return; }
    NSScreen *screen = NSScreen.screens.firstObject;
    if (!screen) { [self finish:@"no screen" success:NO]; return; }
    self.scale = screen.backingScaleFactor;
    NSRect visible = screen.visibleFrame;
    self.panel = [[BenchPanel alloc] initWithContentRect:NSMakeRect(NSMinX(visible) + 60, NSMinY(visible) + 60, 320, 200)
        styleMask:NSWindowStyleMaskBorderless | NSWindowStyleMaskNonactivatingPanel backing:NSBackingStoreBuffered defer:NO];
    self.panel.title = @"G2 helper-owned capture pattern";
    self.panel.releasedWhenClosed = NO;
    self.panel.hidesOnDeactivate = NO;
    self.panel.ignoresMouseEvents = YES;
    self.panel.animationBehavior = NSWindowAnimationBehaviorNone;
    self.panel.hasShadow = NO;
    self.panel.opaque = YES;
    self.panel.contentView = [[PatternView alloc] initWithFrame:NSMakeRect(0, 0, 320, 200)];
    [self.panel orderFrontRegardless];
    [self.panel display];
    [CATransaction flush];
    self.ownID = (uint32_t)self.panel.windowNumber;
    self.result[@"own_window_id"] = @(self.ownID);
    self.result[@"backing_scale"] = @(self.scale);
    self.result[@"requested_frame"] = NSStringFromRect(self.panel.frame);
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(180 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self finish:@"external-operation deadline (180 s): run incomplete" success:NO];
    });
    self.worker = dispatch_queue_create("g2.worker", dispatch_queue_attr_make_with_qos_class(DISPATCH_QUEUE_SERIAL, QOS_CLASS_USER_INTERACTIVE, 0));
    dispatch_async(self.worker, ^{ @autoreleasepool { [self run]; } });
}

- (NSDictionary *)windowServerState {
    CFArrayRef ids = CFArrayCreate(NULL, (const void *[]){(const void *)(uintptr_t)self.ownID}, 1, NULL);
    NSArray *info = CFBridgingRelease(CGWindowListCreateDescriptionFromArray(ids));
    CFRelease(ids);
    return info.firstObject;
}

- (BOOL)serverShowsOwnWindowOnscreen {
    NSDictionary *d = [self windowServerState];
    NSDictionary *b = d[(id)kCGWindowBounds];
    return [d[(id)kCGWindowIsOnscreen] boolValue] && [b[@"Width"] doubleValue] == 320 && [b[@"Height"] doubleValue] == 200;
}

typedef struct { double ms; SCShareableContent *content; SCWindow *window; NSError *error; BOOL timedOut; } CallResult;

- (CallResult)enumerate {
    __block CallResult r = {0};
    dispatch_semaphore_t done = dispatch_semaphore_create(0);
    uint64_t t0 = mach_absolute_time();
    [SCShareableContent getShareableContentExcludingDesktopWindows:YES onScreenWindowsOnly:NO completionHandler:^(SCShareableContent *content, NSError *error) {
        r.ms = msBetween(t0, mach_absolute_time());
        r.content = content;
        r.error = error;
        dispatch_semaphore_signal(done);
    }];
    if (dispatch_semaphore_wait(done, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(kDeadlineSeconds * NSEC_PER_SEC)))) r.timedOut = YES;
    return r;
}

- (CallResult)fetchWindow:(uint32_t)windowID {
    __block CallResult r = {0};
    dispatch_semaphore_t done = dispatch_semaphore_create(0);
    uint64_t t0 = mach_absolute_time();
    [SCShareableContent fetchWindowForWindowID:windowID withCompletionHandler:^(SCWindow *window, NSError *error) {
        r.ms = msBetween(t0, mach_absolute_time());
        r.window = window;
        r.error = error;
        dispatch_semaphore_signal(done);
    }];
    if (dispatch_semaphore_wait(done, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(kDeadlineSeconds * NSEC_PER_SEC)))) r.timedOut = YES;
    return r;
}

- (CallResult)fetchOption8:(uint32_t)windowID {
    return [self fetchOption8Value:8 windowID:windowID];
}

- (CallResult)fetchOption8Value:(uint32_t)option windowID:(uint32_t)windowID {
    __block CallResult r = {0};
    dispatch_semaphore_t done = dispatch_semaphore_create(0);
    uint64_t t0 = mach_absolute_time();
    [SCShareableContent fetchShareableContentWithOption:option windowID:windowID transactionID:nil completionHandler:^(SCShareableContent *content, NSError *error) {
        r.ms = msBetween(t0, mach_absolute_time());
        r.content = content;
        r.error = error;
        dispatch_semaphore_signal(done);
    }];
    if (dispatch_semaphore_wait(done, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(kDeadlineSeconds * NSEC_PER_SEC)))) r.timedOut = YES;
    return r;
}

- (NSDictionary *)batchFetch:(NSArray<NSNumber *> *)ids {
    dispatch_group_t group = dispatch_group_create();
    __block NSUInteger found = 0;
    NSObject *lock = [NSObject new];
    uint64_t t0 = mach_absolute_time();
    for (NSNumber *wid in ids) {
        dispatch_group_enter(group);
        [SCShareableContent fetchWindowForWindowID:wid.unsignedIntValue withCompletionHandler:^(SCWindow *window, NSError *error) {
            if (window.windowID == wid.unsignedIntValue) { @synchronized (lock) { found++; } }
            dispatch_group_leave(group);
        }];
    }
    BOOL timedOut = dispatch_group_wait(group, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(kDeadlineSeconds * NSEC_PER_SEC))) != 0;
    double ms = msBetween(t0, mach_absolute_time());
    @synchronized (lock) { return @{@"ms": @(ms), @"found": @(found), @"timed_out": @(timedOut)}; }
}

- (SCWindow *)find:(uint32_t)windowID in:(SCShareableContent *)content {
    for (SCWindow *w in content.windows) if (w.windowID == windowID) return w;
    return nil;
}

- (NSDictionary *)describe:(SCWindow *)w {
    if (!w) return @{@"present": @NO};
    return @{@"present": @YES, @"windowID": @(w.windowID), @"frame": NSStringFromRect(w.frame), @"layer": @(w.windowLayer),
             @"onScreen": @(w.isOnScreen), @"active": @(w.isActive), @"has_title": @(w.title.length > 0),
             @"owner_pid": @(w.owningApplication.processID), @"owner_present": @(w.owningApplication != nil)};
}

- (void)run {
    if (![SCShareableContent respondsToSelector:@selector(fetchWindowForWindowID:withCompletionHandler:)] ||
        ![SCShareableContent respondsToSelector:@selector(getWindowForWindowId:)] ||
        ![SCContentFilter instancesRespondToSelector:@selector(initWithWindowId:)]) {
        [self finish:@"private selectors missing" success:NO];
        return;
    }
    __block BOOL onscreen = NO;
    dispatch_sync(dispatch_get_main_queue(), ^{ onscreen = [self serverShowsOwnWindowOnscreen]; });
    self.result[@"readiness_cgwindowlist_onscreen_320x200"] = @(onscreen);
    if (!onscreen) { [self finish:@"WindowServer does not report own 320x200 window onscreen" success:NO]; return; }

    if ([self.mode hasPrefix:@"cold-"]) { [self runCold]; return; }
    if ([self.mode isEqualToString:@"options"]) { [self runOptionsProbe]; return; }

    CallResult ready = [self enumerate];
    if (ready.timedOut || ready.error) {
        self.result[@"readiness_error"] = ready.error.description ?: @"deadline";
        [self finish:@"full enumeration failed" success:NO];
        return;
    }
    SCWindow *ownEnum = [self find:self.ownID in:ready.content];
    if (!ownEnum || ownEnum.owningApplication.processID != getpid()) { [self finish:@"own window absent from full enumeration" success:NO]; return; }
    self.result[@"enumeration_counts"] = @{@"windows": @(ready.content.windows.count), @"displays": @(ready.content.displays.count), @"applications": @(ready.content.applications.count)};

    uint32_t foreignID = 0;
    pid_t foreignPID = 0;
    for (SCWindow *w in ready.content.windows) {
        if (w.owningApplication.processID != getpid() && w.windowLayer == 0 && w.isOnScreen && w.frame.size.width >= 200 && w.frame.size.height >= 200) {
            foreignID = w.windowID; foreignPID = w.owningApplication.processID; break;
        }
    }
    self.result[@"foreign_window"] = foreignID ? @{@"windowID": @(foreignID), @"owner_pid": @(foreignPID), @"layer": @0} : @"none";

    [self runInterleavedWithForeign:foreignID ownEnum:ownEnum];
    if (self.finished) return;
    [self runBlockedVariants];
    [self runBatchWithContent:ready.content];
    if (self.finished) return;
    [self runPixelsWithEnumWindow:ownEnum];
    if (self.finished) return;
    [self runParity];
    if (self.finished) return;
    [self finish:@"completed" success:YES];
}

- (NSDictionary *)probeOptions {
    NSMutableDictionary *out = [NSMutableDictionary dictionary];
    for (NSNumber *opt in @[@0, @1, @8, @9, @16, @24]) {
        CallResult r = [self fetchOption8Value:opt.unsignedIntValue windowID:self.ownID];
        SCWindow *own = [self find:self.ownID in:r.content];
        out[[NSString stringWithFormat:@"sck_option_%@", opt]] = @{@"windows": @(r.content.windows.count), @"own_present": @(own != nil), @"own_onScreen": @(own.isOnScreen),
                                                                   @"error": r.error ? [NSString stringWithFormat:@"%@ %ld", r.error.domain, (long)r.error.code] : @"", @"ms": @(r.ms)};
    }
    for (NSNumber *opt in @[@8, @9]) {
        __block NSArray *info = nil;
        dispatch_sync(dispatch_get_main_queue(), ^{ info = CFBridgingRelease(CGWindowListCopyWindowInfo((CGWindowListOption)opt.unsignedIntValue, self.ownID)); });
        BOOL ownPresent = NO;
        for (NSDictionary *d in info) if ([d[(id)kCGWindowNumber] unsignedIntValue] == self.ownID) ownPresent = YES;
        out[[NSString stringWithFormat:@"cgwindowlist_option_%@", opt]] = @{@"count": @(info.count), @"own_present": @(ownPresent)};
    }
    return out;
}

- (void)runOptionsProbe {
    NSMutableDictionary *probe = [NSMutableDictionary dictionary];
    probe[@"ordered_in_onscreen"] = [self probeOptions];
    dispatch_sync(dispatch_get_main_queue(), ^{ [self.panel orderOut:nil]; });
    probe[@"ordered_out"] = [self probeOptions];
    self.result[@"options_probe"] = probe;
    [self finish:@"options probe completed" success:YES];
}

- (void)runCold {
    BOOL enumFirst = [self.mode isEqualToString:@"cold-enum"];
    NSMutableArray *calls = [NSMutableArray array];
    for (int k = 0; k < 2; k++) {
        BOOL doEnum = (k == 0) == enumFirst;
        CallResult r = doEnum ? [self enumerate] : [self fetchWindow:self.ownID];
        BOOL ok = !r.timedOut && !r.error && (doEnum ? [self find:self.ownID in:r.content] != nil : r.window.windowID == self.ownID);
        [calls addObject:@{@"call": doEnum ? @"enumerate" : @"fetchWindowForWindowID", @"order": @(k), @"ms": @(r.ms), @"ok": @(ok),
                           @"timed_out": @(r.timedOut), @"error": r.error.description ?: @"", @"windows": @(r.content.windows.count)}];
    }
    self.result[@"cold_calls"] = calls;
    [self finish:@"cold run completed" success:YES];
}

- (void)runInterleavedWithForeign:(uint32_t)foreignID ownEnum:(SCWindow *)ownEnum {
    NSArray<NSString *> *variants = foreignID ? @[@"enum", @"fetchOwn", @"fetchForeign", @"option8Own"] : @[@"enum", @"fetchOwn", @"option8Own"];
    NSMutableDictionary<NSString *, NSMutableArray *> *samples = [NSMutableDictionary dictionary];
    NSMutableDictionary<NSString *, NSNumber *> *failures = [NSMutableDictionary dictionary];
    NSMutableArray *raw = [NSMutableArray array];
    NSMutableSet *errors = [NSMutableSet set];
    for (NSString *v in variants) { samples[v] = [NSMutableArray array]; failures[v] = @0; }
    NSUInteger warmup = 3;
    for (NSUInteger i = 0; i < warmup + self.iterations; i++) {
        for (NSUInteger j = 0; j < variants.count; j++) { @autoreleasepool {
            NSString *v = variants[(i + j) % variants.count];
            double ms = 0; BOOL ok = NO; NSUInteger count = 0; NSString *err = nil;
            if ([v isEqualToString:@"enum"]) {
                CallResult r = [self enumerate];
                if (r.timedOut) { [self finish:@"enumeration exceeded deadline" success:NO]; return; }
                ms = r.ms; count = r.content.windows.count; ok = !r.error && [self find:self.ownID in:r.content] != nil; err = r.error.description;
            } else if ([v hasPrefix:@"fetch"]) {
                uint32_t wid = [v isEqualToString:@"fetchOwn"] ? self.ownID : foreignID;
                CallResult r = [self fetchWindow:wid];
                if (r.timedOut) { [self finish:@"fetchWindowForWindowID exceeded deadline" success:NO]; return; }
                ms = r.ms; count = r.window ? 1 : 0; ok = !r.error && r.window.windowID == wid; err = r.error.description;
            } else {
                CallResult r = [self fetchOption8:self.ownID];
                if (r.timedOut) { [self finish:@"option-8 fetch exceeded deadline" success:NO]; return; }
                ms = r.ms; count = r.content.windows.count; ok = !r.error && [self find:self.ownID in:r.content] != nil; err = r.error.description;
            }
            if (err) [errors addObject:[NSString stringWithFormat:@"%@: %@", v, err]];
            if (i < warmup) continue;
            [raw addObject:@{@"iter": @(i - warmup), @"slot": @(j), @"variant": v, @"ms": @(ms), @"ok": @(ok), @"count": @(count)}];
            if (ok) [samples[v] addObject:@(ms)]; else failures[v] = @(failures[v].integerValue + 1);
        } }
    }
    NSMutableDictionary *summary = [NSMutableDictionary dictionary];
    for (NSString *v in variants) {
        NSMutableDictionary *s = [stats(samples[v]) mutableCopy];
        s[@"failures"] = failures[v];
        summary[v] = s;
    }
    self.result[@"interleaved"] = @{@"iterations": @(self.iterations), @"warmup_iterations_discarded": @(warmup), @"order": @"rotated per iteration",
                                     @"thread_qos": @"user-interactive serial queue (not main)", @"summary": summary, @"errors_seen": errors.allObjects};
    NSMutableString *tsv = [NSMutableString stringWithString:@"iter\tslot\tvariant\tms\tok\tcount\n"];
    for (NSDictionary *r in raw) [tsv appendFormat:@"%@\t%@\t%@\t%.4f\t%@\t%@\n", r[@"iter"], r[@"slot"], r[@"variant"], [r[@"ms"] doubleValue], r[@"ok"], r[@"count"]];
    [tsv writeToFile:[self.output stringByAppendingPathComponent:@"interleaved-raw.tsv"] atomically:YES encoding:NSUTF8StringEncoding error:nil];

    CallResult fetched = [self fetchWindow:self.ownID];
    self.result[@"metadata"] = @{@"enum": [self describe:ownEnum], @"fetch": [self describe:fetched.window],
                                 @"fetch_isEqual_enum": @([fetched.window isEqual:ownEnum]),
                                 @"fetch_class": fetched.window ? NSStringFromClass([fetched.window class]) : @"nil"};
    if (foreignID) {
        CallResult ff = [self fetchWindow:foreignID];
        self.result[@"foreign_metadata_match"] = @{@"fetch_owner_pid": @(ff.window.owningApplication.processID), @"expected_pid": self.result[@"foreign_window"][@"owner_pid"],
                                                  @"fetch_layer": @(ff.window.windowLayer), @"fetch_onscreen": @(ff.window.isOnScreen)};
    }
}

- (void)runBlockedVariants {
    uint64_t t0 = mach_absolute_time();
    SCWindow *sync = [SCShareableContent getWindowForWindowId:self.ownID];
    double syncMs = msBetween(t0, mach_absolute_time());
    uint64_t t1 = mach_absolute_time();
    SCContentFilter *byId = [[SCContentFilter alloc] initWithWindowId:self.ownID];
    double byIdMs = msBetween(t1, mach_absolute_time());
    self.result[@"blocked_variants"] = @{
        @"getWindowForWindowId": @{@"result": sync ? NSStringFromClass([sync class]) : @"nil", @"windowID": @(sync.windowID), @"ms": @(syncMs)},
        @"initWithWindowId": @{@"result": byId ? @"non-nil" : @"nil", @"ms": @(byIdMs)}};
}

- (void)runBatchWithContent:(SCShareableContent *)content {
    NSMutableArray<NSNumber *> *ids = [NSMutableArray array];
    NSUInteger cov[2][2] = {{0, 0}, {0, 0}};
    NSMutableSet *missCodes = [NSMutableSet set];
    NSUInteger layer0 = 0;
    for (SCWindow *w in content.windows) {
        if (w.windowLayer != 0) continue;
        layer0++;
        CallResult r = [self fetchWindow:w.windowID];
        if (r.timedOut) { [self finish:@"coverage fetch exceeded deadline" success:NO]; return; }
        BOOL found = r.window.windowID == w.windowID;
        cov[w.isOnScreen ? 1 : 0][found ? 1 : 0]++;
        if (!found) [missCodes addObject:[NSString stringWithFormat:@"%@ %ld", r.error.domain, (long)r.error.code]];
        if (found && w.isOnScreen) [ids addObject:@(w.windowID)];
    }
    self.result[@"coverage_layer0"] = @{@"layer0_windows_in_full_enumeration": @(layer0),
        @"enum_onscreen_fetch_found": @(cov[1][1]), @"enum_onscreen_fetch_missing": @(cov[1][0]),
        @"enum_offscreen_fetch_found": @(cov[0][1]), @"enum_offscreen_fetch_missing": @(cov[0][0]), @"miss_errors": missCodes.allObjects};
    NSUInteger available = ids.count;
    for (NSUInteger i = 0; ids.count > 0 && ids.count < 16; i++) [ids addObject:ids[i % available]];
    NSMutableDictionary *batch = [NSMutableDictionary dictionary];
    NSMutableDictionary<NSString *, NSMutableArray *> *samples = [NSMutableDictionary dictionary];
    NSMutableDictionary<NSString *, NSNumber *> *incomplete = [NSMutableDictionary dictionary];
    NSArray<NSNumber *> *sizes = @[@1, @4, @8, @16];
    NSMutableArray<NSString *> *keys = [NSMutableArray arrayWithObject:@"enum"];
    for (NSNumber *k in sizes) if (k.unsignedIntegerValue <= ids.count) [keys addObject:[NSString stringWithFormat:@"fetch_x%@", k]];
    for (NSString *key in keys) { samples[key] = [NSMutableArray array]; incomplete[key] = @0; }
    NSUInteger rounds = 30;
    for (NSUInteger round = 0; round < rounds + 2; round++) {
        for (NSUInteger j = 0; j < keys.count; j++) { @autoreleasepool {
            NSString *key = keys[(round + j) % keys.count];
            double ms; BOOL ok;
            if ([key isEqualToString:@"enum"]) {
                CallResult r = [self enumerate];
                if (r.timedOut) { [self finish:@"enumeration exceeded deadline" success:NO]; return; }
                ms = r.ms; ok = !r.error;
            } else {
                NSUInteger k = (NSUInteger)[[key substringFromIndex:7] integerValue];
                NSDictionary *b = [self batchFetch:[ids subarrayWithRange:NSMakeRange(0, k)]];
                if ([b[@"timed_out"] boolValue]) { [self finish:@"batch fetch exceeded deadline" success:NO]; return; }
                ms = [b[@"ms"] doubleValue]; ok = [b[@"found"] unsignedIntegerValue] == k;
            }
            if (round < 2) continue;
            if (ok) [samples[key] addObject:@(ms)]; else incomplete[key] = @(incomplete[key].integerValue + 1);
        } }
    }
    for (NSString *key in keys) {
        NSMutableDictionary *s = [stats(samples[key]) mutableCopy];
        s[@"incomplete"] = incomplete[key];
        batch[key] = s;
    }
    self.result[@"batch_concurrent_fetch_vs_one_enum"] = @{@"rounds": @(rounds), @"warmup_rounds_discarded": @2, @"distinct_onscreen_ids_used": @(available),
        @"ids_padded_by_repeating_to": @(ids.count), @"summary": batch};
}

- (SCStreamConfiguration *)dragGhostConfiguration {
    SCStreamConfiguration *config = [SCStreamConfiguration new];
    config.width = (size_t)llround(320 * self.scale);
    config.height = (size_t)llround(200 * self.scale);
    config.showsCursor = NO;
    config.capturesAudio = NO;
    config.scalesToFit = YES;
    config.preservesAspectRatio = YES;
    config.ignoreShadowsSingleWindow = YES;
    return config;
}

- (NSData *)pixels:(CGImageRef)image width:(size_t *)w height:(size_t *)h counts:(NSUInteger *)counts {
    size_t width = CGImageGetWidth(image), height = CGImageGetHeight(image);
    *w = width; *h = height;
    NSMutableData *pixels = [NSMutableData dataWithLength:width * height * 4];
    CGColorSpaceRef space = CGColorSpaceCreateWithName(kCGColorSpaceSRGB);
    CGContextRef ctx = CGBitmapContextCreate(pixels.mutableBytes, width, height, 8, width * 4, space, kCGImageAlphaPremultipliedLast | kCGBitmapByteOrder32Big);
    CGColorSpaceRelease(space);
    if (!ctx) return nil;
    CGContextDrawImage(ctx, CGRectMake(0, 0, width, height), image);
    CGContextRelease(ctx);
    const unsigned char *b = pixels.bytes;
    for (int k = 0; k < 5; k++) counts[k] = 0;
    for (size_t i = 0; i < width * height; i++) {
        unsigned r = b[4*i], g = b[4*i+1], bl = b[4*i+2], a = b[4*i+3];
        if (a > 240 && r > 240 && g < 15 && bl < 15) counts[0]++;
        if (a > 240 && r < 15 && g > 240 && bl < 15) counts[1]++;
        if (a > 240 && r < 15 && g < 15 && bl > 240) counts[2]++;
        if (a > 240 && r > 240 && g > 240 && bl < 15) counts[3]++;
        if (a < 15) counts[4]++;
    }
    return pixels;
}

- (void)runPixelsWithEnumWindow:(SCWindow *)ownEnum {
    CallResult fetched = [self fetchWindow:self.ownID];
    if (!fetched.window) { [self finish:@"fetchWindowForWindowID returned no window for pixel phase" success:NO]; return; }
    NSArray<NSString *> *kinds = @[@"diw_enum_window", @"diw_fetched_window"];
    NSMutableDictionary *firstPixels = [NSMutableDictionary dictionary];
    NSMutableDictionary<NSString *, NSMutableArray *> *captureMs = [NSMutableDictionary dictionary];
    NSMutableDictionary<NSString *, NSMutableArray *> *initMs = [NSMutableDictionary dictionary];
    NSMutableDictionary *records = [NSMutableDictionary dictionary];
    NSMutableDictionary<NSString *, NSNumber *> *equalCounts = [NSMutableDictionary dictionary];
    for (NSString *k in kinds) { captureMs[k] = [NSMutableArray array]; initMs[k] = [NSMutableArray array]; equalCounts[k] = @0; }
    NSUInteger rounds = 20;
    for (NSUInteger round = 0; round < rounds; round++) {
        for (NSUInteger j = 0; j < kinds.count; j++) { @autoreleasepool {
            NSString *kind = kinds[(round + j) % kinds.count];
            uint64_t t0 = mach_absolute_time();
            SCContentFilter *filter = [[SCContentFilter alloc] initWithDesktopIndependentWindow:[kind isEqualToString:@"diw_enum_window"] ? ownEnum : fetched.window];
            [initMs[kind] addObject:@(msBetween(t0, mach_absolute_time()))];
            if (!filter) { [self finish:[NSString stringWithFormat:@"%@ filter nil", kind] success:NO]; return; }
            __block CGImageRef image = NULL;
            __block NSError *captureError = nil;
            __block double ms = 0;
            dispatch_semaphore_t done = dispatch_semaphore_create(0);
            uint64_t t1 = mach_absolute_time();
            [SCScreenshotManager captureImageWithFilter:filter configuration:[self dragGhostConfiguration] completionHandler:^(CGImageRef img, NSError *error) {
                ms = msBetween(t1, mach_absolute_time());
                image = img ? CGImageRetain(img) : NULL;
                captureError = error;
                dispatch_semaphore_signal(done);
            }];
            if (dispatch_semaphore_wait(done, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(kDeadlineSeconds * NSEC_PER_SEC)))) { [self finish:@"capture exceeded deadline" success:NO]; return; }
            if (!image) { records[kind] = @{@"capture_error": captureError.description ?: @"nil image"}; [self finish:@"capture failed" success:NO]; return; }
            [captureMs[kind] addObject:@(ms)];
            size_t w = 0, h = 0; NSUInteger counts[5];
            NSData *px = [self pixels:image width:&w height:&h counts:counts];
            if (round == 0) {
                firstPixels[kind] = px;
                records[kind] = @{@"width": @(w), @"height": @(h), @"red": @(counts[0]), @"green": @(counts[1]), @"blue": @(counts[2]), @"yellow": @(counts[3]),
                                  @"transparent": @(counts[4]), @"filter_contentRect": NSStringFromRect(filter.contentRect), @"filter_pointPixelScale": @(filter.pointPixelScale),
                                  @"cgimage_bpc": @(CGImageGetBitsPerComponent(image)), @"cgimage_colorspace": (__bridge_transfer NSString *)CFCopyDescription(CGImageGetColorSpace(image)) ?: @""};
                NSBitmapImageRep *rep = [[NSBitmapImageRep alloc] initWithCGImage:image];
                [[rep representationUsingType:NSBitmapImageFileTypePNG properties:@{}] writeToFile:[self.output stringByAppendingPathComponent:[kind stringByAppendingString:@".png"]] atomically:YES];
            }
            NSData *reference = firstPixels[@"diw_enum_window"];
            if (reference && [px isEqual:reference]) equalCounts[kind] = @(equalCounts[kind].integerValue + 1);
            CGImageRelease(image);
        } }
    }
    NSMutableDictionary *summary = [NSMutableDictionary dictionary];
    for (NSString *k in kinds) summary[k] = @{@"capture": stats(captureMs[k]), @"filter_init": stats(initMs[k]),
                                              @"rounds_pixel_equal_to_first_diw_enum_capture": equalCounts[k]};
    self.result[@"pixels"] = @{@"rounds": @(rounds), @"configuration": @"DragGhostController: width/height = 320x200 pt * backing scale, scalesToFit, preservesAspectRatio, ignoreShadowsSingleWindow, no cursor/audio",
                               @"first_capture": records, @"summary": summary,
                               @"first_round_equal": @{@"fetched_vs_enum": @([firstPixels[@"diw_fetched_window"] isEqual:firstPixels[@"diw_enum_window"]])},
                               @"filters_isEqual": @([[[SCContentFilter alloc] initWithDesktopIndependentWindow:ownEnum] isEqual:[[SCContentFilter alloc] initWithDesktopIndependentWindow:fetched.window]])};
}

- (NSDictionary *)lookupBoth:(uint32_t)wid {
    CallResult e = [self enumerate];
    CallResult f = [self fetchWindow:wid];
    SCWindow *ew = [self find:wid in:e.content];
    return @{@"enum": [self describe:ew], @"enum_error": e.error.description ?: @"", @"fetch": [self describe:f.window],
             @"fetch_error": f.error ? [NSString stringWithFormat:@"%@ %ld", f.error.domain, (long)f.error.code] : @"", @"fetch_ms": @(f.ms), @"enum_ms": @(e.ms)};
}

- (void)runParity {
    NSMutableDictionary *parity = [NSMutableDictionary dictionary];
    dispatch_sync(dispatch_get_main_queue(), ^{ [self.panel orderOut:nil]; });
    __block NSDictionary *state = nil;
    dispatch_sync(dispatch_get_main_queue(), ^{ state = [self windowServerState]; });
    parity[@"ordered_out"] = @{@"cgwindow_onscreen": state[(id)kCGWindowIsOnscreen] ?: @"absent", @"lookup": [self lookupBoth:self.ownID]};

    __block NSRect offscreen = NSZeroRect;
    dispatch_sync(dispatch_get_main_queue(), ^{
        NSRect u = NSZeroRect;
        for (NSScreen *s in NSScreen.screens) u = NSUnionRect(u, s.frame);
        offscreen = NSMakeRect(NSMaxX(u) + 2000, NSMinY(u) + 100, 320, 200);
        [self.panel setFrame:offscreen display:YES];
        [self.panel orderFrontRegardless];
        [CATransaction flush];
        state = [self windowServerState];
    });
    parity[@"fully_offscreen_ordered_in"] = @{@"requested_frame": NSStringFromRect(offscreen), @"cgwindow_onscreen": state[(id)kCGWindowIsOnscreen] ?: @"absent",
                                               @"cgwindow_bounds": state[(id)kCGWindowBounds] ?: @"absent", @"lookup": [self lookupBoth:self.ownID]};
    dispatch_sync(dispatch_get_main_queue(), ^{ [self.panel orderOut:nil]; });

    CallResult bogus = [self fetchWindow:0x7ffffff0];
    parity[@"nonexistent_id"] = @{@"window": bogus.window ? @"non-nil" : @"nil", @"error_domain": bogus.error.domain ?: @"", @"error_code": @(bogus.error.code),
                                  @"error": bogus.error.localizedDescription ?: @"", @"ms": @(bogus.ms)};
    self.result[@"parity"] = parity;
}
@end

int main(int argc, const char **argv) {
    @autoreleasepool {
        if (argc < 3) return 64;
        [NSApplication sharedApplication];
        [NSApp setActivationPolicy:NSApplicationActivationPolicyProhibited];
        Bench *bench = [Bench new];
        bench.output = @(argv[1]);
        bench.mode = @(argv[2]);
        bench.iterations = argc > 3 ? (NSUInteger)atoi(argv[3]) : 100;
        NSApp.delegate = bench;
        [NSApp run];
    }
    return outcome;
}
