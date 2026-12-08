// Disposable recipient app for the live-activity check. It shows one small floating window,
// logs the mouse events it receives (with the CGEvent source PID), and reports readiness
// once the window is actually visible (occlusion state), as JSON lines to --log <path>.
#import <Cocoa/Cocoa.h>
#include <fcntl.h>

static NSFileHandle *gLog;
static void emit(NSDictionary *obj) {
    NSMutableDictionary *m = [obj mutableCopy];
    m[@"t"] = @([NSDate date].timeIntervalSince1970);
    NSData *d = [NSJSONSerialization dataWithJSONObject:m options:0 error:nil];
    [gLog writeData:d];
    [gLog writeData:[@"\n" dataUsingEncoding:NSUTF8StringEncoding]];
    [gLog synchronizeFile];
}

@interface TargetView : NSView
@end
@implementation TargetView
- (BOOL)acceptsFirstMouse:(NSEvent *)event { return YES; }
- (BOOL)acceptsFirstResponder { return YES; }
- (void)record:(NSEvent *)e kind:(NSString *)kind {
    CGEventRef cg = e.CGEvent;
    int64_t src = cg ? CGEventGetIntegerValueField(cg, kCGEventSourceUnixProcessID) : -1;
    int64_t clicks = cg ? CGEventGetIntegerValueField(cg, kCGMouseEventClickState) : -1;
    NSPoint p = [NSEvent mouseLocation];
    emit(@{@"event": kind, @"source_pid": @(src), @"click_state": @(clicks),
           @"mouse_appkit": @[@(p.x), @(p.y)]});
}
- (void)mouseDown:(NSEvent *)e { [self record:e kind:@"mouseDown"]; }
- (void)mouseUp:(NSEvent *)e { [self record:e kind:@"mouseUp"]; }
- (void)mouseMoved:(NSEvent *)e { [self record:e kind:@"mouseMoved"]; }
- (void)mouseEntered:(NSEvent *)e { [self record:e kind:@"mouseEntered"]; }
- (void)updateTrackingAreas {
    [super updateTrackingAreas];
    for (NSTrackingArea *a in self.trackingAreas) [self removeTrackingArea:a];
    [self addTrackingArea:[[NSTrackingArea alloc] initWithRect:self.bounds
        options:NSTrackingMouseMoved | NSTrackingMouseEnteredAndExited | NSTrackingActiveAlways | NSTrackingInVisibleRect
        owner:self userInfo:nil]];
}
- (void)drawRect:(NSRect)r {
    [[NSColor systemTealColor] setFill];
    NSRectFill(self.bounds);
    [@"live-activity check target" drawAtPoint:NSMakePoint(12, 12)
        withAttributes:@{NSFontAttributeName: [NSFont systemFontOfSize:13], NSForegroundColorAttributeName: NSColor.whiteColor}];
}
@end

@interface Delegate : NSObject <NSApplicationDelegate, NSWindowDelegate>
@property (strong) NSWindow *window;
@property BOOL reported;
@end
@implementation Delegate
- (void)applicationDidFinishLaunching:(NSNotification *)n {
    NSScreen *main = NSScreen.screens.firstObject;               // the menu-bar screen (CG origin)
    CGFloat H = main.frame.size.height;
    NSRect cg = NSMakeRect(400, 400, 260, 160);                   // top-left based CG rect
    NSRect ak = NSMakeRect(cg.origin.x, H - cg.origin.y - cg.size.height, cg.size.width, cg.size.height);
    self.window = [[NSWindow alloc] initWithContentRect:ak styleMask:NSWindowStyleMaskTitled
                                                backing:NSBackingStoreBuffered defer:NO];
    self.window.title = @"Live check target";
    self.window.level = NSFloatingWindowLevel;
    self.window.delegate = self;
    self.window.acceptsMouseMovedEvents = YES;
    self.window.contentView = [[TargetView alloc] initWithFrame:NSMakeRect(0, 0, cg.size.width, cg.size.height)];
    [self.window orderFrontRegardless];
    [self report];
}
- (void)windowDidChangeOcclusionState:(NSNotification *)n { [self report]; }
- (void)report {
    if (self.reported || !(self.window.occlusionState & NSWindowOcclusionStateVisible)) return;
    self.reported = YES;
    NSScreen *main = NSScreen.screens.firstObject;
    CGFloat H = main.frame.size.height;
    NSRect c = [self.window convertRectToScreen:self.window.contentView.frame];
    // content rect in CG (top-left origin) coordinates
    NSRect cgc = NSMakeRect(c.origin.x, H - c.origin.y - c.size.height, c.size.width, c.size.height);
    emit(@{@"ready": @YES, @"pid": @(getpid()), @"window_number": @(self.window.windowNumber),
           @"content_cg": @[@(cgc.origin.x), @(cgc.origin.y), @(cgc.size.width), @(cgc.size.height)]});
}
@end

int main(int argc, const char **argv) {
    @autoreleasepool {
        NSString *path = nil;
        for (int i = 1; i + 1 < argc; i++) if (!strcmp(argv[i], "--log")) path = @(argv[i + 1]);
        if (!path) return 2;
        // Append to the orchestrator's pre-created file (same inode); create it only if missing. Run 1 used
        // createFileAtPath:, which replaced the file the orchestrator was already following.
        int fd = open(path.fileSystemRepresentation, O_WRONLY | O_APPEND | O_CREAT, 0644);
        if (fd < 0) return 3;
        gLog = [[NSFileHandle alloc] initWithFileDescriptor:fd closeOnDealloc:YES];
        NSApplication *app = NSApplication.sharedApplication;
        app.activationPolicy = NSApplicationActivationPolicyRegular;
        Delegate *d = [Delegate new];
        app.delegate = d;
        [app run];
    }
    return 0;
}
