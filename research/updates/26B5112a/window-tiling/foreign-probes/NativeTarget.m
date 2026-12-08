#import <AppKit/AppKit.h>
#import <ApplicationServices/ApplicationServices.h>
#import <objc/message.h>
#import <objc/runtime.h>
#import <unistd.h>

static NSWindow *window;
static NSUInteger axMoves, axSizes, nativeRequests, nativeCompletions;
static NSArray *rect(NSRect r) { return @[@(r.origin.x),@(r.origin.y),@(r.size.width),@(r.size.height)]; }
static void emit(NSDictionary *d) {
    NSData *json=[NSJSONSerialization dataWithJSONObject:d options:NSJSONWritingSortedKeys error:NULL];
    fwrite(json.bytes,1,json.length,stdout);fputc('\n',stdout);fflush(stdout);
}
static NSDictionary *state(NSString *event) {
    NSArray *info=CFBridgingRelease(CGWindowListCopyWindowInfo(kCGWindowListOptionIncludingWindow,(CGWindowID)window.windowNumber));
    id server=info.count ? info[0][(id)kCGWindowBounds] : NSNull.null;
    SEL s=NSSelectorFromString(@"_persistentIdentifierForWindowManagement");
    id identifier=[window respondsToSelector:s] ? ((id(*)(id,SEL))objc_msgSend)(window,s) : nil;
    id aux=((id(*)(id,SEL))objc_msgSend)(window,NSSelectorFromString(@"_aux"));
    Ivar modelIvar=class_getInstanceVariable([aux class],"_wmWindow");
    id model=modelIvar ? object_getIvar(aux,modelIvar) : nil;
    id serverIdentifier=[model respondsToSelector:NSSelectorFromString(@"windowIdentifier")] ? ((id(*)(id,SEL))objc_msgSend)(model,NSSelectorFromString(@"windowIdentifier")) : nil;
    return @{@"event":event,@"pid":@(getpid()),@"wid":@(window.windowNumber),@"frame":rect(window.frame),@"cg_frame":server,@"identifier":identifier?:NSNull.null,@"server_identifier":serverIdentifier?:NSNull.null,@"frontmost_pid":@(NSWorkspace.sharedWorkspace.frontmostApplication.processIdentifier),@"ax_moves":@(axMoves),@"ax_sizes":@(axSizes),@"native_requests":@(nativeRequests),@"native_completions":@(nativeCompletions),@"ax_trusted":@(AXIsProcessTrusted())};
}
@interface NSWindow (NativeProbeContract)
- (void)accessibilitySetPositionAttribute:(id)value;
- (void)accessibilitySetSizeAttribute:(id)value;
- (void)_resizeFromWindowManagerWithTargetGeometry:(id)geometry springSettings:(id)spring completion:(void (^)(BOOL))completion;
@end
@interface NativeProbeWindow : NSWindow
@end
@implementation NativeProbeWindow
- (void)accessibilitySetPositionAttribute:(id)value { axMoves++;emit(state(@"ax_position"));[super accessibilitySetPositionAttribute:value]; }
- (void)accessibilitySetSizeAttribute:(id)value { axSizes++;emit(state(@"ax_size"));[super accessibilitySetSizeAttribute:value]; }
- (void)_resizeFromWindowManagerWithTargetGeometry:(id)geometry springSettings:(id)spring completion:(void (^)(BOOL))completion {
    nativeRequests++;
    NSMutableDictionary *d=[state(@"native_begin") mutableCopy];
    d[@"geometry"]=[geometry description]?:@"nil";
    emit(d);
    [super _resizeFromWindowManagerWithTargetGeometry:geometry springSettings:spring completion:^(BOOL success) {
        nativeCompletions++;
        NSMutableDictionary *done=[state(@"native_complete") mutableCopy];done[@"success"]=@(success);emit(done);
        if(completion)completion(success);
    }];
}
@end
static void command(NSDictionary *c) {
    NSString *op=c[@"op"];
    if([op isEqual:@"activate"]){[window makeKeyAndOrderFront:nil];[NSApp activate];}
    if([op isEqual:@"ownTile"]){
        NSString *selector=c[@"selector"]?:@"_zoomLeft:";
        ((void(*)(id,SEL,id))objc_msgSend)(window,NSSelectorFromString(selector),nil);
    }
    if([op isEqual:@"reset"]){
        NSArray *a=c[@"frame"]?:@[@140,@180,@820,@560];
        [window setFrame:NSMakeRect([a[0] doubleValue],[a[1] doubleValue],[a[2] doubleValue],[a[3] doubleValue]) display:YES];
    }
    if([op isEqual:@"quit"]){emit(state(@"quit"));[window orderOut:nil];[NSApp terminate:nil];return;}
    emit(state(op?:@"state"));
}
int main(int argc,const char **argv){@autoreleasepool{
    (void)argc;(void)argv;
    NSApplication *app=[NSApplication sharedApplication];
    [app setActivationPolicy:NSApplicationActivationPolicyRegular];
    Method m=class_getInstanceMethod(NSWindow.class,NSSelectorFromString(@"_resizeFromWindowManagerWithTargetGeometry:springSettings:completion:"));
    if(!m||strcmp(method_getTypeEncoding(m),"v40@0:8@16@24@?32")!=0)return 3;
    window=[[NativeProbeWindow alloc] initWithContentRect:NSMakeRect(140,180,820,528) styleMask:NSWindowStyleMaskTitled|NSWindowStyleMaskClosable|NSWindowStyleMaskMiniaturizable|NSWindowStyleMaskResizable backing:NSBackingStoreBuffered defer:NO];
    window.title=@"Disposable native tiling API fixture";window.releasedWhenClosed=NO;
    window.contentMinSize=NSMakeSize(120,100);
    NSTextField *label=[NSTextField labelWithString:@"Native tiling API test — disposable foreign window"];
    label.frame=NSMakeRect(20,30,700,40);[window.contentView addSubview:label];
    [window orderFront:nil];[app finishLaunching];
    for(NSNotificationName name in @[NSWindowDidResizeNotification,NSWindowDidMoveNotification]){
        [[NSNotificationCenter defaultCenter] addObserverForName:name object:window queue:nil usingBlock:^(NSNotification *n){emit(state([n.name isEqual:NSWindowDidResizeNotification]?@"did_resize":@"did_move"));}];
    }
    emit(state(@"created"));
    [NSThread detachNewThreadWithBlock:^{
        char *line=NULL;size_t capacity=0;
        while(getline(&line,&capacity,stdin)!=-1){@autoreleasepool{
            NSDictionary *c=[NSJSONSerialization JSONObjectWithData:[NSData dataWithBytes:line length:strlen(line)] options:0 error:NULL];
            if([c isKindOfClass:NSDictionary.class])dispatch_sync(dispatch_get_main_queue(),^{command(c);});
        }}
        free(line);dispatch_async(dispatch_get_main_queue(),^{[NSApp terminate:nil];});
    }];
    [app run];
}return 0;}
