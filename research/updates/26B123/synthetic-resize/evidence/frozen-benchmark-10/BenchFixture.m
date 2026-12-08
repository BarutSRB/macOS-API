#import "BenchCommon.h"

static BOOL verboseInput;

@interface NSWindow (BenchTouchContract)
- (void)_beginResizeWithDirection:(NSInteger)direction locationInWindow:(NSPoint)point forDirectTouch:(BOOL)direct;
- (void)_resizeChangedForDirectTouch:(BOOL)direct locationInWindow:(NSPoint)point incrementalDelta:(NSPoint)delta modifierFlags:(NSUInteger)flags;
- (void)_endResizeForDirectTouch:(BOOL)direct;
- (NSInteger)_resizeDirectionForMouseLocation:(CGPoint)location forTouch:(BOOL)direct;
@end

@interface BenchView:NSView
@property NSUInteger draws;
@property NSRect drawnBounds;
@property uint64_t drawEnd;
@end
@implementation BenchView
- (void)drawRect:(NSRect)dirtyRect {
    self.draws++;
    self.drawnBounds=self.bounds;
    [[NSColor colorWithCalibratedRed:0.19 green:0.25 blue:0.32 alpha:1] setFill];
    NSRectFill(dirtyRect);
    self.drawEnd=BenchNow();
}
@end

@interface BenchWindow:NSWindow
@property NSUInteger nativeCalls;
@property double nativeNS;
@property double nativeTotalNS;
@property uint64_t nativeStart;
@property uint64_t nativeEnd;
@property uint64_t resizeBegin;
@property uint64_t resizeEnd;
@end
@implementation BenchWindow
- (void)sendEvent:(NSEvent *)event {
    if (verboseInput && (event.type==NSEventTypeLeftMouseDown || event.type==NSEventTypeLeftMouseDragged || event.type==NSEventTypeLeftMouseUp || event.type==NSEventTypeDirectTouch)) {
        BenchEmit(@{@"event":@"window_dispatch",@"window":@(self.windowNumber),@"event_window":@(event.windowNumber),@"type":@(event.type),@"local":@[@(event.locationInWindow.x),@(event.locationInWindow.y)]});
    }
    [super sendEvent:event];
    if (verboseInput) {
    SEL selector=NSSelectorFromString(@"_lastLeftHit");
    Method method=class_getInstanceMethod(NSWindow.class,selector);
    id hit=nil;
    if (method && strcmp(method_getTypeEncoding(method),"@16@0:8")==0) hit=((id(*)(id,SEL))objc_msgSend)(self,selector);
    BenchEmit(@{@"event":@"window_after",@"type":@(event.type),@"last_hit":hit?NSStringFromClass([hit class]):@"nil",@"frame":BenchRect(self.frame)});
    }
}
- (void)setFrame:(NSRect)frame display:(BOOL)display {
    uint64_t start=BenchNow();
    [super setFrame:frame display:display];
    self.nativeEnd=BenchNow();
    self.nativeStart=start;
    self.nativeNS=BenchNS(self.nativeEnd-start);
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
            @"native_calls":@(window.nativeCalls),@"native_ns":@(window.nativeNS),@"native_total_ns":@(window.nativeTotalNS),@"native_start_ticks":@(window.nativeStart),@"native_end_ticks":@(window.nativeEnd),@"draw_end_ticks":@(view.drawEnd),@"in_live_resize":@(window.inLiveResize),@"key_window":@(window.isKeyWindow),@"frame_view_bounds":BenchRect(window.contentView.superview.bounds),@"resize_begin_ticks":@(window.resizeBegin),@"resize_end_ticks":@(window.resizeEnd)}];
    }
    return @{@"windows":rows,@"live_resize":@(liveResize),@"app_active":@(NSApp.isActive)};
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
    if ([op isEqual:@"hit"]) {
        Method method=class_getInstanceMethod(NSWindow.class,@selector(_resizeDirectionForMouseLocation:forTouch:));
        if (!method || strcmp(method_getTypeEncoding(method),"q36@0:8{CGPoint=dd}16B32")) exit(79);
        NSMutableArray *values=[NSMutableArray array];
        for (NSInteger delta=-2;delta<=2;delta++) {
            CGPoint point=CGPointMake(windows[0].frame.size.width+delta,windows[0].frame.size.height/2);
            [values addObject:@{@"point":@[@(point.x),@(point.y)],@"mouse":@([windows[0] _resizeDirectionForMouseLocation:point forTouch:NO]),@"touch":@([windows[0] _resizeDirectionForMouseLocation:point forTouch:YES]),@"view_hit":[windows[0].contentView.superview hitTest:point]?NSStringFromClass([[windows[0].contentView.superview hitTest:point] class]):@"nil"}];
        }
        result[@"hits"]=values;
    } else if ([op isEqual:@"deactivate"]) {
        [NSApp deactivate];result[@"app_active"]=@(NSApp.isActive);
    } else if ([op isEqual:@"verbose"]) {
        verboseInput=[value[@"enabled"] boolValue];
        result[@"enabled"]=@(verboseInput);
    } else if ([op isEqual:@"state"]) {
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

static NSArray *TouchFacts(NSEvent *event) {
    if (event.type!=NSEventTypeDirectTouch) return @[];
    SEL selector=NSSelectorFromString(@"allTouches");
    Method method=class_getInstanceMethod(NSEvent.class,selector);
    if (!method || strcmp(method_getTypeEncoding(method),"@16@0:8")) return @[];
    id values=((id(*)(id,SEL))objc_msgSend)(event,selector);
    if (![values isKindOfClass:NSSet.class]) return @[];
    NSMutableArray *facts=[NSMutableArray array];
    for (NSTouch *touch in values) {
        NSPoint point=[touch locationInView:nil];
        NSPoint inFrame=[touch locationInView:event.window.contentView.superview];
        [facts addObject:@{@"type":@(touch.type),@"phase":@(touch.phase),@"point":@[@(point.x),@(point.y)],@"frame_point":@[@(inFrame.x),@(inFrame.y)]}];
    }
    return facts;
}

@interface BenchApplication:NSApplication
@end
@implementation BenchApplication
- (void)sendEvent:(NSEvent *)event {
    if (verboseInput && (event.type==NSEventTypeLeftMouseDown || event.type==NSEventTypeLeftMouseDragged || event.type==NSEventTypeLeftMouseUp || event.type==NSEventTypeDirectTouch || event.type==NSEventTypeApplicationDefined)) {
        CGEventRef raw=event.CGEvent;
        CGPoint point=raw?CGEventGetLocation(raw):CGPointZero;
        BenchEmit(@{@"event":@"input",@"type":@(event.type),@"window":@(event.windowNumber),
            @"local":@[@(event.locationInWindow.x),@(event.locationInWindow.y)],@"window_object":event.window?@(event.window.windowNumber):NSNull.null,
            @"global":@[@(point.x),@(point.y)],@"userdata":@(raw?CGEventGetIntegerValueField(raw,kCGEventSourceUserData):0),
            @"ticks":@(BenchNow()),@"mouse_subtype":@(raw?CGEventGetIntegerValueField(raw,kCGMouseEventSubtype):0),@"touches":TouchFacts(event)});
    }
    [super sendEvent:event];
}
@end

int main(void) {
    @autoreleasepool {
        setbuf(stdout,NULL);
        NSApplication *app=[BenchApplication sharedApplication];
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
            [[NSNotificationCenter defaultCenter] addObserverForName:NSWindowWillStartLiveResizeNotification object:window queue:nil usingBlock:^(NSNotification *note){
                [(BenchWindow *)note.object setResizeBegin:BenchNow()];
                if (verboseInput) BenchEmit(@{@"event":@"lifecycle",@"kind":@"begin",@"window":@([(NSWindow *)note.object windowNumber])});
            }];
            [[NSNotificationCenter defaultCenter] addObserverForName:NSWindowDidEndLiveResizeNotification object:window queue:nil usingBlock:^(NSNotification *note){
                [(BenchWindow *)note.object setResizeEnd:BenchNow()];
                if (verboseInput) BenchEmit(@{@"event":@"lifecycle",@"kind":@"end",@"window":@([(NSWindow *)note.object windowNumber])});
            }];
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
