#import "BenchCommon.h"
#import "TouchBuilder.h"
#import "AppleEventProbe.h"
#import "ExternalMouse.h"
#import "TouchSerializationCheck.h"
#import "EventTransport.h"
#import "MousePacer.h"
#import <dlfcn.h>
#include <errno.h>
#include <limits.h>
#include <math.h>

static pid_t targetPID;
static CGWindowID targetWindow;
static CGWindowID sentinelWindow;
static AXUIElementRef cachedWindow;

static unsigned long ParsePositive(const char *value, unsigned long maximum) {
    if (!value || !*value || *value == '-') exit(72);
    char *end = NULL;
    errno = 0;
    unsigned long result = strtoul(value, &end, 10);
    if (errno || !end || *end || !result || result > maximum) exit(73);
    return result;
}

static NSArray *ServerState(void) {
    NSMutableArray *result = [NSMutableArray arrayWithCapacity:2];
    for (NSNumber *identifier in @[@(targetWindow), @(sentinelWindow)]) {
        NSArray *rows = CFBridgingRelease(CGWindowListCopyWindowInfo(kCGWindowListOptionIncludingWindow, identifier.unsignedIntValue));
        if (!rows) exit(74);
        if (!rows.count) {
            [result addObject:@{@"wid":identifier, @"unpublished":@YES}];
            continue;
        }
        if (rows.count != 1 || ![rows[0] isKindOfClass:NSDictionary.class]) exit(75);
        NSDictionary *row = rows[0];
        NSNumber *owner = row[(id)kCGWindowOwnerPID];
        NSDictionary *bounds = row[(id)kCGWindowBounds];
        if (![owner isKindOfClass:NSNumber.class] || owner.intValue != targetPID || ![bounds isKindOfClass:NSDictionary.class]) exit(76);
        CGRect rectangle;
        if (!CGRectMakeWithDictionaryRepresentation((__bridge CFDictionaryRef)bounds, &rectangle)) exit(77);
        if (!isfinite(rectangle.origin.x) || !isfinite(rectangle.origin.y) || !isfinite(rectangle.size.width) || !isfinite(rectangle.size.height) || rectangle.size.width <= 0 || rectangle.size.height <= 0) exit(78);
        [result addObject:@{@"wid":identifier, @"owner_pid":owner, @"bounds":bounds}];
    }
    return result;
}

static NSDictionary *OwnershipState(void) {
    return @{@"foreign_local_window_found":@([NSApp windowWithWindowNumber:(NSInteger)targetWindow] != nil),
             @"sentinel_local_window_found":@([NSApp windowWithWindowNumber:(NSInteger)sentinelWindow] != nil),
             @"local_window_count":@(NSApp.windows.count)};
}

static void CacheAXWindow(void) {
    void *handle = dlopen("/System/Library/Frameworks/ApplicationServices.framework/ApplicationServices", RTLD_NOW | RTLD_LOCAL);
    AXError (*getWindow)(AXUIElementRef, CGWindowID *) = handle ? dlsym(handle, "_AXUIElementGetWindow") : NULL;
    if (!getWindow) exit(79);
    AXUIElementRef application = AXUIElementCreateApplication(targetPID);
    if (!application) exit(80);
    CFTypeRef raw = NULL;
    AXError error = AXUIElementCopyAttributeValue(application, kAXWindowsAttribute, &raw);
    if (error != kAXErrorSuccess || !raw || CFGetTypeID(raw) != CFArrayGetTypeID()) exit(81);
    CFArrayRef elements = (CFArrayRef)raw;
    for (CFIndex index = 0; index < CFArrayGetCount(elements); index++) {
        AXUIElementRef element = (AXUIElementRef)CFArrayGetValueAtIndex(elements, index);
        if (CFGetTypeID(element) != AXUIElementGetTypeID()) exit(82);
        CGWindowID identifier = 0;
        if (getWindow(element, &identifier) == kAXErrorSuccess && identifier == targetWindow) {
            if (cachedWindow) exit(83);
            cachedWindow = (AXUIElementRef)CFRetain(element);
        }
    }
    CFRelease(raw);
    CFRelease(application);
    if (!cachedWindow) exit(84);
    Boolean settable = false;
    if (AXUIElementIsAttributeSettable(cachedWindow, kAXSizeAttribute, &settable) != kAXErrorSuccess || !settable) exit(85);
}

static NSDictionary *InteractionState(void) {
    CGEventRef sample=CGEventCreate(NULL);
    CGPoint point=sample?CGEventGetLocation(sample):CGPointZero;
    if (sample) CFRelease(sample);
    NSRunningApplication *front=NSWorkspace.sharedWorkspace.frontmostApplication;
    return @{@"cursor":@[@(point.x),@(point.y)],@"frontmost_pid":front?@(front.processIdentifier):@0};
}

static NSDictionary *PostMouse(NSDictionary *value) {
    NSArray *state=ServerState();
    if (state.count!=2 || state[0][@"unpublished"]) exit(92);
    NSDictionary *bounds=state[0][@"bounds"];
    double oldWidth=[bounds[@"Width"] doubleValue],width=[value[@"width"] doubleValue];
    double offset=value[@"offset"]?[value[@"offset"] doubleValue]:-1;
    NSUInteger moves=value[@"moves"]?[value[@"moves"] unsignedIntegerValue]:1;
    if (!isfinite(width) || width<500 || width>800 || !isfinite(offset) || fabs(offset)>4 || moves<1 || moves>8) exit(93);
    double height=[bounds[@"Height"] doubleValue];
    double trigger=value[@"trigger"]?[value[@"trigger"] doubleValue]:0;
    if (!isfinite(trigger) || fabs(trigger)>50 || (trigger!=0 && moves<2)) exit(99);
    NSString *variant=value[@"variant"];
    if (![@[@"cg",@"ns",@"cg51",@"nsglobal",@"windowlocal"] containsObject:variant]) exit(94);
    NSMutableArray *events=[NSMutableArray array];
    CGEventRef pending[18]={NULL};NSUInteger pendingCount=0;
    BOOL separate=[value[@"separator"] boolValue];
    void (*setWindowLocation)(CGEventRef,CGPoint)=NULL;
    if ([variant isEqual:@"windowlocal"]) {
        void *library=dlopen("/System/Library/Frameworks/CoreGraphics.framework/CoreGraphics",RTLD_NOW|RTLD_LOCAL);
        setWindowLocation=library?dlsym(library,"CGEventSetWindowLocation"):NULL;
        if (!setWindowLocation) exit(97);
    }
    int64_t tag=[value[@"tag"] longLongValue];
    uint64_t begin=BenchNow();
    for (NSUInteger i=0;i<moves+2;i++) {
        BOOL last=i==moves+1;
        double delta=width-oldWidth;
        double progress=i==0?0:last?trigger+delta:(trigger!=0?(i==1?trigger:trigger+delta*(i-1)/(moves-1)):delta*i/moves);
        CGPoint point=CGPointMake([bounds[@"X"] doubleValue]+oldWidth+offset+progress,[bounds[@"Y"] doubleValue]+height/2);
        CGEventType cgType=i==0?kCGEventLeftMouseDown:last?kCGEventLeftMouseUp:kCGEventLeftMouseDragged;
        NSEventType nsType=i==0?NSEventTypeLeftMouseDown:last?NSEventTypeLeftMouseUp:NSEventTypeLeftMouseDragged;
        CGEventRef raw=NULL;
        if ([variant hasPrefix:@"cg"] || [variant isEqual:@"windowlocal"]) raw=CGEventCreateMouseEvent(NULL,cgType,point,kCGMouseButtonLeft);
        else {
            NSEvent *wrapped=[NSEvent mouseEventWithType:nsType location:point modifierFlags:0
                timestamp:NSProcessInfo.processInfo.systemUptime windowNumber:targetWindow context:nil
                eventNumber:[value[@"tag"] integerValue] clickCount:1 pressure:last?0:1];
            if (!wrapped.CGEvent) exit(95);
            raw=CGEventCreateCopy(wrapped.CGEvent);
        }
        if (!raw) exit(96);
        if ([variant isEqual:@"cg51"] || [variant isEqual:@"nsglobal"]) CGEventSetLocation(raw,point);
        if ([variant isEqual:@"cg51"] || [variant isEqual:@"windowlocal"]) CGEventSetIntegerValueField(raw,(CGEventField)51,targetWindow);
        if (setWindowLocation) setWindowLocation(raw,CGPointMake(oldWidth+offset+progress,height/2));
        CGEventSetFlags(raw,CGEventGetFlags(raw)|kCGEventFlagMaskNonCoalesced);
        CGEventSetIntegerValueField(raw,kCGEventSourceUserData,tag);
        CGEventSetIntegerValueField(raw,kCGEventTargetUnixProcessID,targetPID);
        CGEventSetIntegerValueField(raw,kCGMouseEventWindowUnderMousePointer,targetWindow);
        CGEventSetIntegerValueField(raw,kCGMouseEventWindowUnderMousePointerThatCanHandleThisEvent,targetWindow);
        CGEventSetIntegerValueField(raw,kCGMouseEventNumber,tag&0x7fffffff);
        CGEventSetIntegerValueField(raw,kCGMouseEventClickState,1);
        CGEventSetIntegerValueField(raw,kCGMouseEventDeltaX,i>0 && !last?(int64_t)(delta/moves):0);
        CGEventSetIntegerValueField(raw,kCGMouseEventDeltaY,0);
        CGEventSetDoubleValueField(raw,kCGMouseEventPressure,last?0:1);
        [events addObject:@{@"type":@(CGEventGetType(raw)),@"point":@[@(CGEventGetLocation(raw).x),@(CGEventGetLocation(raw).y)],
            @"window_field51":@(CGEventGetIntegerValueField(raw,(CGEventField)51)),@"tag":@(tag)}];
        pending[pendingCount++]=raw;
        if (separate && i>0 && i<moves) {
            NSEvent *marker=[NSEvent otherEventWithType:NSEventTypeApplicationDefined location:NSZeroPoint modifierFlags:0
                timestamp:NSProcessInfo.processInfo.systemUptime windowNumber:targetWindow context:nil subtype:0 data1:tag data2:0];
            CGEventRef separator=marker.CGEvent?CGEventCreateCopy(marker.CGEvent):NULL;
            if (!separator || [NSEvent eventWithCGEvent:separator].type!=NSEventTypeApplicationDefined) {
                if (separator) CFRelease(separator);
                for (NSUInteger j=0;j<pendingCount;j++) CFRelease(pending[j]);
                return @{@"posted":@NO,@"reason":@"Application-defined separator did not roundtrip"};
            }
            CGEventSetIntegerValueField(separator,kCGEventTargetUnixProcessID,targetPID);
            CGEventSetIntegerValueField(separator,kCGEventSourceUserData,tag);
            pending[pendingCount++]=separator;
            [events addObject:@{@"separator":@YES,@"CG_type":@(CGEventGetType(separator))}];
        }
    }
    uint64_t postBegin=BenchNow();
    NSMutableArray *postCodes=[NSMutableArray array];BOOL posted=YES;
    for (NSUInteger j=0;j<pendingCount;j++) {int32_t status=PostTargetEvent(pending[j]);[postCodes addObject:@(status)];if(status)posted=NO;}
    uint64_t postEnd=BenchNow();
    for (NSUInteger j=0;j<pendingCount;j++) CFRelease(pending[j]);
    return @{@"posted":@(posted),@"post_codes":postCodes,@"transport":CurrentEventTransport(),@"post_ns":@(BenchNS(postEnd-begin)),@"enqueue_ns":@(BenchNS(postEnd-postBegin)),@"start_ticks":@(begin),@"ns_per_tick":@(BenchNS(1)),@"events":events,@"variant":variant,@"moves":@(moves),@"offset":@(offset),@"separator":@(separate),@"trigger":@(trigger)};
}

static NSDictionary *TouchSequence(NSDictionary *value,BOOL post) {
    NSDictionary *bounds=ServerState()[0][@"bounds"];
    if (!bounds) exit(98);
    CGFloat width=[value[@"width"] doubleValue];
    CGFloat oldWidth=[bounds[@"Width"] doubleValue],height=[bounds[@"Height"] doubleValue];
    NSTouchPhase phases[4]={NSTouchPhaseBegan,NSTouchPhaseMoved,NSTouchPhaseMoved,NSTouchPhaseEnded};
    CGPoint locations[4]={CGPointMake(oldWidth+1,height/2),CGPointMake(oldWidth+13,height/2),CGPointMake(width+13,height/2),CGPointMake(width+13,height/2)};
    CGEventRef events[4]={NULL,NULL,NULL,NULL};
    NSMutableArray *facts=[NSMutableArray array];BOOL valid=YES;
    void *library=dlopen("/System/Library/Frameworks/CoreGraphics.framework/CoreGraphics",RTLD_NOW|RTLD_LOCAL);
    void (*localSetter)(CGEventRef,CGPoint)=library?dlsym(library,"CGEventSetWindowLocation"):NULL;
    if (!localSetter) exit(101);
    uint64_t start=BenchNow();
    for (NSUInteger i=0;i<4;i++) {
        NSDictionary *metadata=nil;
        events[i]=BuildDirectTouchEvent(targetWindow,locations[i],CGSizeMake(oldWidth,height),phases[i],41,&metadata);
        NSMutableDictionary *entry=[metadata mutableCopy]?:[NSMutableDictionary dictionary];
        if (events[i]) entry[@"serialization"]=CheckTouchSerialization(events[i]);
        [facts addObject:entry];
        if (!events[i]) valid=NO;
        else {
            CGEventSetLocation(events[i],CGPointMake([bounds[@"X"] doubleValue]+locations[i].x,[bounds[@"Y"] doubleValue]+height-locations[i].y));
            localSetter(events[i],CGPointMake(locations[i].x,height-locations[i].y));
            CGEventSetIntegerValueField(events[i],kCGEventTargetUnixProcessID,targetPID);
            CGEventSetIntegerValueField(events[i],kCGEventSourceUserData,[value[@"tag"] longLongValue]);
            CGEventSetIntegerValueField(events[i],(CGEventField)110,59);
            entry[@"envelope_serialization"]=CheckTouchSerialization(events[i]);
            if (![entry[@"envelope_serialization"][@"HID_inspected_fields_preserved"] boolValue]) valid=NO;
        }
    }
    NSEvent *marker=[NSEvent otherEventWithType:NSEventTypeApplicationDefined location:NSZeroPoint modifierFlags:0 timestamp:NSProcessInfo.processInfo.systemUptime windowNumber:targetWindow context:nil subtype:0 data1:0 data2:0];
    CGEventRef separator=marker.CGEvent?CGEventCreateCopy(marker.CGEvent):NULL;
    if (!separator || [NSEvent eventWithCGEvent:separator].type!=NSEventTypeApplicationDefined) valid=NO;
    if (separator) {
        CGEventSetIntegerValueField(separator,kCGEventTargetUnixProcessID,targetPID);
        CGEventSetIntegerValueField(separator,kCGEventSourceUserData,[value[@"tag"] longLongValue]);
    }
    NSMutableArray *postCodes=[NSMutableArray array];BOOL accepted=valid&&post;
    if (valid && post) {
        CGEventRef stream[5]={events[0],events[1],separator,events[2],events[3]};
        for(NSUInteger i=0;i<5;i++){int32_t status=PostTargetEvent(stream[i]);[postCodes addObject:@(status)];if(status)accepted=NO;}
    }
    double elapsed=BenchNS(BenchNow()-start);
    for (NSUInteger i=0;i<4;i++) if (events[i]) CFRelease(events[i]);
    if (separator) CFRelease(separator);
    if (library) dlclose(library);
    return @{@"construction_passed":@(valid),@"posted":@(accepted),@"post_codes":postCodes,@"transport":CurrentEventTransport(),@"metadata":facts,@"prepare_and_post_ns":@(elapsed),@"start_ticks":@(start),@"ns_per_tick":@(BenchNS(1))};
}

static void Command(NSDictionary *value) {
    NSString *operation = value[@"op"];
    NSMutableDictionary *response = [@{@"operation":operation ?: @"invalid", @"request":value[@"request"] ?: NSNull.null, @"pid":@(getpid())} mutableCopy];
    if ([operation isEqualToString:@"set_transport"]) {
        [response addEntriesFromDictionary:SelectEventTransport(value[@"name"])];
    } else if ([operation isEqualToString:@"ax"]) {
        double width = [value[@"width"] doubleValue];
        double height = [value[@"height"] doubleValue];
        if (!isfinite(width) || !isfinite(height) || width < 120 || width > 1400 || height < 100 || height > 1100 || !cachedWindow) exit(86);
        uint64_t totalBegin=BenchNow();
        CGSize size = CGSizeMake(width, height);
        AXValueRef encoded = AXValueCreate(kAXValueCGSizeType, &size);
        if (!encoded) exit(87);
        uint64_t begin = BenchNow();
        AXError error = AXUIElementSetAttributeValue(cachedWindow, kAXSizeAttribute, encoded);
        uint64_t end = BenchNow();
        CFRelease(encoded);
        response[@"invoke_ns"] = @(BenchNS(end - begin));
        response[@"start_ticks"]=@(totalBegin);response[@"call_start_ticks"]=@(begin);response[@"ns_per_tick"]=@(BenchNS(1));
        response[@"error"] = @(error);
        response[@"return_ticks"]=@(end);
    } else if ([operation isEqualToString:@"mouse_external"]) {
        NSArray *a=value[@"frame"];
        if (![a isKindOfClass:NSArray.class] || a.count!=4) exit(100);
        CGRect frame=CGRectMake([a[0] doubleValue],[a[1] doubleValue],[a[2] doubleValue],[a[3] doubleValue]);
        if ([value[@"paced"] boolValue] && ([(NSString *)value[@"mode"] isEqual:@"full"] || [(NSString *)value[@"mode"] isEqual:@"start"])) {
            StartPacedExternalMouse(targetPID,value[@"mode"],frame,[value[@"width"] doubleValue],[value[@"tag"] longLongValue],^(NSDictionary *facts){
                [response addEntriesFromDictionary:facts];BenchEmit(response);
            });
            return;
        }
        [response addEntriesFromDictionary:ApplyExternalMouse(value[@"mode"],frame,[value[@"width"] doubleValue],[value[@"tag"] longLongValue])];
    } else if ([operation isEqualToString:@"touch_build"]) {
        response[@"touch_devices"]=TouchDeviceDiagnostics();
        response[@"touch"]=TouchSequence(value,NO);
    } else if ([operation isEqualToString:@"touch_post"]) {
        response[@"touch"]=TouchSequence(value,YES);
    } else if ([operation isEqualToString:@"apple_probe"]) {
        NSDictionary *bounds=ServerState()[0][@"bounds"];
        CGRect rectangle=CGRectMake([bounds[@"X"] doubleValue],[bounds[@"Y"] doubleValue],[bounds[@"Width"] doubleValue],[bounds[@"Height"] doubleValue]);
        response[@"apple"]=ProbeAppleEventBounds(targetPID,NO,rectangle);
    } else if ([operation isEqualToString:@"mouse"]) {
        response[@"before_interaction"]=InteractionState();
        response[@"post"]=PostMouse(value);
        response[@"after_interaction"]=InteractionState();
    } else if ([operation isEqualToString:@"interaction"]) {
        [response addEntriesFromDictionary:InteractionState()];
    } else if ([operation isEqualToString:@"axframe_query"]) {
        Boolean settable=false;CFTypeRef current=NULL;
        response[@"settable_error"]=@(AXUIElementIsAttributeSettable(cachedWindow,CFSTR("AXFrame"),&settable));
        response[@"settable"]=@(settable);
        response[@"read_error"]=@(AXUIElementCopyAttributeValue(cachedWindow,CFSTR("AXFrame"),&current));
        if (current) CFRelease(current);
    } else if ([operation isEqualToString:@"server"]) {
        response[@"windows"] = ServerState();
    } else if ([operation isEqualToString:@"foreign_lookup"]) {
        [response addEntriesFromDictionary:OwnershipState()];
    } else if ([operation isEqualToString:@"quit"]) {
        BenchEmit(response);
        if (cachedWindow) { CFRelease(cachedWindow); cachedWindow = NULL; }
        CancelPacedExternalMouse();CloseExternalMouse();CloseEventTransport();
        [NSApp terminate:nil];
        return;
    } else {
        exit(88);
    }
    BenchEmit(response);
}

int main(int argc, const char **argv) {
    @autoreleasepool {
        if (argc==2 && strcmp(argv[1],"--interaction")==0) {
            [NSApplication.sharedApplication setActivationPolicy:NSApplicationActivationPolicyProhibited];
            BenchEmit(InteractionState());return 0;
        }
        if (argc != 4) return 89;
        targetPID = (pid_t)ParsePositive(argv[1], INT_MAX);
        targetWindow = (CGWindowID)ParsePositive(argv[2], UINT32_MAX);
        sentinelWindow = (CGWindowID)ParsePositive(argv[3], UINT32_MAX);
        if (targetPID == getpid() || targetWindow == sentinelWindow) return 90;
        setbuf(stdout, NULL);
        NSApplication *application = NSApplication.sharedApplication;
        [application setActivationPolicy:NSApplicationActivationPolicyProhibited];
        [application finishLaunching];
        BOOL trusted = AXIsProcessTrusted();
        NSMutableDictionary *ready = [@{@"operation":@"ready", @"pid":@(getpid()), @"target_pid":@(targetPID), @"ax_trusted":@(trusted)} mutableCopy];
        [ready addEntriesFromDictionary:OwnershipState()];
        if (!trusted) { BenchEmit(ready); return 91; }
        ready[@"windows"] = ServerState();
        CacheAXWindow();
        ready[@"event_transport"]=InitializeEventTransport(targetPID);
        NSDictionary *mouseDiagnostics=nil;
        ready[@"mouse_engine_ready"]=@(InitializeExternalMouse(targetPID,targetWindow,&mouseDiagnostics));
        ready[@"mouse_engine"]=mouseDiagnostics?:@{};
        BenchEmit(ready);
        BenchRead(^(NSDictionary *value) { Command(value); });
        [application run];
        if (cachedWindow) { CFRelease(cachedWindow); cachedWindow = NULL; }
        CancelPacedExternalMouse();CloseExternalMouse();CloseEventTransport();
    }
    return 0;
}
