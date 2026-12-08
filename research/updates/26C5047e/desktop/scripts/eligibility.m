#import <Foundation/Foundation.h>
#import <Security/Security.h>
#import <objc/runtime.h>
#import <objc/message.h>
#import <dlfcn.h>
#import <mach/mach.h>
#import <mach/task_info.h>
static void methods(Class cls,BOOL meta) {
 unsigned int count=0;Method *ms=class_copyMethodList(meta?object_getClass(cls):cls,&count);
 for(unsigned i=0;i<count;i++) { const char *n=sel_getName(method_getName(ms[i]));if(strstr(n,"udit")||strstr(n,"oken")||strstr(n,"ntitlement")||strstr(n,"rocess")||strstr(n,"urrent"))printf("method %s %c%s %s\n",class_getName(cls),meta?'+':'-',n,method_getTypeEncoding(ms[i]));} free(ms);
}
int main(void) {setvbuf(stdout,NULL,_IONBF,0);printf("entered_main pid=%d\n",getpid());@autoreleasepool {
 SecTaskRef task=SecTaskCreateFromSelf(NULL);CFErrorRef err=NULL;CFTypeRef value=SecTaskCopyValueForEntitlement(task,CFSTR("com.apple.private.windowmanager.desktopwindowowner"),&err);printf("sectask_entitlement=%s error=%s\n",value?[(__bridge id)value description].UTF8String:"null",err?[(__bridge id)err description].UTF8String:"null");if(value)CFRelease(value);if(err)CFRelease(err);if(task)CFRelease(task);
 void *h=dlopen("/System/Library/PrivateFrameworks/BaseBoard.framework/BaseBoard",RTLD_NOW);printf("baseboard=%s\n",h?"loaded":dlerror());
 for(NSString *name in @[@"BSAuditToken",@"BSProcessHandle",@"BSServiceConnection"]) {Class c=NSClassFromString(name);printf("class %s %s\n",name.UTF8String,c?"present":"absent");if(c){methods(c,YES);methods(c,NO);}}
 Class ac=NSClassFromString(@"BSAuditToken");id at=((id(*)(id,SEL))objc_msgSend)(ac,sel_registerName("tokenForCurrentProcess"));BOOL ah=((BOOL(*)(id,SEL,id))objc_msgSend)(at,sel_registerName("hasEntitlement:"),@"com.apple.private.windowmanager.desktopwindowowner");printf("BSAuditToken_hasEntitlement=%d\n",ah);Class pc=NSClassFromString(@"BSProcessHandle");id ph=((id(*)(id,SEL))objc_msgSend)(pc,sel_registerName("processHandle"));BOOL bh=((BOOL(*)(id,SEL,id))objc_msgSend)(ph,sel_registerName("hasEntitlement:"),@"com.apple.private.windowmanager.desktopwindowowner");printf("BSProcessHandle_hasEntitlement=%d\n",bh);
 return 0;}}
