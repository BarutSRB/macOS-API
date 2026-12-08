// Launch the fixture app through LaunchServices (so it is its own responsible process for TCC) and print its pid
// as soon as the launch completes, before the app reports readiness. The orchestrator owns the pid from here on.
#import <Cocoa/Cocoa.h>

int main(int argc, const char **argv) {
    @autoreleasepool {
        if (argc < 2) { fprintf(stderr, "usage: lalaunch <app> [args...]\n"); return 2; }
        NSURL *url = [NSURL fileURLWithPath:@(argv[1])];
        NSWorkspaceOpenConfiguration *c = [NSWorkspaceOpenConfiguration configuration];
        c.createsNewApplicationInstance = YES;
        c.activates = NO;
        c.addsToRecentItems = NO;
        NSMutableArray *args = [NSMutableArray array];
        for (int i = 2; i < argc; i++) [args addObject:@(argv[i])];
        c.arguments = args;
        dispatch_semaphore_t s = dispatch_semaphore_create(0);
        __block pid_t pid = 0;
        __block NSString *err = nil;
        [[NSWorkspace sharedWorkspace] openApplicationAtURL:url configuration:c
                                          completionHandler:^(NSRunningApplication *app, NSError *e) {
            pid = app.processIdentifier;
            err = e.localizedDescription;
            dispatch_semaphore_signal(s);
        }];
        // Bound only: a launch that never completes is a failure.
        if (dispatch_semaphore_wait(s, dispatch_time(DISPATCH_TIME_NOW, 20 * NSEC_PER_SEC))) { fprintf(stderr, "launch timed out\n"); return 3; }
        if (pid <= 0) { fprintf(stderr, "launch failed: %s\n", err.UTF8String ?: "unknown"); return 4; }
        printf("%d\n", pid);
        return 0;
    }
}
