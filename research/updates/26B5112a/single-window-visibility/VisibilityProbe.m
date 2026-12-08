#import <AppKit/AppKit.h>
#import <ApplicationServices/ApplicationServices.h>
#include <dlfcn.h>
#include <unistd.h>

static NSWindow *a;
static NSWindow *b;
static int32_t (*connection)(void);
static CGError (*ordered)(int32_t,uint32_t,uint8_t *);
static CFTypeRef (*createTransaction)(int32_t);
static void (*orderTransaction)(CFTypeRef,uint32_t,int32_t,uint32_t);
static void (*commitTransaction)(CFTypeRef,int32_t);
static CGError (*directOrder)(int32_t,uint32_t,int32_t,uint32_t);

static void emit(NSDictionary *d) {
    NSData *data=[NSJSONSerialization dataWithJSONObject:d options:0 error:nil];
    fwrite(data.bytes,1,data.length,stdout);
    fputc('\n',stdout);
    fflush(stdout);
}

static NSDictionary *windowState(NSWindow *w) {
    uint8_t value=0;
    CGError error=ordered ? ordered(connection(),(uint32_t)w.windowNumber,&value) : kCGErrorNotImplemented;
    NSArray *info=CFBridgingRelease(CGWindowListCopyWindowInfo(kCGWindowListOptionIncludingWindow,(uint32_t)w.windowNumber));
    BOOL onscreen=info.count==1 && [info[0][(id)kCGWindowIsOnscreen] boolValue];
    return @{@"window_id":@(w.windowNumber),@"appkit_visible":@(w.visible),@"miniaturized":@(w.miniaturized),@"ordered_in":@(value),@"ordered_query_error":@(error),@"cg_on_screen":@(onscreen)};
}

static void state(NSString *op) {
    emit(@{@"op":op,@"pid":@(getpid()),@"app_hidden":@(NSApp.hidden),@"A":windowState(a),@"B":windowState(b)});
}

static void command(NSString *op) {
    if ([op isEqual:@"own-direct-hide"]) {
        CGError result=directOrder(connection(),(uint32_t)a.windowNumber,0,0);
        emit(@{@"op":op,@"direct_order_error":@(result)});
        return;
    }
    if ([op isEqual:@"own-hide"]) [a orderOut:nil];
    if ([op isEqual:@"restore"]) {
        if (a.miniaturized) [a deminiaturize:nil];
        [a orderOut:nil];
        [a orderFront:nil];
    }
    if ([op isEqual:@"quit"]) {
        [a orderOut:nil];
        [b orderOut:nil];
        state(op);
        [NSApp terminate:nil];
        return;
    }
    state(op);
}

static int controller(int argc,const char **argv) {
    if (argc<4) return 2;
    pid_t pid=atoi(argv[2]);
    uint32_t wid=(uint32_t)strtoul(argv[3],NULL,10);
    NSArray *info=CFBridgingRelease(CGWindowListCopyWindowInfo(kCGWindowListOptionIncludingWindow,wid));
    BOOL matches=info.count==1 && [info[0][(id)kCGWindowOwnerPID] intValue]==pid && [info[0][(id)kCGWindowNumber] unsignedIntValue]==wid;
    if (!matches) { emit(@{@"error":@"fixture ownership mismatch",@"pid":@(pid),@"window_id":@(wid)});return 3; }
    if (strcmp(argv[1],"--order")==0 || strcmp(argv[1],"--direct")==0) {
        uint8_t before=0,after=0;
        CGError pre=ordered(connection(),wid,&before);
        CGError directResult=kCGErrorNotImplemented;
        BOOL useDirect=strcmp(argv[1],"--direct")==0;
        if (useDirect) directResult=directOrder(connection(),wid,0,0);
        else {
            CFTypeRef tx=createTransaction(connection());
            if (!tx) { emit(@{@"error":@"transaction creation failed"});return 4; }
            orderTransaction(tx,wid,0,0);
            commitTransaction(tx,0);
            CFRelease(tx);
        }
        CGError post=ordered(connection(),wid,&after);
        emit(@{@"op":@"foreign-order-out",@"target_pid":@(pid),@"window_id":@(wid),@"caller_pid":@(getpid()),@"caller_connection":@(connection()),@"before_ordered":@(before),@"after_ordered":@(after),@"before_error":@(pre),@"after_error":@(post),@"commit_has_no_status":@(!useDirect),@"direct_order_error":@(directResult),@"ax_trusted":@(AXIsProcessTrusted())});
        return 0;
    }
    AXUIElementRef app=AXUIElementCreateApplication(pid);
    CFTypeRef windows=NULL;
    AXError error=AXUIElementCopyAttributeValue(app,kAXWindowsAttribute,&windows);
    AXUIElementRef found=NULL;
    if (!error && windows && CFGetTypeID(windows)==CFArrayGetTypeID()) {
        for (CFIndex i=0;i<CFArrayGetCount(windows);i++) {
            AXUIElementRef w=(AXUIElementRef)CFArrayGetValueAtIndex(windows,i);
            CFTypeRef title=NULL;
            if (AXUIElementCopyAttributeValue(w,kAXTitleAttribute,&title)==0 && title && CFGetTypeID(title)==CFStringGetTypeID() && CFEqual(title,CFSTR("API research window A"))) found=w;
            if (title) CFRelease(title);
        }
    }
    Boolean settable=false;
    AXError check=found ? AXUIElementIsAttributeSettable(found,kAXMinimizedAttribute,&settable) : kAXErrorNoValue;
    AXError result=found ? AXUIElementSetAttributeValue(found,kAXMinimizedAttribute,kCFBooleanTrue) : kAXErrorNoValue;
    emit(@{@"op":@"foreign-minimize",@"target_pid":@(pid),@"window_id":@(wid),@"ax_trusted":@(AXIsProcessTrusted()),@"list_error":@(error),@"settable":@(settable),@"settable_error":@(check),@"setter_error":@(result)});
    if (windows) CFRelease(windows);
    CFRelease(app);
    return result ? 5 : 0;
}

int main(int argc,const char **argv) {
    @autoreleasepool {
        NSApplication *app=[NSApplication sharedApplication];
        [app setActivationPolicy:NSApplicationActivationPolicyAccessory];
        void *h=dlopen("/System/Library/PrivateFrameworks/SkyLight.framework/SkyLight",RTLD_NOW);
        connection=dlsym(h,"SLSMainConnectionID");
        ordered=dlsym(h,"SLSWindowIsOrderedIn");
        createTransaction=dlsym(h,"SLSTransactionCreate");
        orderTransaction=dlsym(h,"SLSTransactionOrderWindow");
        commitTransaction=dlsym(h,"SLSTransactionCommit");
        directOrder=dlsym(h,"SLSOrderWindow");
        if (!connection || !ordered || !createTransaction || !orderTransaction || !commitTransaction || !directOrder) return 6;
        if (argc>1) return controller(argc,argv);
        NSUInteger style=NSWindowStyleMaskTitled|NSWindowStyleMaskClosable|NSWindowStyleMaskMiniaturizable|NSWindowStyleMaskResizable;
        a=[[NSWindow alloc] initWithContentRect:NSMakeRect(40,40,360,220) styleMask:style backing:NSBackingStoreBuffered defer:NO];
        b=[[NSWindow alloc] initWithContentRect:NSMakeRect(440,40,360,220) styleMask:style backing:NSBackingStoreBuffered defer:NO];
        a.title=@"API research window A";
        b.title=@"API research window B";
        a.releasedWhenClosed=NO;
        b.releasedWhenClosed=NO;
        a.animationBehavior=NSWindowAnimationBehaviorNone;
        b.animationBehavior=NSWindowAnimationBehaviorNone;
        [a orderFront:nil];
        [b orderFront:nil];
        [app finishLaunching];
        state(@"created");
        [NSThread detachNewThreadWithBlock:^{
            char *line=NULL;size_t capacity=0;
            while (getline(&line,&capacity,stdin)!=-1) {
                @autoreleasepool {
                    NSString *s=[[NSString stringWithUTF8String:line] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
                    dispatch_sync(dispatch_get_main_queue(),^{command(s);});
                }
            }
            free(line);
            dispatch_async(dispatch_get_main_queue(),^{[NSApp terminate:nil];});
        }];
        [app run];
    }
    return 0;
}
