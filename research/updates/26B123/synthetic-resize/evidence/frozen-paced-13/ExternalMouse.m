#import "ExternalMouse.h"
#import "EventTransport.h"
#import <dlfcn.h>
#include <math.h>

static pid_t boundPID;
static CGWindowID boundWindow;
static void *graphicsLibrary;
static void (*setWindowLocation)(CGEventRef, CGPoint);
static CGEventRef mouseDown;
static CGEventRef activationDrag;
static CGEventRef changedDrag;
static CGEventRef mouseUp;
static CGEventRef separator;
static mach_timebase_info_data_t timebase;
static double nsPerTick;
static BOOL senderActive;
static int64_t activeEventNumber;

static uint64_t EventTimestamp(void) {
    uint64_t ticks=BenchNow();
    return ticks/timebase.denom*timebase.numer+(ticks%timebase.denom)*timebase.numer/timebase.denom;
}

static void SetIdentity(CGEventRef event, int64_t tag, int64_t number) {
    CGEventSetTimestamp(event,EventTimestamp());
    CGEventSetFlags(event,kCGEventFlagMaskNonCoalesced);
    CGEventSetIntegerValueField(event,(CGEventField)51,boundWindow);
    CGEventSetIntegerValueField(event,kCGEventTargetUnixProcessID,boundPID);
    CGEventSetIntegerValueField(event,kCGMouseEventWindowUnderMousePointer,boundWindow);
    CGEventSetIntegerValueField(event,kCGMouseEventWindowUnderMousePointerThatCanHandleThisEvent,boundWindow);
    CGEventSetIntegerValueField(event,kCGEventSourceUserData,tag);
    (void)number;
}

static void PrepareMouse(CGEventRef event, CGRect frame, double localX, double pressure, double deltaX, int64_t tag, int64_t number) {
    CGPoint local=CGPointMake(localX,frame.size.height/2);
    CGEventSetLocation(event,CGPointMake(frame.origin.x+local.x,frame.origin.y+local.y));
    SetIdentity(event,tag,number);
    setWindowLocation(event,local);
    CGEventSetIntegerValueField(event,kCGMouseEventNumber,number);
    CGEventSetIntegerValueField(event,kCGMouseEventClickState,1);
    CGEventSetIntegerValueField(event,kCGMouseEventButtonNumber,kCGMouseButtonLeft);
    CGEventSetIntegerValueField(event,kCGMouseEventDeltaX,(int64_t)deltaX);
    CGEventSetIntegerValueField(event,kCGMouseEventDeltaY,0);
    CGEventSetDoubleValueField(event,kCGMouseEventPressure,pressure);
}

void CloseExternalMouse(void) {
    CGEventRef events[5]={mouseDown,activationDrag,changedDrag,mouseUp,separator};
    for (NSUInteger index=0;index<5;index++) if (events[index]) CFRelease(events[index]);
    mouseDown=NULL;activationDrag=NULL;changedDrag=NULL;mouseUp=NULL;separator=NULL;
    if (graphicsLibrary) dlclose(graphicsLibrary);
    graphicsLibrary=NULL;setWindowLocation=NULL;
    boundPID=0;boundWindow=0;nsPerTick=0;senderActive=NO;activeEventNumber=0;
}

BOOL InitializeExternalMouse(pid_t pid, CGWindowID window, NSDictionary **diagnostics) {
    if (![NSThread isMainThread] || pid<=0 || pid==getpid() || !window || senderActive) {
        if (diagnostics) *diagnostics=@{@"initialized":@NO,@"reason":@"Invalid thread/target or sender session still active"};
        return NO;
    }
    CloseExternalMouse();
    graphicsLibrary=dlopen("/System/Library/Frameworks/CoreGraphics.framework/CoreGraphics",RTLD_NOW|RTLD_LOCAL);
    setWindowLocation=graphicsLibrary?dlsym(graphicsLibrary,"CGEventSetWindowLocation"):NULL;
    if (!setWindowLocation || mach_timebase_info(&timebase)!=KERN_SUCCESS || !timebase.numer || !timebase.denom) {
        if (diagnostics) *diagnostics=@{@"initialized":@NO,@"reason":@"Window-location setter or clock unavailable"};
        CloseExternalMouse();return NO;
    }
    boundPID=pid;boundWindow=window;
    nsPerTick=(double)timebase.numer/timebase.denom;
    mouseDown=CGEventCreateMouseEvent(NULL,kCGEventLeftMouseDown,CGPointZero,kCGMouseButtonLeft);
    activationDrag=CGEventCreateMouseEvent(NULL,kCGEventLeftMouseDragged,CGPointZero,kCGMouseButtonLeft);
    changedDrag=CGEventCreateMouseEvent(NULL,kCGEventLeftMouseDragged,CGPointZero,kCGMouseButtonLeft);
    mouseUp=CGEventCreateMouseEvent(NULL,kCGEventLeftMouseUp,CGPointZero,kCGMouseButtonLeft);
    NSEvent *marker=[NSEvent otherEventWithType:NSEventTypeApplicationDefined location:NSZeroPoint modifierFlags:0
        timestamp:NSProcessInfo.processInfo.systemUptime windowNumber:window context:nil subtype:0 data1:0x454d534547 data2:0];
    if (marker.CGEvent) separator=CGEventCreateCopy(marker.CGEvent);
    if (!mouseDown || !activationDrag || !changedDrag || !mouseUp || !separator ||
        [NSEvent eventWithCGEvent:separator].type!=NSEventTypeApplicationDefined) {
        if (diagnostics) *diagnostics=@{@"initialized":@NO,@"reason":@"Event template or separator roundtrip unavailable"};
        CloseExternalMouse();return NO;
    }
    CGEventRef mouseEvents[4]={mouseDown,activationDrag,changedDrag,mouseUp};
    for (NSUInteger index=0;index<4;index++) CGEventSetIntegerValueField(mouseEvents[index],kCGMouseEventSubtype,kCGEventMouseSubtypeDefault);
    if (diagnostics) *diagnostics=@{@"initialized":@YES,@"pid":@(pid),@"window":@(window),
        @"ns_per_tick":@(nsPerTick),@"separator_CG_type":@(CGEventGetType(separator)),
        @"scope":@"Cached sender events; no input posted during initialization"};
    return YES;
}

BOOL ExternalMouseCanBegin(pid_t pid) {
    return [NSThread isMainThread] && setWindowLocation && boundPID==pid && boundWindow && !senderActive;
}

NSDictionary *ApplyExternalMouse(NSString *mode, CGRect frame, double targetWidth, int64_t tag) {
    BOOL full=[mode isEqualToString:@"full"];
    BOOL start=[mode isEqualToString:@"start"];
    BOOL beginGesture=[mode isEqualToString:@"begin"];
    BOOL update=[mode isEqualToString:@"update"];
    BOOL end=[mode isEqualToString:@"end"];
    if (![NSThread isMainThread] || !setWindowLocation || !boundPID || !boundWindow ||
        !(full || start || beginGesture || update || end) || !isfinite(frame.origin.x) || !isfinite(frame.origin.y) ||
        !isfinite(frame.size.width) || !isfinite(frame.size.height) || frame.size.width<500 || frame.size.width>800 ||
        fabs(frame.size.height-450)>0.01 || !isfinite(targetWidth) || targetWidth<500 || targetWidth>800 ||
        ((full || start || beginGesture) && senderActive) || ((update || end) && !senderActive)) {
        return @{@"posted":@NO,@"reason":@"Invalid target/frame/mode or sender lifecycle"};
    }
    uint64_t begin=BenchNow();
    CGEventRef stream[5]={NULL,NULL,NULL,NULL,NULL};NSUInteger count=0;
    int64_t number=(full || start || beginGesture)?(tag&0x7fffffff):activeEventNumber;
    double width=frame.size.width;
    if (full || start || beginGesture) {
        PrepareMouse(mouseDown,frame,width+1,1,0,tag,number);
        PrepareMouse(activationDrag,frame,width+13,1,12,tag,number);
        stream[count++]=mouseDown;stream[count++]=activationDrag;
        if (!beginGesture) {
            SetIdentity(separator,tag,number);
            PrepareMouse(changedDrag,frame,targetWidth+13,1,targetWidth-width,tag,number);
            stream[count++]=separator;stream[count++]=changedDrag;
        }
        if (full) {
            PrepareMouse(mouseUp,frame,targetWidth+13,0,0,tag,number);
            stream[count++]=mouseUp;
        }
    } else if (update) {
        PrepareMouse(changedDrag,frame,targetWidth+13,1,targetWidth-width,tag,number);
        stream[count++]=changedDrag;
    } else {
        PrepareMouse(mouseUp,frame,width+13,0,0,tag,number);
        stream[count++]=mouseUp;
    }
    int64_t changedSubtypeBefore=CGEventGetIntegerValueField(changedDrag,kCGMouseEventSubtype);
    uint64_t postingBegin=BenchNow();
    int32_t postCodes[5]={0};BOOL posted=YES;
    for (NSUInteger index=0;index<count;index++) {postCodes[index]=PostTargetEvent(stream[index]);if(postCodes[index])posted=NO;}
    uint64_t postingEnd=BenchNow();
    if (start || beginGesture) { senderActive=YES;activeEventNumber=number; }
    else if (end || full) { senderActive=NO;activeEventNumber=0; }
    NSMutableArray *codes=[NSMutableArray array];for(NSUInteger i=0;i<count;i++)[codes addObject:@(postCodes[i])];
    return @{@"posted":@(posted),@"post_codes":codes,@"transport":CurrentEventTransport(),@"mode":mode,@"start_ticks":@(begin),@"post_end_ticks":@(postingEnd),
        @"invoke_ns":@((postingEnd-begin)*nsPerTick),@"enqueue_ns":@((postingEnd-postingBegin)*nsPerTick),
        @"ns_per_tick":@(nsPerTick),@"event_count":@(count),@"changed_subtype_before":@(changedSubtypeBefore),@"changed_subtype_after":@(CGEventGetIntegerValueField(changedDrag,kCGMouseEventSubtype)),@"sender_active":@(senderActive),
        @"scope":@"Sender preparation and enqueue only; target geometry completion must be observed separately"};
}
