#import "BenchCommon.h"

@interface NSWindow (BenchTouchContract)
- (void)_beginResizeWithDirection:(NSInteger)direction locationInWindow:(NSPoint)point forDirectTouch:(BOOL)direct;
- (void)_resizeChangedForDirectTouch:(BOOL)direct locationInWindow:(NSPoint)point incrementalDelta:(NSPoint)delta modifierFlags:(NSUInteger)flags;
- (void)_endResizeForDirectTouch:(BOOL)direct;
@end

@interface BenchView:NSView
@property NSUInteger draws;
@property NSRect drawnBounds;
@end
@implementation BenchView
- (void)drawRect:(NSRect)dirtyRect {
    self.draws++;
    self.drawnBounds=self.bounds;
    [[NSColor colorWithCalibratedRed:0.19 green:0.25 blue:0.32 alpha:1] setFill];
    NSRectFill(dirtyRect);
}
@end

@interface BenchWindow:NSWindow
@property NSUInteger nativeCalls;
@property double nativeNS;
@property double nativeTotalNS;
@end
@implementation BenchWindow
- (void)setFrame:(NSRect)frame display:(BOOL)display {
    uint64_t start=BenchNow();
    [super setFrame:frame display:display];
    self.nativeNS=BenchNS(BenchNow()-start);
    self.nativeTotalNS+=self.nativeNS;
    self.nativeCalls++;
}
@end

static NSArray<BenchWindow *> *windows;
static BOOL liveResize;
static NSDictionary *contracts;

static NSDictionary *snapshot(void) {
    NSMutableArray *rows=[NSMutableArray array];
    for (BenchWindow *window in windows) {
        BenchView *view=(BenchView *)window.contentView;
        view.needsDisplay=YES;
        [view displayIfNeeded];
        [rows addObject:@{@"wid":@(window.windowNumber),@"frame":BenchRect(window.frame),
            @"content":BenchRect(view.bounds),@"content_frame":BenchRect(view.frame),
            @"drawn_bounds":BenchRect(view.drawnBounds),@"draw_count":@(view.draws),
            @"native_calls":@(window.nativeCalls),@"native_ns":@(window.nativeNS),@"native_total_ns":@(window.nativeTotalNS)}];
    }
    return @{@"windows":rows,@"live_resize":@(liveResize)};
}
static void beginTouch(void) {
    if (liveResize) exit(72);
    NSRect frame=windows[0].frame;
    [windows[0] _beginResizeWithDirection:0 locationInWindow:NSMakePoint(frame.size.width,frame.size.height/2) forDirectTouch:YES];
    liveResize=YES;
}
static void endTouch(void) {
    if (!liveResize) exit(73);
    [windows[0] _endResizeForDirectTouch:YES];
    liveResize=NO;
}
static void changeTouch(double width) {
    if (!liveResize) exit(74);
    NSRect frame=windows[0].frame;
    [windows[0] _resizeChangedForDirectTouch:YES locationInWindow:NSMakePoint(width,frame.size.height/2)
        incrementalDelta:NSMakePoint(width-frame.size.width,0) modifierFlags:0];
}
static void command(NSDictionary *value) {
    NSString *op=value[@"op"];
    if ([op isEqual:@"quit"]) {
        if (liveResize) endTouch();
        BenchEmit(@{@"operation":op,@"request":value[@"request"],@"pid":@(getpid())});
        for (NSWindow *window in windows) [window orderOut:nil];
        [NSApp terminate:nil];return;
    }
    NSMutableDictionary *result=[@{@"operation":op,@"request":value[@"request"],@"pid":@(getpid())} mutableCopy];
    if ([op isEqual:@"state"]) {
        [result addEntriesFromDictionary:snapshot()];
    } else {
        double width=[value[@"width"] doubleValue];
        if (([op isEqual:@"native"] || [op hasPrefix:@"touch_"]) && ![op isEqual:@"touch_end"] && ![op isEqual:@"touch_begin"] && (width<500 || width>800)) exit(75);
        NSUInteger before=windows[0].nativeCalls;
        uint64_t start=BenchNow();
        uint64_t changedTicks=0;
        if ([op isEqual:@"native"]) {
            if (liveResize) exit(76);
            NSRect frame=windows[0].frame;frame.size.width=width;
            [windows[0] setFrame:frame display:YES];
        } else if ([op isEqual:@"touch_begin"]) {
            beginTouch();
        } else if ([op isEqual:@"touch_end"]) {
            endTouch();
        } else if ([op isEqual:@"touch_step"]) {
            changeTouch(width);
        } else if ([op isEqual:@"touch_full"]) {
            beginTouch();
            uint64_t changed=BenchNow();changeTouch(width);changedTicks=BenchNow()-changed;
            endTouch();
        } else exit(77);
        uint64_t elapsedTicks=BenchNow()-start;
        result[@"invoke_ns"]=@(BenchNS(elapsedTicks));
        result[@"changed_ns"]=@(BenchNS(changedTicks));
        result[@"native_ns"]=@(windows[0].nativeNS);
        result[@"native_calls"]=@(windows[0].nativeCalls-before);
        result[@"live_resize"]=@(liveResize);
    }
    BenchEmit(result);
}
int main(void) {
    @autoreleasepool {
        setbuf(stdout,NULL);
        NSApplication *app=NSApplication.sharedApplication;
        [app setActivationPolicy:NSApplicationActivationPolicyRegular];
        NSMutableDictionary *verified=[NSMutableDictionary dictionary];
        NSDictionary *expected=@{
            @"_beginResizeWithDirection:locationInWindow:forDirectTouch:":@"v44@0:8q16{CGPoint=dd}24B40",
            @"_resizeChangedForDirectTouch:locationInWindow:incrementalDelta:modifierFlags:":@"v60@0:8B16{CGPoint=dd}20{CGPoint=dd}36Q52",
            @"_endResizeForDirectTouch:":@"v20@0:8B16"};
        for (NSString *selector in expected) {
            Method method=class_getInstanceMethod(NSWindow.class,NSSelectorFromString(selector));
            if (!method || strcmp(method_getTypeEncoding(method),[expected[selector] UTF8String])) {
                BenchEmit(@{@"operation":@"contract_failure",@"selector":selector,@"actual":method?@(method_getTypeEncoding(method)):@"missing"});
                return 78;
            }
            verified[selector]=@(method_getTypeEncoding(method));
        }
        contracts=verified;
        NSMutableArray *created=[NSMutableArray array];
        for (NSUInteger i=0;i<2;i++) {
            BenchWindow *window=[[BenchWindow alloc] initWithContentRect:NSMakeRect(180,240+560*i,600,400)
                styleMask:NSWindowStyleMaskTitled|NSWindowStyleMaskResizable|NSWindowStyleMaskClosable backing:NSBackingStoreBuffered defer:NO];
            window.releasedWhenClosed=NO;
            window.animationBehavior=NSWindowAnimationBehaviorNone;
            window.title=i?@"Temporary benchmark sentinel":@"Temporary touch resize benchmark";
            window.contentView=[[BenchView alloc] initWithFrame:NSMakeRect(0,0,600,400)];
            window.contentMinSize=NSMakeSize(120,100);window.contentMaxSize=NSMakeSize(1400,1100);
            [window setFrame:NSMakeRect(180,240+560*i,620,450) display:YES];
            [window orderFront:nil];[created addObject:window];
        }
        windows=created;
        [app finishLaunching];
        NSMutableDictionary *ready=[@{@"operation":@"ready",@"pid":@(getpid()),@"contracts":contracts} mutableCopy];
        [ready addEntriesFromDictionary:snapshot()];BenchEmit(ready);
        BenchRead(^(NSDictionary *value){command(value);});
        [app run];
    }
    return 0;
}
