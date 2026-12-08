#import "AppleEventProbe.h"
#import <Carbon/Carbon.h>
#include <math.h>

static NSString *ProbeFourCC(DescType value) {
    char bytes[5]={(char)(value>>24),(char)(value>>16),(char)(value>>8),(char)value,0};
    for (NSUInteger i=0;i<4;i++) if (bytes[i]<32 || bytes[i]>126) return [NSString stringWithFormat:@"0x%08x",(unsigned int)value];
    return [NSString stringWithUTF8String:bytes];
}

static NSDictionary *ProbeDescriptor(const AEDesc *descriptor, CGRect targetBounds) {
    Size size=AEGetDescDataSize(descriptor);
    NSMutableDictionary *result=[@{@"type":ProbeFourCC(descriptor->descriptorType),@"byte_count":@(size)} mutableCopy];
    if (size<0 || size>65536) {
        result[@"read_error"]=@"Descriptor size exceeds bounded read";
        return result;
    }
    NSMutableData *data=[NSMutableData dataWithLength:(NSUInteger)size];
    OSErr error=AEGetDescData(descriptor,data.mutableBytes,size);
    result[@"data_error"]=@(error);
    if (error!=noErr) return result;
    result[@"data_base64"]=[data base64EncodedStringWithOptions:0];
    if (descriptor->descriptorType==typeQDRectangle && size==(Size)sizeof(Rect)) {
        Rect rectangle;
        memcpy(&rectangle,data.bytes,sizeof(rectangle));
        CGRect bounds=CGRectMake(rectangle.left,rectangle.top,rectangle.right-rectangle.left,rectangle.bottom-rectangle.top);
        result[@"native_layout_qdrect"]=@[@(bounds.origin.x),@(bounds.origin.y),@(bounds.size.width),@(bounds.size.height)];
        result[@"native_layout_matches_input"]=@(fabs(bounds.origin.x-targetBounds.origin.x)<0.01 && fabs(bounds.origin.y-targetBounds.origin.y)<0.01 && fabs(bounds.size.width-targetBounds.size.width)<0.01 && fabs(bounds.size.height-targetBounds.size.height)<0.01);
        result[@"decode_scope"]=@"Native-layout QDRect observation only; target identity and destination rectangle are not both established by this function signature.";
    }
    return result;
}

NSDictionary *ProbeAppleEventBounds(pid_t pid, BOOL allowWrite, CGRect targetBounds) {
    NSMutableDictionary *result=[@{@"operation":@"apple_event_bounds",@"target_pid":@(pid),@"write_requested":@(allowWrite),@"write_attempted":@NO,
        @"input_bounds":@[@(targetBounds.origin.x),@(targetBounds.origin.y),@(targetBounds.size.width),@(targetBounds.size.height)],
        @"scope":@"Read-only standard first scripting window bounds query; no custom target handler or osascript."} mutableCopy];
    if (pid<=0 || pid==getpid()) {
        result[@"input_error"]=@"A distinct positive disposable target PID is required";
        return result;
    }
    AEAddressDesc address={typeNull,NULL};
    AEDesc container={typeNull,NULL},ordinal={typeNull,NULL},window={typeNull,NULL},propertyKey={typeNull,NULL},property={typeNull,NULL},value={typeNull,NULL};
    AppleEvent event={typeNull,NULL},reply={typeNull,NULL};
    OSErr error=AECreateDesc(typeKernelProcessID,&pid,sizeof(pid),&address);
    result[@"address_error"]=@(error);
    do {
        if (error!=noErr) break;
        OSStatus permission=AEDeterminePermissionToAutomateTarget(&address,kAECoreSuite,kAEGetData,false);
        result[@"permission_error"]=@(permission);
        result[@"prompt_allowed"]=@NO;
        if (permission!=noErr) {
            result[@"read_not_attempted"]=@"No-prompt permission preflight did not authorize the standard get event";
            break;
        }
        DescType first=kAEFirst;
        error=AECreateDesc(typeNull,NULL,0,&container);
        if (error==noErr) error=AECreateDesc(typeAbsoluteOrdinal,&first,sizeof(first),&ordinal);
        if (error==noErr) error=CreateObjSpecifier(cWindow,&container,formAbsolutePosition,&ordinal,false,&window);
        DescType boundsProperty=pBounds;
        if (error==noErr) error=AECreateDesc(typeType,&boundsProperty,sizeof(boundsProperty),&propertyKey);
        if (error==noErr) error=CreateObjSpecifier(cProperty,&window,formPropertyID,&propertyKey,false,&property);
        if (error==noErr) error=AECreateAppleEvent(kAECoreSuite,kAEGetData,&address,kAutoGenerateReturnID,kAnyTransactionID,&event);
        if (error==noErr) error=AEPutParamDesc(&event,keyDirectObject,&property);
        result[@"construction_error"]=@(error);
        if (error!=noErr) break;
        uint64_t start=BenchNow();
        OSStatus send=AESendMessage(&event,&reply,kAEWaitReply|kAENeverInteract|kAEDoNotPromptForUserConsent,60);
        uint64_t elapsed=BenchNow()-start;
        result[@"read_send_error"]=@(send);
        result[@"read_send_ns"]=@(BenchNS(elapsed));
        result[@"timeout_ticks"]=@60;
        result[@"specifier"]=@"bounds (pbnd) of first window (cwin, absolute ordinal firs) in target process";
        if (send!=noErr) break;
        SInt32 targetError=0;
        Size actualSize=0;
        DescType actualType=typeNull;
        OSErr targetErrorRead=AEGetParamPtr(&reply,keyErrorNumber,typeSInt32,&actualType,&targetError,sizeof(targetError),&actualSize);
        result[@"reply_error_parameter_status"]=@(targetErrorRead);
        if (targetErrorRead==noErr) {
            result[@"target_error"]=@(targetError);
            if (targetError!=noErr) break;
        } else if (targetErrorRead!=errAEDescNotFound) break;
        error=AEGetParamDesc(&reply,keyDirectObject,typeWildCard,&value);
        result[@"reply_value_error"]=@(error);
        if (error==noErr) result[@"returned_descriptor"]=ProbeDescriptor(&value,targetBounds);
    } while (false);
    result[@"write_not_attempted"]=@"The input supplies neither an unambiguous scripting-window identity plus known current bounds nor a separate destination rectangle. A first-window lookup is not sufficient authority to mutate the intended fixture window.";
    AEDisposeDesc(&value);
    AEDisposeDesc(&reply);
    AEDisposeDesc(&event);
    AEDisposeDesc(&property);
    AEDisposeDesc(&propertyKey);
    AEDisposeDesc(&window);
    AEDisposeDesc(&ordinal);
    AEDisposeDesc(&container);
    AEDisposeDesc(&address);
    return result;
}
