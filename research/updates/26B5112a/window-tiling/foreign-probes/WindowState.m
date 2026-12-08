#import <AppKit/AppKit.h>
#import <ApplicationServices/ApplicationServices.h>
#import <dlfcn.h>
#import <unistd.h>

static void emit(NSDictionary *d){NSData *v=[NSJSONSerialization dataWithJSONObject:d options:NSJSONWritingSortedKeys error:NULL];fwrite(v.bytes,1,v.length,stdout);fputc('\n',stdout);}
int main(int argc,const char **argv){@autoreleasepool{
    if(argc<2)return 2;
    pid_t pid=atoi(argv[1]);uint32_t wid=argc>2 ? (uint32_t)strtoul(argv[2],NULL,10) : 0;
    NSArray *all=CFBridgingRelease(CGWindowListCopyWindowInfo(kCGWindowListOptionOnScreenOnly,kCGNullWindowID));
    NSMutableArray *windows=[NSMutableArray array];
    for(NSDictionary *w in all)if([w[(id)kCGWindowOwnerPID] intValue]==pid&&[w[(id)kCGWindowLayer] intValue]==0&&(!wid||[w[(id)kCGWindowNumber] unsignedIntValue]==wid)){
        [windows addObject:@{@"wid":w[(id)kCGWindowNumber],@"pid":w[(id)kCGWindowOwnerPID],@"frame":w[(id)kCGWindowBounds]}];
    }
    NSMutableDictionary *d=[@{@"pid":@(pid),@"caller_pid":@(getpid()),@"windows":windows,@"frontmost_pid":@(NSWorkspace.sharedWorkspace.frontmostApplication.processIdentifier),@"ax_trusted":@(AXIsProcessTrusted())} mutableCopy];
    if(argc>3&&strcmp(argv[3],"activate")==0){d[@"activation_requested"]=@([[NSRunningApplication runningApplicationWithProcessIdentifier:pid] activateWithOptions:0]);}
    if(argc>3&&strcmp(argv[3],"terminate")==0){d[@"termination_requested"]=@([[NSRunningApplication runningApplicationWithProcessIdentifier:pid] terminate]);}
    if(argc==6&&strcmp(argv[3],"sls-move")==0&&windows.count==1){
        void *h=dlopen("/System/Library/PrivateFrameworks/SkyLight.framework/SkyLight",RTLD_NOW);
        int32_t(*connection)(void)=dlsym(h,"SLSMainConnectionID");
        CFTypeRef(*create)(int32_t)=dlsym(h,"SLSTransactionCreate");
        void(*move)(CFTypeRef,uint32_t,CGPoint)=dlsym(h,"SLSTransactionMoveWindowWithGroup");
        void(*commit)(CFTypeRef,int32_t)=dlsym(h,"SLSTransactionCommit");
        if(!connection||!create||!move||!commit)return 7;
        CFTypeRef tx=create(connection());if(!tx)return 8;
        move(tx,wid,CGPointMake(atof(argv[4]),atof(argv[5])));commit(tx,0);CFRelease(tx);
        d[@"sls_move_submitted_without_status"]=@YES;
    }
    if(argc>3&&strcmp(argv[3],"ax-frame")==0&&argc==8&&windows.count==1){
        void *h=dlopen("/System/Library/Frameworks/ApplicationServices.framework/Frameworks/HIServices.framework/HIServices",RTLD_LAZY);
        AXError(*getID)(AXUIElementRef,uint32_t *)=dlsym(h,"_AXUIElementGetWindow");
        AXUIElementRef app=AXUIElementCreateApplication(pid);CFTypeRef values=NULL;
        AXError list=AXUIElementCopyAttributeValue(app,kAXWindowsAttribute,&values);d[@"ax_list_error"]=@(list);
        if(!list&&values&&CFGetTypeID(values)==CFArrayGetTypeID()&&getID){
            for(CFIndex i=0;i<CFArrayGetCount(values);i++){
                AXUIElementRef w=(AXUIElementRef)CFArrayGetValueAtIndex(values,i);uint32_t current=0;
                if(getID(w,&current)||current!=wid)continue;
                CGPoint point=CGPointMake(atof(argv[4]),atof(argv[5]));CGSize size=CGSizeMake(atof(argv[6]),atof(argv[7]));
                AXValueRef sz=AXValueCreate(kAXValueCGSizeType,&size);AXValueRef pt=AXValueCreate(kAXValueCGPointType,&point);
                d[@"ax_size_error"]=@(AXUIElementSetAttributeValue(w,kAXSizeAttribute,sz));d[@"ax_position_error"]=@(AXUIElementSetAttributeValue(w,kAXPositionAttribute,pt));
                CFRelease(sz);CFRelease(pt);break;
            }
        }
        if(values)CFRelease(values);CFRelease(app);
    }
    emit(d);
}return 0;}
