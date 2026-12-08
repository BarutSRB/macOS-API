#import <AppKit/AppKit.h>
#include <dlfcn.h>
#include <mach/mach.h>
#include <mach/mig_errors.h>
#include <mach/ndr.h>
#include <unistd.h>

static void EmitTouch(NSDictionary *value) {
    NSError *error = nil;
    NSData *data = [NSJSONSerialization dataWithJSONObject:value options:0 error:&error];
    if (!data) { fprintf(stderr, "%s\n", error.description.UTF8String); exit(40); }
    fwrite(data.bytes, 1, data.length, stdout); fputc('\n', stdout); fflush(stdout);
}

typedef struct {
    mach_msg_header_t header;
    NDR_record_t ndr;
    uint8_t enabled;
    uint8_t padding[3];
} TouchRequest;

_Static_assert(sizeof(TouchRequest) == sizeof(mach_msg_header_t) + sizeof(NDR_record_t) + sizeof(uint32_t), "MIG request layout");

int main(int argc, const char **argv) {
    @autoreleasepool {
        [NSApplication.sharedApplication setActivationPolicy:NSApplicationActivationPolicyAccessory];
        void *security = dlopen("/System/Library/Frameworks/Security.framework/Security", RTLD_NOW);
        CFTypeRef (*create)(CFAllocatorRef) = dlsym(security, "SecTaskCreateFromSelf");
        CFTypeRef (*copy)(CFTypeRef, CFStringRef, CFErrorRef *) = dlsym(security, "SecTaskCopyValueForEntitlement");
        if (!create || !copy) { EmitTouch(@{@"error":@"entitlement_query_unavailable"}); return 41; }
        CFTypeRef task = create(NULL);
        if (!task) { EmitTouch(@{@"error":@"entitlement_task_creation_failed"}); return 42; }
        CFErrorRef error = NULL;
        CFTypeRef entitlement = copy(task, CFSTR("com.apple.private.SkyLight.accessibility.ui"), &error);
        BOOL knownAbsent = !error && (!entitlement || (CFGetTypeID(entitlement) == CFBooleanGetTypeID() && !CFBooleanGetValue(entitlement)));
        NSDictionary *entitlementResult = @{@"value":entitlement ? [(__bridge id)entitlement description] : NSNull.null,
                                           @"error":error ? [(__bridge id)error description] : NSNull.null,
                                           @"known_absent_or_false":@(knownAbsent)};
        if (entitlement) CFRelease(entitlement);
        if (error) CFRelease(error);
        CFRelease(task);
        if (!knownAbsent) { EmitTouch(@{@"error":@"touch_request_not_safe_for_unknown_or_entitled_caller", @"entitlement":entitlementResult}); return 43; }
        void *sky = dlopen("/System/Library/PrivateFrameworks/SkyLight.framework/SkyLight", RTLD_NOW);
        int32_t (*setter)(bool) = dlsym(sky, "SLSSetAccessibilityTouchEnabled");
        int32_t (*cid)(void) = dlsym(sky, "SLSMainConnectionID");
        if (!setter || !cid) return 44;
        if (argc == 2 && strcmp(argv[1], "--wrapper-only") == 0) {
            EmitTouch(@{@"operation":@"unentitled_touch_wrapper", @"pid":@(getpid()), @"cid":@(cid()),
                        @"entitlement":entitlementResult,
                        @"calls":@[@{@"enabled":@NO, @"transport_status":@(setter(false))},
                                   @{@"enabled":@YES, @"transport_status":@(setter(true))}],
                        @"scope":@"ordinary caller with absent private entitlement; transport status only; no state-change assertion"});
            return 0;
        }
        if (argc != 1) return 49;
        uintptr_t branchAddress = (uintptr_t)setter + (0x182915fa4 - 0x182915f7c);
        uint32_t branch = *(const uint32_t *)branchAddress;
        if (branch != UINT32_C(0x97f698ec)) { EmitTouch(@{@"error":@"reviewed_client_branch_changed", @"instruction":@(branch)}); return 45; }
        int64_t displacement = (int64_t)((int32_t)(branch << 6) >> 6) * 4;
        uintptr_t helperAddress = branchAddress + displacement;
        Dl_info setterInfo = {0}, helperInfo = {0};
        if (!dladdr((void *)setter, &setterInfo) || !dladdr((void *)helperAddress, &helperInfo) || setterInfo.dli_fbase != helperInfo.dli_fbase) return 46;
        mach_port_t (*mainPort)(void) = (mach_port_t (*)(void))helperAddress;
        int32_t connection = cid();
        mach_port_t destination = mainPort();
        if (!connection || destination == MACH_PORT_NULL) return 47;
        mach_port_t replyPort = MACH_PORT_NULL;
        kern_return_t allocate = mach_port_allocate(mach_task_self(), MACH_PORT_RIGHT_RECEIVE, &replyPort);
        if (allocate != KERN_SUCCESS) return 48;
        TouchRequest request = {0};
        request.header.msgh_bits = MACH_MSGH_BITS(MACH_MSG_TYPE_COPY_SEND, MACH_MSG_TYPE_MAKE_SEND_ONCE);
        request.header.msgh_size = sizeof(request);
        request.header.msgh_remote_port = destination;
        request.header.msgh_local_port = replyPort;
        request.header.msgh_id = 0x77b8;
        request.ndr = NDR_record;
        request.enabled = false;
        const mach_msg_timeout_t failureDeadlineMilliseconds = 2000;
        mach_msg_return_t send = mach_msg(&request.header, MACH_SEND_MSG | MACH_SEND_TIMEOUT,
                                         sizeof(request), 0, MACH_PORT_NULL, failureDeadlineMilliseconds, MACH_PORT_NULL);
        union { mig_reply_error_t reply; uint8_t storage[sizeof(mig_reply_error_t) + sizeof(mach_msg_max_trailer_t)]; } response = {0};
        mach_msg_return_t receive = MACH_RCV_INVALID_NAME;
        if (send == MACH_MSG_SUCCESS)
            receive = mach_msg(&response.reply.Head, MACH_RCV_MSG | MACH_RCV_TIMEOUT, 0, sizeof(response),
                               replyPort, failureDeadlineMilliseconds, MACH_PORT_NULL);
        kern_return_t cleanup = mach_port_mod_refs(mach_task_self(), replyPort, MACH_PORT_RIGHT_RECEIVE, -1);
        NSMutableDictionary *result = [@{@"operation":@"unentitled_touch_request", @"pid":@(getpid()), @"cid":@(connection),
                                        @"entitlement":entitlementResult, @"request_id":@(request.header.msgh_id),
                                        @"requested_enabled":@NO, @"send_status":@(send), @"receive_status":@(receive), @"reply_port_cleanup_status":@(cleanup),
                                        @"port_helper_branch_instruction":@(branch),
                                        @"scope":@"ordinary caller; no entitlement changes; a reply deadline is not a denial"} mutableCopy];
        BOOL exactReply = receive == MACH_MSG_SUCCESS && response.reply.Head.msgh_size == sizeof(mig_reply_error_t) &&
                          response.reply.Head.msgh_id == request.header.msgh_id + 100 &&
                          !(response.reply.Head.msgh_bits & MACH_MSGH_BITS_COMPLEX) &&
                          memcmp(&response.reply.NDR, &NDR_record, sizeof(NDR_record)) == 0;
        if (receive == MACH_MSG_SUCCESS) {
            result[@"uninterpreted_reply"] = @{@"id":@(response.reply.Head.msgh_id), @"size":@(response.reply.Head.msgh_size),
                                                @"bits":@(response.reply.Head.msgh_bits), @"status_field":@(response.reply.RetCode),
                                                @"ndr_hex":[[NSData dataWithBytes:&response.reply.NDR length:sizeof(NDR_record)] description],
                                                @"native_ndr_hex":[[NSData dataWithBytes:&NDR_record length:sizeof(NDR_record)] description]};
        }
        result[@"matching_reply"] = @(exactReply);
        if (exactReply) result[@"receiver_status"] = @(response.reply.RetCode);
        if (exactReply && response.reply.RetCode == 0x3ea) {
            result[@"public_wrapper_send_results"] = @[@{ @"enabled":@NO, @"transport_status":@(setter(false)) },
                                                       @{ @"enabled":@YES, @"transport_status":@(setter(true)) }];
            result[@"interpretation"] = @"exact receiver reply matches retained entitlement-denial path; wrapper results are transport only";
        } else result[@"interpretation"] = @"no proven receiver denial; no enable request submitted; original touch state unknown";
        EmitTouch(result);
    }
    return 0;
}
