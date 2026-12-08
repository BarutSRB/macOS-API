#import "TouchSerializationCheck.h"
#import <dlfcn.h>

struct TouchSerializationHIDAccess {
    CFTypeRef (*copy)(CGEventRef);
    CFArrayRef (*children)(CFTypeRef);
    uint32_t (*type)(CFTypeRef);
    uint32_t (*flags)(CFTypeRef);
    uint64_t (*sender)(CFTypeRef);
    int64_t (*integer)(CFTypeRef,uint32_t);
    double (*real)(CFTypeRef,uint32_t);
};

static NSDictionary *TouchSerializationHIDNode(CFTypeRef node,struct TouchSerializationHIDAccess access,NSUInteger depth) {
    NSMutableDictionary *facts=[@{@"type":@(access.type(node)),@"flags":@(access.flags(node)),
        @"sender_id":@(access.sender(node))} mutableCopy];
    if (access.type(node)==11) {
        facts[@"digitizer_x"]=@(access.real(node,0xb0000));
        facts[@"digitizer_y"]=@(access.real(node,0xb0001));
        facts[@"digitizer_identity"]=@(access.integer(node,0xb0005));
        facts[@"digitizer_event_mask"]=@(access.integer(node,0xb0007));
    }
    CFArrayRef values=access.children(node);
    if (!values) {
        facts[@"children"]=@[];
        return facts;
    }
    if (CFGetTypeID(values)!=CFArrayGetTypeID()) {
        facts[@"invalid_child_collection"]=@YES;
        return facts;
    }
    CFIndex count=CFArrayGetCount(values);
    facts[@"child_count"]=@(count);
    if (depth>=4 || count>16) {
        facts[@"inspection_truncated"]=@YES;
        return facts;
    }
    NSMutableArray *children=[NSMutableArray arrayWithCapacity:(NSUInteger)count];
    for (CFIndex index=0;index<count;index++) {
        CFTypeRef child=CFArrayGetValueAtIndex(values,index);
        [children addObject:TouchSerializationHIDNode(child,access,depth+1)];
    }
    facts[@"children"]=children;
    return facts;
}

static NSDictionary *TouchSerializationEventFacts(CGEventRef event,struct TouchSerializationHIDAccess access) {
    CGPoint global=CGEventGetLocation(event);
    NSMutableDictionary *facts=[@{@"CG_type":@(CGEventGetType(event)),@"CG_flags":@(CGEventGetFlags(event)),
        @"timestamp":@(CGEventGetTimestamp(event)),@"global_location":@[@(global.x),@(global.y)],
        @"field51":@(CGEventGetIntegerValueField(event,(CGEventField)51)),
        @"field91":@(CGEventGetIntegerValueField(event,(CGEventField)91)),
        @"field92":@(CGEventGetIntegerValueField(event,(CGEventField)92)),
        @"field18_factory_write":@(CGEventGetIntegerValueField(event,(CGEventField)18)),
        @"field110_gesture_subtype":@(CGEventGetIntegerValueField(event,(CGEventField)110)),
        @"field146_context_id":@(CGEventGetIntegerValueField(event,(CGEventField)146))} mutableCopy];
    CFTypeRef hid=access.copy(event);
    facts[@"has_IOHID_payload"]=@(hid!=NULL);
    if (hid) {
        facts[@"IOHID_payload"]=TouchSerializationHIDNode(hid,access,0);
        CFRelease(hid);
    }
    return facts;
}

NSDictionary *CheckTouchSerialization(CGEventRef event) {
    NSMutableDictionary *result=[@{@"scope":@"Construction-only public CGEventCreateData/CreateFromData roundtrip; no NSEvent decoding, dispatch, posting or device mutation",
        @"tested_build_contract":@"26B123 inspected SkyLight IOHID bridge and IOKit getters",
        @"transport_equivalence_proven":@NO,
        @"inspection_limit":@"Compares CG type, flags, timestamp, global location, target fields and inspected HID type/flags/sender/digitizer coordinates/identity/event mask; not every serialized property"} mutableCopy];
    if (!event) {
        result[@"valid"]=@NO;result[@"reason"]=@"No source event";return result;
    }
    static void *sky;
    static void *io;
    if (!sky) sky=dlopen("/System/Library/PrivateFrameworks/SkyLight.framework/SkyLight",RTLD_NOW|RTLD_LOCAL);
    if (!io) io=dlopen("/System/Library/Frameworks/IOKit.framework/IOKit",RTLD_NOW|RTLD_LOCAL);
    struct TouchSerializationHIDAccess access={
        .copy=sky?dlsym(sky,"SLEventCopyIOHIDEvent"):NULL,
        .children=io?dlsym(io,"IOHIDEventGetChildren"):NULL,
        .type=io?dlsym(io,"IOHIDEventGetType"):NULL,
        .flags=io?dlsym(io,"IOHIDEventGetEventFlags"):NULL,
        .sender=io?dlsym(io,"IOHIDEventGetSenderID"):NULL,
        .integer=io?dlsym(io,"IOHIDEventGetIntegerValue"):NULL,
        .real=io?dlsym(io,"IOHIDEventGetFloatValue"):NULL};
    if (!access.copy || !access.children || !access.type || !access.flags || !access.sender || !access.integer || !access.real) {
        result[@"valid"]=@NO;result[@"reason"]=@"Inspected payload getter unavailable";return result;
    }
    NSDictionary *before=TouchSerializationEventFacts(event,access);
    result[@"before"]=before;
    CFDataRef data=CGEventCreateData(kCFAllocatorDefault,event);
    result[@"serialized_data_created"]=@(data!=NULL);
    if (!data) {
        result[@"valid"]=@NO;result[@"reason"]=@"CGEventCreateData returned NULL";return result;
    }
    result[@"serialized_byte_count"]=@(CFDataGetLength(data));
    CGEventRef restored=CGEventCreateFromData(kCFAllocatorDefault,data);
    CFRelease(data);
    result[@"restored_event_created"]=@(restored!=NULL);
    if (!restored) {
        result[@"valid"]=@NO;result[@"reason"]=@"CGEventCreateFromData returned NULL";return result;
    }
    NSDictionary *after=TouchSerializationEventFacts(restored,access);
    result[@"after"]=after;
    result[@"valid"]=@YES;
    result[@"source_had_IOHID_payload"]=before[@"has_IOHID_payload"];
    result[@"restored_has_IOHID_payload"]=after[@"has_IOHID_payload"];
    result[@"inspected_fields_preserved"]=[NSNumber numberWithBool:[before isEqual:after]];
    result[@"HID_inspected_fields_preserved"]=@([before[@"has_IOHID_payload"] boolValue] &&
        [after[@"has_IOHID_payload"] boolValue] && [before[@"IOHID_payload"] isEqual:after[@"IOHID_payload"]]);
    CFRelease(restored);
    return result;
}
