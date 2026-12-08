// Disposable poster for the live-activity check. It posts synthetic input exactly as OmniWM does, without
// Accessibility calls on the target, and only while the exact fixture window is the front-most visible window
// at the point. Every creation/warp step is validated; any abort after a warp restores the cursor.
//   laposter bounds
//   laposter click <target_pid> <window_number> <x> <y>   -> HiddenBarClickForwarder.postClick sequence
//   laposter move  <target_pid> <window_number> <x> <y>   -> MouseWarpHandler.postMouseMovedEvent (negative control)
// Residual race (stated, not removable from user space): a window could appear over the point between the final
// hit test and WindowServer's routing of the posted event (microseconds to a few milliseconds).
#import <Foundation/Foundation.h>
#import <ApplicationServices/ApplicationServices.h>
#import <CoreGraphics/CoreGraphics.h>

static void out(NSDictionary *o) {
    NSMutableDictionary *m = [o mutableCopy];
    m[@"t"] = @([NSDate date].timeIntervalSince1970);
    m[@"poster_pid"] = @(getpid());
    NSData *d = [NSJSONSerialization dataWithJSONObject:m options:0 error:nil];
    printf("%s\n", [[NSString alloc] initWithData:d encoding:NSUTF8StringEncoding].UTF8String);
    fflush(stdout);
}

// Front-to-back on-screen windows: the first visible window containing the point must be the exact fixture window.
static BOOL pointIsFixture(pid_t target, int64_t windowNumber, CGPoint p, NSMutableDictionary *why) {
    CFArrayRef list = CGWindowListCopyWindowInfo(kCGWindowListOptionOnScreenOnly | kCGWindowListExcludeDesktopElements, kCGNullWindowID);
    BOOL ok = NO;
    why[@"top_owner_pid"] = @(-1);
    for (NSDictionary *w in (__bridge NSArray *)list) {
        CGRect b;
        if (!CGRectMakeWithDictionaryRepresentation((__bridge CFDictionaryRef)w[(id)kCGWindowBounds], &b)) continue;
        if ([w[(id)kCGWindowAlpha] doubleValue] <= 0 || !CGRectContainsPoint(b, p)) continue;
        why[@"top_owner_pid"] = w[(id)kCGWindowOwnerPID];
        why[@"top_owner_name"] = w[(id)kCGWindowOwnerName] ?: @"";
        why[@"top_window_number"] = w[(id)kCGWindowNumber];
        why[@"top_layer"] = w[(id)kCGWindowLayer];
        ok = [w[(id)kCGWindowOwnerPID] intValue] == target && [w[(id)kCGWindowNumber] longLongValue] == windowNumber;
        break;
    }
    if (list) CFRelease(list);
    return ok;
}

static CGPoint cursorNow(void) {
    CGEventRef e = CGEventCreate(NULL);
    CGPoint p = e ? CGEventGetLocation(e) : CGPointMake(NAN, NAN);
    if (e) CFRelease(e);
    return p;
}

static int restoreAndAbort(CGPoint restore, NSString *reason, int code) {
    CGError r = CGWarpMouseCursorPosition(restore);
    CGPoint now = cursorNow();
    out(@{@"step": @"abort", @"reason": reason, @"restore_error": @(r), @"cursor": @[@(now.x), @(now.y)]});
    return code;
}

int main(int argc, const char **argv) {
    @autoreleasepool {
        if (argc == 4 && !strcmp(argv[1], "restore")) {
            CGPoint r = CGPointMake(atof(argv[2]), atof(argv[3]));
            CGError e = CGWarpMouseCursorPosition(r);
            CGPoint now = cursorNow();
            out(@{@"step": @"restored", @"restore_error": @(e), @"cursor": @[@(now.x), @(now.y)]});
            return e == kCGErrorSuccess ? 0 : 8;
        }
        if (argc >= 2 && !strcmp(argv[1], "bounds")) {
            CGRect b = CGDisplayBounds(CGMainDisplayID());
            printf("%.0f %.0f %.0f %.0f\n", b.origin.x, b.origin.y, b.size.width, b.size.height);
            return 0;
        }
        BOOL hold = (argc == 7 && !strcmp(argv[6], "--hold"));
        if (argc != 6 && !hold) { fprintf(stderr, "usage: laposter click|move <pid> <window_number> <x> <y> [--hold] | restore <x> <y>\n"); return 2; }
        NSString *mode = @(argv[1]);
        pid_t target = atoi(argv[2]);
        int64_t wn = atoll(argv[3]);
        CGPoint p = CGPointMake(atof(argv[4]), atof(argv[5]));
        NSDictionary *opts = @{(__bridge NSString *)kAXTrustedCheckOptionPrompt: @NO};
        BOOL ax = AXIsProcessTrustedWithOptions((__bridge CFDictionaryRef)opts);
        BOOL post = CGPreflightPostEventAccess();
        CGPoint restore = cursorNow();
        NSMutableDictionary *hit0 = [NSMutableDictionary dictionary];
        BOOL on0 = pointIsFixture(target, wn, p, hit0);
        out(@{@"step": @"preflight", @"mode": mode, @"ax_trusted": @(ax), @"post_access": @(post),
              @"point": @[@(p.x), @(p.y)], @"cursor_before": @[@(restore.x), @(restore.y)],
              @"hit_test_fixture": @(on0), @"hit": hit0});
        if (!post) { out(@{@"step": @"abort", @"reason": @"no post-event access (no prompt requested)"}); return 3; }
        if (!on0) { out(@{@"step": @"abort", @"reason": @"point is not over the fixture window (before any input)"}); return 4; }
        if (isnan(restore.x)) { out(@{@"step": @"abort", @"reason": @"cannot read cursor position"}); return 5; }

        if ([mode isEqualToString:@"move"]) {
            // MouseWarpHandler.postMouseMovedEvent: nil source, .mouseMoved, .left, HID tap.
            CGEventRef mv = CGEventCreateMouseEvent(NULL, kCGEventMouseMoved, p, kCGMouseButtonLeft);
            if (!mv) { out(@{@"step": @"abort", @"reason": @"mouseMoved creation failed"}); return 6; }
            NSMutableDictionary *hit1 = [NSMutableDictionary dictionary];
            if (!pointIsFixture(target, wn, p, hit1)) { CFRelease(mv); out(@{@"step": @"abort", @"reason": @"fixture not front-most at post time", @"hit": hit1}); return 7; }
            double postStart = [NSDate date].timeIntervalSince1970;   // sampled after the final hit test, before posting
            CGEventPost(kCGHIDEventTap, mv);
            CFRelease(mv);
            out(@{@"step": @"posted", @"what": @"mouseMoved", @"post_start_t": @(postStart), @"final_hit": hit1});
            if (hold) { out(@{@"step": @"holding", @"restore": @[@(restore.x), @(restore.y)]}); return 0; }   // orchestrator restores after receipt
            CGError r = CGWarpMouseCursorPosition(restore);
            CGPoint now = cursorNow();
            out(@{@"step": @"restored", @"restore_error": @(r), @"cursor": @[@(now.x), @(now.y)]});
            return r == kCGErrorSuccess ? 0 : 8;
        }
        if (![mode isEqualToString:@"click"]) return 2;
        // HiddenBarClickForwarder.postClick: .hidSystemState source, left down/up, click state 1,
        // warp to the point, 10 ms settle, post both at the HID tap, 50 ms, restore the cursor.
        CGEventSourceRef src = CGEventSourceCreate(kCGEventSourceStateHIDSystemState);
        if (!src) { out(@{@"step": @"abort", @"reason": @"event source creation failed"}); return 6; }
        CGEventRef down = CGEventCreateMouseEvent(src, kCGEventLeftMouseDown, p, kCGMouseButtonLeft);
        CGEventRef up = CGEventCreateMouseEvent(src, kCGEventLeftMouseUp, p, kCGMouseButtonLeft);
        if (!down || !up) { if (down) CFRelease(down); if (up) CFRelease(up); CFRelease(src); out(@{@"step": @"abort", @"reason": @"click event creation failed"}); return 6; }
        CGEventSetIntegerValueField(down, kCGMouseEventClickState, 1);
        CGEventSetIntegerValueField(up, kCGMouseEventClickState, 1);
        int rc = 0;
        CGError w = CGWarpMouseCursorPosition(p);
        if (w != kCGErrorSuccess) {
            rc = restoreAndAbort(restore, [NSString stringWithFormat:@"warp failed (%d)", w], 9);
        } else {
            usleep(10 * 1000);   // OmniWM warpSettleDelay (mirrored product behavior)
            NSMutableDictionary *hit1 = [NSMutableDictionary dictionary];
            if (!pointIsFixture(target, wn, p, hit1)) {
                rc = restoreAndAbort(restore, @"fixture not front-most at post time (after warp)", 7);
            } else {
                double postStart = [NSDate date].timeIntervalSince1970;   // sampled after the final hit test, before posting
                CGEventPost(kCGHIDEventTap, down);
                CGEventPost(kCGHIDEventTap, up);
                out(@{@"step": @"posted", @"what": @"leftMouseDown+leftMouseUp", @"post_start_t": @(postStart), @"final_hit": hit1});
                usleep(50 * 1000);   // OmniWM cursorRestoreDelay
                CGError r = CGWarpMouseCursorPosition(restore);
                CGPoint now = cursorNow();
                out(@{@"step": @"restored", @"restore_error": @(r), @"cursor": @[@(now.x), @(now.y)]});
                rc = r == kCGErrorSuccess ? 0 : 8;
            }
        }
        CFRelease(down); CFRelease(up); CFRelease(src);
        return rc;
    }
}
