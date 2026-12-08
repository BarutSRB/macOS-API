#import "BenchCommon.h"
#import <MacTypes.h>
#include <stdint.h>

typedef NS_ENUM(int32_t, EventTransportGuardResult) {
    EventTransportGuardNotReady = -70001,
    EventTransportGuardInvalidEvent = -70002,
    EventTransportGuardPermissionUnavailable = -70003,
    EventTransportGuardPrivateUnavailable = -70004
};

NSDictionary *InitializeEventTransport(pid_t pid);
NSDictionary *SelectEventTransport(NSString *name);
int32_t PostTargetEvent(CGEventRef event);
NSString *CurrentEventTransport(void);
void CloseEventTransport(void);
