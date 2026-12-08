#import <AppKit/AppKit.h>
#import <CoreGraphics/CoreGraphics.h>
#import <objc/runtime.h>
#import <dlfcn.h>
#import <unistd.h>

@interface NSObject (TransactionProbeContract)
- (id)initWithWindowID:(NSString *)wid tilingPosition:(NSUInteger)position;
+ (id)actionForRequestTilingPositionActionInfo:(id)info fences:(id)fences;
- (void)addAction:(id)action;
- (void)performWindowTransaction:(id)transaction;
@end
static id retainedClient;
static void emit(NSDictionary *value){
    NSData *data=[NSJSONSerialization dataWithJSONObject:value options:NSJSONWritingSortedKeys error:NULL];
    fwrite(data.bytes,1,data.length,stdout);fputc('\n',stdout);fflush(stdout);
}
int main(int argc,const char **argv){@autoreleasepool{
    if(argc!=5)return 2;
    pid_t pid=atoi(argv[1]);uint32_t wid=(uint32_t)strtoul(argv[2],NULL,10);
    NSString *identifier=@(argv[3]);NSUInteger position=(NSUInteger)strtoul(argv[4],NULL,10);
    NSArray *info=CFBridgingRelease(CGWindowListCopyWindowInfo(kCGWindowListOptionIncludingWindow,wid));
    if(info.count!=1||[info[0][(id)kCGWindowOwnerPID] intValue]!=pid||pid==getpid())return 3;
    [NSApplication sharedApplication];[NSApp setActivationPolicy:NSApplicationActivationPolicyProhibited];
    if(!dlopen("/System/Library/PrivateFrameworks/WindowManagement.framework/WindowManagement",RTLD_NOW|RTLD_LOCAL))return 4;
    NSDictionary *contracts=@{@"WMWindowTransaction":@{@"init":@"@16@0:8",@"addAction:":@"v24@0:8@16"},@"WMClientWindowManager":@{@"init":@"@16@0:8",@"performWindowTransaction:":@"v24@0:8@16"},@"_WMRequestTilingPositionActionInfo":@{@"initWithWindowID:tilingPosition:":@"@32@0:8@16Q24"}};
    for(NSString *name in contracts){for(NSString *selector in contracts[name]){
        Method m=class_getInstanceMethod(NSClassFromString(name),NSSelectorFromString(selector));
        if(!m||strcmp(method_getTypeEncoding(m),[contracts[name][selector] UTF8String]))return 5;
    }}
    Method factory=class_getClassMethod(NSClassFromString(@"WMWindowTransactionAction"),@selector(actionForRequestTilingPositionActionInfo:fences:));
    if(!factory||strcmp(method_getTypeEncoding(factory),"@32@0:8@16@24"))return 6;
    id client=[[NSClassFromString(@"WMClientWindowManager") alloc] init];
    retainedClient=client;
    id tx=[[NSClassFromString(@"WMWindowTransaction") alloc] init];
    id request=[[NSClassFromString(@"_WMRequestTilingPositionActionInfo") alloc] initWithWindowID:identifier tilingPosition:position];
    [tx addAction:[NSClassFromString(@"WMWindowTransactionAction") actionForRequestTilingPositionActionInfo:request fences:nil]];
    emit(@{@"event":@"submitting",@"pid":@(getpid()),@"target_pid":@(pid),@"wid":@(wid),@"identifier":identifier,@"position":@(position),@"request":[request description]});
    [client performWindowTransaction:tx];
    emit(@{@"event":@"submitted_no_acceptance_acknowledgement"});
    [NSThread detachNewThreadWithBlock:^{
        char *line=NULL;size_t capacity=0;
        if(getline(&line,&capacity,stdin)!=-1)dispatch_async(dispatch_get_main_queue(),^{emit(@{@"event":@"controller_stopped"});[NSApp terminate:nil];});
        free(line);
    }];
    [NSApp run];
}return 0;}
