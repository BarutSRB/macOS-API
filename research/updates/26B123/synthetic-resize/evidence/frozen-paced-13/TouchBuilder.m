#import "TouchBuilder.h"
#include <stddef.h>
#include <limits.h>
#include <math.h>
#import <dlfcn.h>

struct TouchBuilderProperties {
    NSInteger type;
    NSInteger index;
    NSInteger pathIdentity;
    NSTouchPhase phase;
    NSInteger targetId;
    CGPoint position;
    CGPoint previousPosition;
    double timestamp;
    double force;
    BOOL resting;
};
_Static_assert(sizeof(NSInteger)==8,"Current inspected ABI requires64-bit NSInteger");
_Static_assert(sizeof(struct TouchBuilderProperties)==96,"Touch properties ABI size");
_Static_assert(offsetof(struct TouchBuilderProperties,type)==0,"type offset");
_Static_assert(offsetof(struct TouchBuilderProperties,index)==8,"index offset");
_Static_assert(offsetof(struct TouchBuilderProperties,pathIdentity)==16,"path identity offset");
_Static_assert(offsetof(struct TouchBuilderProperties,phase)==24,"phase offset");
_Static_assert(offsetof(struct TouchBuilderProperties,targetId)==32,"target offset");
_Static_assert(offsetof(struct TouchBuilderProperties,position)==40,"position offset");
_Static_assert(offsetof(struct TouchBuilderProperties,previousPosition)==56,"previous position offset");
_Static_assert(offsetof(struct TouchBuilderProperties,timestamp)==72,"timestamp offset");
_Static_assert(offsetof(struct TouchBuilderProperties,force)==80,"force offset");
_Static_assert(offsetof(struct TouchBuilderProperties,resting)==88,"resting offset");

@interface NSTouch (TouchBuilderContract)
- (instancetype)_initWithIdentity:(id)identity uid:(NSInteger)uid device:(id)device view:(NSView *)view properties:(struct TouchBuilderProperties)properties;
@end
@interface NSEvent (TouchBuilderContract)
+ (instancetype)_eventWithTouches:(NSArray<NSTouch *> *)touches;
- (NSSet<NSTouch *> *)allTouches;
@end

@interface NSObject (TouchBuilderDeviceContract)
+ (id)touchDevices;
- (uint64_t)deviceID;
- (NSInteger)deviceType;
- (CGSize)surfaceSize;
@end

static NSArray *ExistingTouchDevices(NSMutableDictionary *diagnostics) {
    Class cls=NSClassFromString(@"NSTouchDevice");
    Method getter=cls?class_getClassMethod(cls,@selector(touchDevices)):NULL;
    diagnostics[@"touch_devices_encoding"]=getter?@(method_getTypeEncoding(getter)):@"missing";
    if (![NSThread isMainThread] || !getter || strcmp(method_getTypeEncoding(getter),"@16@0:8")) {
        diagnostics[@"valid"]=@NO;diagnostics[@"reason"]=@"Read-only touch device getter contract unavailable";return @[];
    }
    id values=[cls touchDevices];
    NSArray *devices=[values isKindOfClass:NSSet.class]?[values allObjects]:[values isKindOfClass:NSArray.class]?values:nil;
    if (!devices) {
        diagnostics[@"valid"]=@NO;diagnostics[@"reason"]=@"Touch device getter did not return a collection";return @[];
    }
    NSMutableArray *rows=[NSMutableArray array];
    for (id device in devices) {
        Class type=[device class];
        Method did=class_getInstanceMethod(type,@selector(deviceID));
        Method kind=class_getInstanceMethod(type,@selector(deviceType));
        Method size=class_getInstanceMethod(type,@selector(surfaceSize));
        if (!did || !kind || !size || strcmp(method_getTypeEncoding(did),"Q16@0:8") ||
            strcmp(method_getTypeEncoding(kind),"q16@0:8") || strcmp(method_getTypeEncoding(size),"{CGSize=dd}16@0:8")) {
            diagnostics[@"valid"]=@NO;diagnostics[@"reason"]=@"Registered touch device field contract differs";return @[];
        }
        CGSize surface=[device surfaceSize];
        [rows addObject:@{@"device_id":@([device deviceID]),@"device_type":@([device deviceType]),
            @"surface_size":@[@(surface.width),@(surface.height)],@"class":NSStringFromClass(type)}];
    }
    diagnostics[@"valid"]=@YES;diagnostics[@"registered_device_count"]=@(rows.count);diagnostics[@"devices"]=rows;
    diagnostics[@"scope"]=@"Read-only existing AppKit touch-device list; no virtual device, registration or settings mutation";
    return devices;
}

NSDictionary *TouchDeviceDiagnostics(void) {
    NSMutableDictionary *diagnostics=[NSMutableDictionary dictionary];
    (void)ExistingTouchDevices(diagnostics);
    return diagnostics;
}

static BOOL PatchExistingDeviceAndPixelFlags(CGEventRef event,id device,NSMutableDictionary *facts) {
    static void *sky;
    static void *io;
    if (!sky) sky=dlopen("/System/Library/PrivateFrameworks/SkyLight.framework/SkyLight",RTLD_NOW|RTLD_LOCAL);
    if (!io) io=dlopen("/System/Library/Frameworks/IOKit.framework/IOKit",RTLD_NOW|RTLD_LOCAL);
    CFTypeRef (*copyHID)(CGEventRef)=sky?dlsym(sky,"SLEventCopyIOHIDEvent"):NULL;
    void (*attachHID)(CGEventRef,CFTypeRef)=sky?dlsym(sky,"SLEventSetIOHIDEvent"):NULL;
    CFArrayRef (*children)(CFTypeRef)=io?dlsym(io,"IOHIDEventGetChildren"):NULL;
    uint32_t (*getType)(CFTypeRef)=io?dlsym(io,"IOHIDEventGetType"):NULL;
    uint32_t (*getFlags)(CFTypeRef)=io?dlsym(io,"IOHIDEventGetEventFlags"):NULL;
    void (*setFlags)(CFTypeRef,uint32_t)=io?dlsym(io,"IOHIDEventSetEventFlags"):NULL;
    uint64_t (*getSender)(CFTypeRef)=io?dlsym(io,"IOHIDEventGetSenderID"):NULL;
    void (*setSender)(CFTypeRef,uint64_t)=io?dlsym(io,"IOHIDEventSetSenderID"):NULL;
    if (!copyHID || !attachHID || !children || !getType || !getFlags || !setFlags || !getSender || !setSender) {
        facts[@"payload_failure"]=@"Inspected current HID payload bridge unavailable";return NO;
    }
    CFTypeRef payload=copyHID(event);
    if (!payload) { facts[@"payload_failure"]=@"No serialized IOHID payload";return NO; }
    CFArrayRef list=children(payload);
    if (getType(payload)!=11 || !list || CFGetTypeID(list)!=CFArrayGetTypeID() || CFArrayGetCount(list)!=1) {
        facts[@"payload_failure"]=@"Expected one digitizer parent and one child";CFRelease(payload);return NO;
    }
    CFTypeRef child=CFArrayGetValueAtIndex(list,0);
    if (getType(child)!=11) { facts[@"payload_failure"]=@"Serialized child is not a digitizer";CFRelease(payload);return NO; }
    uint64_t sender=[device deviceID];
    uint32_t parentBefore=getFlags(payload),childBefore=getFlags(child);
    facts[@"payload_original_sender_id"]=@(getSender(payload));
    setFlags(payload,parentBefore|4);setFlags(child,childBefore|4);
    setSender(payload,sender);setSender(child,sender);
    facts[@"payload_flags"]=@{@"parent_before":@(parentBefore),@"parent_after":@(getFlags(payload)),
        @"child_before":@(childBefore),@"child_after":@(getFlags(child))};
    facts[@"payload_selected_sender_id"]=@(sender);
    facts[@"payload_sender_readback"]=@(getSender(payload));
    BOOL valid=(getFlags(payload)&4) && (getFlags(child)&4) && getSender(payload)==sender && getSender(child)==sender;
    if (valid) attachHID(event,payload);
    CFRelease(payload);
    return valid;
}

static NSDictionary *TouchBuilderFailure(NSString *reason, NSDictionary *facts) {
    NSMutableDictionary *result=[facts mutableCopy];
    result[@"usable"]=@NO;
    result[@"reason"]=reason;
    return result;
}

CGEventRef BuildDirectTouchEvent(CGWindowID wid, CGPoint windowLocalLocation, CGSize targetSize, NSTouchPhase phase, uint64_t identity, NSDictionary **metadata) {
    CGPoint location=windowLocalLocation;
    NSMutableDictionary *facts=[@{@"builder":@"current26B123 NSTouch private properties and NSEvent serialization",@"requested_window":@(wid),
        @"requested_phase":@(phase),@"requested_location":@[@(location.x),@(location.y)],@"identity":@(identity),
        @"layout_size":@(sizeof(struct TouchBuilderProperties)),@"target_coordinates_validated":@NO,
        @"desired_target_local_point":@[@(location.x),@(location.y)],@"target_size_supplied_by_caller":@[@(targetSize.width),@(targetSize.height)],
        @"location_contract":@"Desired target border-view local point: x from left, y from bottom; targetSize must match verified target border-view bounds",
        @"CG_envelope_coordinates_validated":@NO,@"caller_must_set_global_and_window_local_envelope":@YES,
        @"scope":@"Construction/roundtrip only; no input posting or receiver execution performed by this function"} mutableCopy];
    if (metadata) *metadata=facts;
    if (![NSThread isMainThread] || !wid || !identity || identity>INT_MAX ||
        !isfinite(location.x) || !isfinite(location.y) || !isfinite(targetSize.width) || !isfinite(targetSize.height) || targetSize.width<=0 || targetSize.height<=0 ||
        !(phase==NSTouchPhaseBegan || phase==NSTouchPhaseMoved || phase==NSTouchPhaseStationary || phase==NSTouchPhaseEnded || phase==NSTouchPhaseCancelled)) {
        if (metadata) *metadata=TouchBuilderFailure(@"Invalid construction arguments or non-main-thread call",facts);
        return NULL;
    }
    NSDictionary *expected=@{
        @"touch_initializer":@"@144@0:8@16q24@32@40{?=qqqQq{CGPoint=dd}{CGPoint=dd}ddB}48",
        @"event_factory":@"@24@0:8@16",@"all_touches":@"@16@0:8"};
    Method init=class_getInstanceMethod(NSTouch.class,@selector(_initWithIdentity:uid:device:view:properties:));
    Method factory=class_getClassMethod(NSEvent.class,@selector(_eventWithTouches:));
    Method all=class_getInstanceMethod(NSEvent.class,@selector(allTouches));
    facts[@"runtime_encodings"]=@{@"touch_initializer":init?@(method_getTypeEncoding(init)):@"missing",
        @"event_factory":factory?@(method_getTypeEncoding(factory)):@"missing",@"all_touches":all?@(method_getTypeEncoding(all)):@"missing"};
    if (!init || !factory || !all || strcmp(method_getTypeEncoding(init),[expected[@"touch_initializer"] UTF8String]) ||
        strcmp(method_getTypeEncoding(factory),[expected[@"event_factory"] UTF8String]) || strcmp(method_getTypeEncoding(all),[expected[@"all_touches"] UTF8String])) {
        if (metadata) *metadata=TouchBuilderFailure(@"Current private method encoding differs from inspected ABI",facts);
        return NULL;
    }
    NSMutableDictionary *diagnostics=[NSMutableDictionary dictionary];
    NSArray *devices=ExistingTouchDevices(diagnostics);
    facts[@"device_diagnostics"]=diagnostics;
    id selected=nil;
    for (id device in devices) {
        if (![device deviceID] || [device deviceType]!=1) continue;
        if (!selected || [device deviceID]<[selected deviceID]) selected=device;
    }
    if (![diagnostics[@"valid"] boolValue] || !selected) {
        if (metadata) *metadata=TouchBuilderFailure(@"No existing type1 touch device with the inspected coordinate transform",facts);
        return NULL;
    }
    facts[@"selected_existing_device_id"]=@([selected deviceID]);
    facts[@"selected_existing_device_type"]=@([selected deviceType]);
    CGSize surface=[selected surfaceSize];
    if (!isfinite(surface.width) || !isfinite(surface.height) || surface.width<=0 || surface.height<=0) {
        if (metadata) *metadata=TouchBuilderFailure(@"Existing device surface size is unavailable",facts);
        return NULL;
    }
    CGPoint payloadPoint=CGPointMake(location.x,targetSize.height-location.y);
    CGPoint senderExpected=CGPointMake(location.x,surface.height-payloadPoint.y);
    facts[@"payload_pixel_point"]=@[@(payloadPoint.x),@(payloadPoint.y)];
    facts[@"sender_expected_roundtrip_point"]=@[@(senderExpected.x),@(senderExpected.y)];
    facts[@"coordinate_basis"]=@"Type1 pixel child: actual target borderView flips rawY by target height; controller with no local target falls back to device surface height";
    static NSMutableDictionary<NSString *,NSValue *> *previousPayloadPoints;
    if (!previousPayloadPoints) previousPayloadPoints=[NSMutableDictionary dictionary];
    NSString *key=[NSString stringWithFormat:@"%u:%llu",wid,(unsigned long long)identity];
    NSValue *previous=previousPayloadPoints[key];
    CGPoint previousPoint=previous && phase!=NSTouchPhaseBegan ? previous.pointValue : payloadPoint;
    struct TouchBuilderProperties properties={
        .type=NSTouchTypeDirect,.index=(NSInteger)identity,.pathIdentity=(NSInteger)(identity&255),.phase=phase,
        .targetId=(NSInteger)((uint64_t)wid<<32),.position=payloadPoint,.previousPosition=previousPoint,
        .timestamp=NSProcessInfo.processInfo.systemUptime,.force=phase==NSTouchPhaseEnded || phase==NSTouchPhaseCancelled ? 0 : 1,.resting=NO};
    CGEventRef event=NULL;
    @try {
        NSTouch *touch=[[NSTouch alloc] _initWithIdentity:@(identity) uid:(NSInteger)identity device:selected view:nil properties:properties];
        facts[@"constructed_touch_exists"]=@(touch!=nil);
        if (!touch) {
            if (metadata) *metadata=TouchBuilderFailure(@"Private NSTouch initializer returned nil",facts);
            return NULL;
        }
        facts[@"constructed_touch"]=@{@"type":@(touch.type),@"phase":@(touch.phase),@"location":@[@([touch locationInView:nil].x),@([touch locationInView:nil].y)]};
        NSEvent *local=[NSEvent _eventWithTouches:@[touch]];
        facts[@"local_event_exists"]=@(local!=nil);
        facts[@"local_event_type"]=local?@(local.type):NSNull.null;
        CGEventRef serialized=local.CGEvent;
        facts[@"serialized_exists"]=@(serialized!=NULL);
        if (!serialized) {
            if (metadata) *metadata=TouchBuilderFailure(@"Local NSEvent did not serialize to CGEvent",facts);
            return NULL;
        }
        facts[@"original_CG_type"]=@(CGEventGetType(serialized));
        facts[@"original_gesture_subtype_110"]=@(CGEventGetIntegerValueField(serialized,(CGEventField)110));
        event=CGEventCreateCopy(serialized);
        if (!event) {
            if (metadata) *metadata=TouchBuilderFailure(@"CGEvent copy failed",facts);
            return NULL;
        }
        if (!PatchExistingDeviceAndPixelFlags(event,selected,facts)) {
            CFRelease(event);event=NULL;
            if (metadata) *metadata=TouchBuilderFailure(@"Inspected pixel/sender payload update failed",facts);
            return NULL;
        }
        CGEventSetType(event,(CGEventType)29);
        CGEventSetIntegerValueField(event,(CGEventField)110,59);
        CGEventSetLocation(event,location);
        CGEventSetIntegerValueField(event,(CGEventField)51,wid);
        CGEventSetIntegerValueField(event,kCGMouseEventWindowUnderMousePointer,wid);
        CGEventSetIntegerValueField(event,kCGMouseEventWindowUnderMousePointerThatCanHandleThisEvent,wid);
        NSEvent *decoded=[NSEvent eventWithCGEvent:event];
        NSSet<NSTouch *> *touches=[decoded allTouches];
        facts[@"roundtrip_event_type"]=decoded?@(decoded.type):NSNull.null;
        facts[@"roundtrip_touch_count"]=@([touches isKindOfClass:NSSet.class]?touches.count:0);
        facts[@"CG_type"]=@(CGEventGetType(event));
        facts[@"CG_window_field51"]=@(CGEventGetIntegerValueField(event,(CGEventField)51));
        if (![touches isKindOfClass:NSSet.class] || touches.count!=1) {
            CFRelease(event);event=NULL;
            if (metadata) *metadata=TouchBuilderFailure(@"Roundtrip did not preserve exactly one touch",facts);
            return NULL;
        }
        NSTouch *decodedTouch=touches.anyObject;
        NSPoint decodedPoint=[decodedTouch locationInView:nil];
        facts[@"roundtrip_touch"]=@{@"type":@(decodedTouch.type),@"phase":@(decodedTouch.phase),@"location":@[@(decodedPoint.x),@(decodedPoint.y)]};
        BOOL coordinatesMatch=isfinite(decodedPoint.x) && isfinite(decodedPoint.y) && fabs(decodedPoint.x-senderExpected.x)<0.01 && fabs(decodedPoint.y-senderExpected.y)<0.01;
        facts[@"sender_roundtrip_coordinates_match"]=@(coordinatesMatch);
        if (!coordinatesMatch) {
            CFRelease(event);event=NULL;
            if (metadata) *metadata=TouchBuilderFailure(@"Sender-local decoded coordinates differ from inspected type1 fallback projection",facts);
            return NULL;
        }
        if (!decoded || decoded.type!=NSEventTypeDirectTouch || decodedTouch.type!=NSTouchTypeDirect || decodedTouch.phase!=phase) {
            CFRelease(event);event=NULL;
            if (metadata) *metadata=TouchBuilderFailure(@"Roundtrip event/touch type or phase differs",facts);
            return NULL;
        }
        if (phase==NSTouchPhaseEnded || phase==NSTouchPhaseCancelled) [previousPayloadPoints removeObjectForKey:key];
        else previousPayloadPoints[key]=[NSValue valueWithPoint:payloadPoint];
        facts[@"usable"]=@YES;
        facts[@"meaning"]=@"One direct touch and exact phase survived sender-local decoding with the predicted type1 coordinate projection; target contact and delivery still require receiver verification";
        if (metadata) *metadata=facts;
        return event;
    } @catch (NSException *exception) {
        if (event) CFRelease(event);
        facts[@"exception_name"]=exception.name;
        facts[@"exception_reason"]=exception.reason?:@"unspecified";
        if (metadata) *metadata=TouchBuilderFailure(@"Construction or decoding raised an Objective-C exception",facts);
        return NULL;
    }
}
