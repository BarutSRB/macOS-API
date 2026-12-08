#import "EventTransport.h"
#import <dlfcn.h>
#include <stddef.h>

_Static_assert(sizeof(ProcessSerialNumber)==8,"Current target PSN ABI is8 bytes");
_Static_assert(offsetof(ProcessSerialNumber,highLongOfPSN)==0,"PSN high offset");
_Static_assert(offsetof(ProcessSerialNumber,lowLongOfPSN)==4,"PSN low offset");

typedef OSStatus (*GetProcessForPIDFunction)(pid_t,ProcessSerialNumber *);
typedef int32_t (*PostEventToPSNFunction)(CGEventRef,ProcessSerialNumber);

static pid_t targetPID;
static ProcessSerialNumber targetPSN;
static BOOL psnValid;
static BOOL postingStarted;
static BOOL postingAccess;
static BOOL axTrusted;
static NSRunningApplication *targetApplication;
static NSString *transportName=@"pid";
static void *servicesLibrary;
static void *skyLightLibrary;
static PostEventToPSNFunction sleventPost;
static PostEventToPSNFunction slseventPost;

void CloseEventTransport(void) {
    sleventPost=NULL;slseventPost=NULL;
    if (skyLightLibrary) dlclose(skyLightLibrary);
    if (servicesLibrary) dlclose(servicesLibrary);
    skyLightLibrary=NULL;servicesLibrary=NULL;
    targetPID=0;targetPSN=(ProcessSerialNumber){0,0};psnValid=NO;postingStarted=NO;transportName=@"pid";
    postingAccess=NO;axTrusted=NO;targetApplication=nil;
}

NSString *CurrentEventTransport(void) { return transportName; }

NSDictionary *InitializeEventTransport(pid_t pid) {
    if (![NSThread isMainThread] || postingStarted) {
        return @{@"initialized":@NO,@"reason":@"Initialization requires main thread before the first event post",@"transport":transportName};
    }
    CloseEventTransport();
    if (pid<=0 || pid==getpid()) {
        return @{@"initialized":@NO,@"reason":@"A distinct positive target PID is required"};
    }
    targetPID=pid;
    targetApplication=[NSRunningApplication runningApplicationWithProcessIdentifier:pid];
    if (!targetApplication || targetApplication.terminated) {
        CloseEventTransport();return @{@"initialized":@NO,@"reason":@"Live target required"};
    }
    postingAccess=CGPreflightPostEventAccess();axTrusted=AXIsProcessTrusted();
    servicesLibrary=dlopen("/System/Library/Frameworks/ApplicationServices.framework/ApplicationServices",RTLD_NOW|RTLD_LOCAL);
    skyLightLibrary=dlopen("/System/Library/PrivateFrameworks/SkyLight.framework/SkyLight",RTLD_NOW|RTLD_LOCAL);
    GetProcessForPIDFunction resolvePSN=servicesLibrary?dlsym(servicesLibrary,"GetProcessForPID"):NULL;
    sleventPost=skyLightLibrary?dlsym(skyLightLibrary,"SLEventPostEventToPSN"):NULL;
    slseventPost=skyLightLibrary?dlsym(skyLightLibrary,"SLSEventPostEventToPSN"):NULL;
    OSStatus psnStatus=resolvePSN?resolvePSN(pid,&targetPSN):(OSStatus)EventTransportGuardPrivateUnavailable;
    psnValid=psnStatus==0 && (targetPSN.highLongOfPSN || targetPSN.lowLongOfPSN);
    return @{@"initialized":@YES,@"target_pid":@(pid),@"transport":transportName,
        @"post_access_preflight":@(postingAccess),@"ax_trusted":@(axTrusted),
        @"psn_resolver_available":@(resolvePSN!=NULL),@"psn_status":@(psnStatus),@"psn_valid":@(psnValid),
        @"psn_high":@(targetPSN.highLongOfPSN),@"psn_low":@(targetPSN.lowLongOfPSN),
        @"slevent_available":@(sleventPost!=NULL),@"slsevent_available":@(slseventPost!=NULL),
        @"public_result_contract":@"Zero means the public posting function was called; it is not a delivery or resize acknowledgement",
        @"scope":@"Read-only target resolution and cached function lookup; no event posted and no permission request"};
}

NSDictionary *SelectEventTransport(NSString *name) {
    if (![NSThread isMainThread] || !targetPID || postingStarted) {
        return @{@"selected":@NO,@"transport":transportName,@"reason":@"Selection requires initialized main-thread state before the first event post"};
    }
    BOOL publicRoute=[name isEqualToString:@"pid"];
    BOOL slevent=[name isEqualToString:@"slevent"];
    BOOL slsevent=[name isEqualToString:@"slsevent"];
    if (!(publicRoute || slevent || slsevent)) {
        return @{@"selected":@NO,@"transport":transportName,@"reason":@"Unknown event transport"};
    }
    BOOL postAccess=CGPreflightPostEventAccess();
    BOOL trusted=AXIsProcessTrusted();
    postingAccess=postAccess;axTrusted=trusted;
    if (!publicRoute && (!postAccess || !trusted || !psnValid || (slevent && !sleventPost) || (slsevent && !slseventPost))) {
        return @{@"selected":@NO,@"transport":transportName,@"requested_transport":name,
            @"post_access_preflight":@(postAccess),@"ax_trusted":@(trusted),@"psn_valid":@(psnValid),
            @"reason":@"Private route requires existing posting access, AX trust, a valid target PSN and a resolved wrapper"};
    }
    transportName=publicRoute?@"pid":slevent?@"slevent":@"slsevent";
    return @{@"selected":@YES,@"transport":transportName,@"post_access_preflight":@(postAccess),@"ax_trusted":@(trusted),
        @"result_contract":publicRoute?@"Zero is an unacknowledged public post":@"Unmodified private wrapper int32 result; target delivery and native resize remain unproven"};
}

int32_t PostTargetEvent(CGEventRef event) {
    if (![NSThread isMainThread] || !targetPID || !targetApplication || targetApplication.terminated) return EventTransportGuardNotReady;
    if (!event || CFGetTypeID(event)!=CGEventGetTypeID()) return EventTransportGuardInvalidEvent;
    int64_t encodedPID=CGEventGetIntegerValueField(event,kCGEventTargetUnixProcessID);
    if (encodedPID && encodedPID!=targetPID) return EventTransportGuardInvalidEvent;
    if (!postingAccess) return EventTransportGuardPermissionUnavailable;
    if ([transportName isEqualToString:@"pid"]) {
        postingStarted=YES;
        CGEventPostToPid(targetPID,event);
        return 0;
    }
    if (!axTrusted || !psnValid) return EventTransportGuardPermissionUnavailable;
    PostEventToPSNFunction post=[transportName isEqualToString:@"slevent"]?sleventPost:slseventPost;
    if (!post) return EventTransportGuardPrivateUnavailable;
    postingStarted=YES;
    return post(event,targetPSN);
}
