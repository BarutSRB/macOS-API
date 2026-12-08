#import "MousePacer.h"
#import "ExternalMouse.h"
#import <QuartzCore/QuartzCore.h>
#include <math.h>

@interface ExternalMousePacer : NSObject {
    NSRunningApplication *_target;
    NSString *_mode;
    CGRect _sourceFrame;
    double _targetWidth;
    int64_t _tag;
    void (^_completion)(NSDictionary *);
    CADisplayLink *_link;
    uint64_t _requestStart;
    uint64_t _lastPostEnd;
    double _nsPerTick;
    double _sourceInvokeNS;
    double _sourceEnqueueNS;
    NSUInteger _eventCount;
    NSMutableArray<NSNumber *> *_callbackTicks;
    NSMutableDictionary<NSString *, NSDictionary *> *_replies;
    BOOL _secondCallback;
    BOOL _updateSubmitted;
    BOOL _endAttempted;
    BOOL _senderActive;
    BOOL _allAccepted;
    BOOL _finished;
}
- (instancetype)initWithTarget:(NSRunningApplication *)target mode:(NSString *)mode frame:(CGRect)frame
    targetWidth:(double)targetWidth tag:(int64_t)tag requestStart:(uint64_t)requestStart
    nsPerTick:(double)nsPerTick completion:(void (^)(NSDictionary *))completion;
- (BOOL)scheduleOnScreen:(NSScreen *)screen;
- (void)cancel;
@end

static ExternalMousePacer *pendingPacer;
static double pacerNSPerTick;

static NSDictionary *PacerRejected(NSString *reason, uint64_t requestStart) {
    uint64_t now=BenchNow();
    return @{@"posted":@NO,@"reason":reason,@"start_ticks":@(requestStart),
        @"request_start_ticks":@(requestStart),@"completion_ticks":@(now),@"post_end_ticks":@0,
        @"invoke_ns":@((now-requestStart)*pacerNSPerTick),@"source_invoke_ns":@0,
        @"source_enqueue_ns":@0,@"enqueue_ns":@0,@"ns_per_tick":@(pacerNSPerTick),
        @"event_count":@0,@"callback_ticks":@[],@"geometry_verified":@NO,
        @"cancel_up_reply":@{@"attempted":@NO,@"posted":@NO,@"reason":@"No gesture was submitted"},
        @"scope":@"Sender validation only; receiver geometry is unverified"};
}

@implementation ExternalMousePacer
- (instancetype)initWithTarget:(NSRunningApplication *)target mode:(NSString *)mode frame:(CGRect)frame
    targetWidth:(double)targetWidth tag:(int64_t)tag requestStart:(uint64_t)requestStart
    nsPerTick:(double)nsPerTick completion:(void (^)(NSDictionary *))completion {
    self=[super init];
    if (self) {
        _target=target;_mode=[mode copy];_sourceFrame=frame;_targetWidth=targetWidth;_tag=tag;
        _requestStart=requestStart;_nsPerTick=nsPerTick;_completion=[completion copy];
        _callbackTicks=[NSMutableArray arrayWithCapacity:2];_replies=[NSMutableDictionary dictionaryWithCapacity:4];
        _allAccepted=YES;
    }
    return self;
}

- (void)recordReply:(NSDictionary *)reply phase:(NSString *)phase {
    _replies[phase]=reply;
    _sourceInvokeNS+=[reply[@"invoke_ns"] doubleValue];
    _sourceEnqueueNS+=[reply[@"enqueue_ns"] doubleValue];
    _eventCount+=[reply[@"event_count"] unsignedIntegerValue];
    uint64_t postEnd=[reply[@"post_end_ticks"] unsignedLongLongValue];
    if (postEnd>_lastPostEnd) _lastPostEnd=postEnd;
    if (reply[@"sender_active"]) _senderActive=[reply[@"sender_active"] boolValue];
    _allAccepted=_allAccepted && [reply[@"posted"] boolValue];
}

- (void)finish:(BOOL)success reason:(NSString *)reason {
    if (_finished) return;
    _finished=YES;
    [_link invalidate];_link=nil;
    NSDictionary *cancelUp=nil;
    if (!success) {
        if (_senderActive && !_endAttempted && !_target.terminated) {
            _endAttempted=YES;
            CGRect endFrame=_sourceFrame;
            if (_updateSubmitted) endFrame.size.width=_targetWidth;
            NSDictionary *reply=ApplyExternalMouse(@"end",endFrame,endFrame.size.width,_tag);
            [self recordReply:reply phase:@"cancel_up"];
            NSMutableDictionary *details=[reply mutableCopy];details[@"attempted"]=@YES;
            cancelUp=details;
        } else {
            NSString *skipReason=_target.terminated?@"Target terminated; no input posted":
                (_endAttempted?@"Mouse up already attempted":@"No held sender gesture");
            cancelUp=@{@"attempted":@NO,@"posted":@NO,@"reason":skipReason};
        }
    }
    uint64_t completionTicks=BenchNow();
    NSMutableDictionary *result=[@{@"posted":@(success && _allAccepted),@"mode":_mode,
        @"target_pid":@(_target.processIdentifier),@"target_terminated":@(_target.terminated),
        @"start_ticks":@(_requestStart),@"request_start_ticks":@(_requestStart),
        @"completion_ticks":@(completionTicks),@"post_end_ticks":@(_lastPostEnd),
        @"invoke_ns":@((completionTicks-_requestStart)*_nsPerTick),
        @"source_invoke_ns":@(_sourceInvokeNS),@"source_enqueue_ns":@(_sourceEnqueueNS),
        @"enqueue_ns":@(_sourceEnqueueNS),@"ns_per_tick":@(_nsPerTick),@"event_count":@(_eventCount),
        @"callback_ticks":[_callbackTicks copy],@"replies":[_replies copy],
        @"sender_active":@(_senderActive),@"geometry_verified":@NO,
        @"scope":@"Two display-link callbacks; total time includes initial display wait. Accepted posts do not prove receiver geometry"} mutableCopy];
    if (reason) result[@"reason"]=reason;
    if (cancelUp) result[@"cancel_up_reply"]=cancelUp;
    void (^completion)(NSDictionary *)=_completion;_completion=nil;
    if (pendingPacer==self) pendingPacer=nil;
    completion(result);
}

- (void)displayLinkDidFire:(CADisplayLink *)link {
    (void)link;
    if (_finished) return;
    [_callbackTicks addObject:@(BenchNow())];
    if (_target.terminated) {
        [self finish:NO reason:@"Target terminated before display callback"];return;
    }
    if (!_secondCallback) {
        _secondCallback=YES;
        NSDictionary *reply=ApplyExternalMouse(@"begin",_sourceFrame,_targetWidth,_tag);
        [self recordReply:reply phase:@"begin"];
        if (![reply[@"posted"] boolValue]) [self finish:NO reason:@"Begin input was rejected"];
        return;
    }
    NSDictionary *reply=ApplyExternalMouse(@"update",_sourceFrame,_targetWidth,_tag);
    _updateSubmitted=[reply[@"event_count"] unsignedIntegerValue]>0;
    [self recordReply:reply phase:@"update"];
    if (![reply[@"posted"] boolValue]) {
        [self finish:NO reason:@"Update input was rejected"];return;
    }
    if ([_mode isEqualToString:@"full"]) {
        if (_target.terminated) {
            [self finish:NO reason:@"Target terminated before mouse up"];return;
        }
        _endAttempted=YES;
        CGRect endFrame=_sourceFrame;endFrame.size.width=_targetWidth;
        reply=ApplyExternalMouse(@"end",endFrame,_targetWidth,_tag);
        [self recordReply:reply phase:@"end"];
        if (![reply[@"posted"] boolValue]) {
            [self finish:NO reason:@"Mouse up input was rejected"];return;
        }
    }
    [self finish:YES reason:nil];
}

- (BOOL)scheduleOnScreen:(NSScreen *)screen {
    _link=[screen displayLinkWithTarget:self selector:@selector(displayLinkDidFire:)];
    if (!_link) {
        [self finish:NO reason:@"Display link unavailable"];return NO;
    }
    [_link addToRunLoop:NSRunLoop.mainRunLoop forMode:NSRunLoopCommonModes];
    return YES;
}

- (void)cancel {
    [self finish:NO reason:@"Paced input cancelled"];
}
@end

BOOL StartPacedExternalMouse(pid_t pid, NSString *mode, CGRect frame, double targetWidth,
    int64_t tag, void (^completion)(NSDictionary *)) {
    uint64_t requestStart=BenchNow();
    if (!completion) return NO;
    if (![NSThread isMainThread]) {
        completion(PacerRejected(@"Paced input requires the main thread",requestStart));return NO;
    }
    if (!pacerNSPerTick) {
        mach_timebase_info_data_t timebase;
        if (mach_timebase_info(&timebase)!=KERN_SUCCESS || !timebase.numer || !timebase.denom) {
            completion(PacerRejected(@"Clock conversion unavailable",requestStart));return NO;
        }
        pacerNSPerTick=(double)timebase.numer/timebase.denom;
    }
    if (pendingPacer || !ExternalMouseCanBegin(pid) || pid<=0 || pid==getpid() ||
        !([mode isEqualToString:@"full"] || [mode isEqualToString:@"start"]) ||
        !isfinite(frame.origin.x) || !isfinite(frame.origin.y) || !isfinite(frame.size.width) ||
        !isfinite(frame.size.height) || frame.size.width<500 || frame.size.width>800 ||
        fabs(frame.size.height-450)>0.01 || !isfinite(targetWidth) || targetWidth<500 || targetWidth>800) {
        completion(PacerRejected(@"Invalid target/frame/mode or pending/held sender gesture",requestStart));return NO;
    }
    NSRunningApplication *target=[NSRunningApplication runningApplicationWithProcessIdentifier:pid];
    NSScreen *screen=NSScreen.screens.firstObject;
    if (!target || target.terminated || !screen) {
        completion(PacerRejected(@"Live target or display unavailable",requestStart));return NO;
    }
    ExternalMousePacer *pacer=[[ExternalMousePacer alloc] initWithTarget:target mode:mode frame:frame
        targetWidth:targetWidth tag:tag requestStart:requestStart nsPerTick:pacerNSPerTick completion:completion];
    pendingPacer=pacer;
    return [pacer scheduleOnScreen:screen];
}

void CancelPacedExternalMouse(void) {
    NSCAssert([NSThread isMainThread],@"CancelPacedExternalMouse requires the main thread");
    if (![NSThread isMainThread]) return;
    ExternalMousePacer *pacer=pendingPacer;
    [pacer cancel];
}
