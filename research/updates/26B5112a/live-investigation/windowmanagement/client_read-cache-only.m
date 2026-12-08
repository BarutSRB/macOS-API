#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>
#import <objc/runtime.h>
#import <dlfcn.h>
#import <dispatch/dispatch.h>
#import <time.h>

@interface LocalWMClient : NSObject
- (id)stages;
- (id)stageFrames;
- (id)_connection;
- (id)_serverProxy;
@end

static void emit(NSDictionary *value) {
    NSData *json = [NSJSONSerialization dataWithJSONObject:value options:NSJSONWritingSortedKeys error:NULL];
    fwrite(json.bytes, 1, json.length, stdout); fputc('\n', stdout); fflush(stdout);
}

static uint64_t monotonicNs(void) {
    return clock_gettime_nsec_np(CLOCK_MONOTONIC);
}

static NSDictionary *collectionSummary(id value) {
    if (!value) return @{@"is_nil": @YES};
    NSMutableDictionary *summary = [@{@"class": NSStringFromClass([value class]), @"is_nil": @NO} mutableCopy];
    NSMutableDictionary *classes = [NSMutableDictionary dictionary];
    if ([value isKindOfClass:NSDictionary.class]) {
        summary[@"count"] = @([value count]);
        for (id item in [value allValues]) {
            NSString *name = NSStringFromClass([item class]);
            classes[name] = @([classes[name] unsignedIntegerValue] + 1);
        }
    } else if ([value isKindOfClass:NSArray.class]) {
        summary[@"count"] = @([value count]);
        for (id item in value) {
            NSString *name = NSStringFromClass([item class]);
            classes[name] = @([classes[name] unsignedIntegerValue] + 1);
        }
    }
    summary[@"value_classes"] = classes;
    return summary;
}

int main(void) {
    @autoreleasepool {
        emit(@{@"event": @"start", @"pid": @(getpid()), @"main_thread": @(NSThread.isMainThread)});
        if (!dlopen("/System/Library/PrivateFrameworks/WindowManagement.framework/WindowManagement", RTLD_LAZY | RTLD_LOCAL)) {
            fprintf(stderr, "dlopen: %s\n", dlerror()); return 1;
        }
        Class cls = NSClassFromString(@"WMClientWindowManager");
        for (NSString *selector in @[@"init", @"stages", @"stageFrames", @"_connection", @"_serverProxy"]) {
            Method method = class_getInstanceMethod(cls, NSSelectorFromString(selector));
            if (!method || strcmp(method_getTypeEncoding(method), "@16@0:8")) {
                emit(@{@"event": @"abi_mismatch", @"selector": selector}); return 2;
            }
        }
        @try {
            LocalWMClient *client = (LocalWMClient *)[[cls alloc] init];
            emit(@{@"event": @"local_client_initialized", @"class": NSStringFromClass([client class])});
            uint64_t start = monotonicNs();
            emit(@{@"event": @"stages_read_begin"});
            id stages = [client stages];
            emit(@{@"event": @"stages_read_completed", @"elapsed_ns": @(monotonicNs() - start), @"result": collectionSummary(stages)});
            start = monotonicNs();
            id frames = [client stageFrames];
            emit(@{@"event": @"stage_frames_read_completed", @"elapsed_ns": @(monotonicNs() - start), @"result": collectionSummary(frames)});
            Ivar queueIvar = class_getInstanceVariable(cls, "_queue");
            dispatch_queue_t queue = queueIvar ? (dispatch_queue_t)object_getIvar(client, queueIvar) : nil;
            if (!queue) { emit(@{@"event": @"missing_client_queue"}); return 3; }
            dispatch_sync(queue, ^{
                id connection = [client _connection];
                id proxy = [client _serverProxy];
                emit(@{@"event": @"connection_read", @"connection_class": connection ? NSStringFromClass([connection class]) : @"nil", @"proxy_class": proxy ? NSStringFromClass([proxy class]) : @"nil"});
                NSMutableDictionary *caches = [NSMutableDictionary dictionary];
                for (NSString *name in @[@"_activeWindows", @"_cachedWindowIdentifierToWindowSnapshot"]) {
                    Ivar ivar = class_getInstanceVariable(cls, name.UTF8String);
                    id value = ivar ? object_getIvar(client, ivar) : nil;
                    caches[name] = collectionSummary(value);
                }
                emit(@{@"event": @"owned_client_caches_read", @"caches": caches});
            });
            emit(@{@"event": @"complete", @"foreign_window_constraints_obtained": @NO, @"scope": @"Local client initialization, traced read-only stage request, and its own cache inspection only; no window transaction, tiling, activation, resizing or foreign-window mutation."});
            return 0;
        } @catch (NSException *exception) {
            emit(@{@"event": @"exception", @"name": exception.name, @"reason": exception.reason ?: @""}); return 4;
        }
    }
}
