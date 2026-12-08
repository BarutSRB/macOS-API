#import <AppKit/AppKit.h>
#import <objc/runtime.h>
#import <mach-o/dyld.h>
#import <dlfcn.h>
int main(){ @autoreleasepool {
 intptr_t slide=0;for(uint32_t i=0;i<_dyld_image_count();i++){const char *p=_dyld_get_image_name(i);if(strstr(p,"/AppKit.framework/")){slide=_dyld_get_image_vmaddr_slide(i);printf("IMAGE %s slide=0x%lx\n",p,(unsigned long)slide);}}
 const char *names[]={"NSCGSDisplay","AppKit._NSIdleUserDetectionInteraction","AppKit.WindowGestureInstaller","AppKit._NSPassiveTouchDownGestureRecognizer","NSDocumentNonModalAlertPopoverController",NULL};
 unsigned int allCount=0;Class *all=objc_copyClassList(&allCount);
 for(int k=0;names[k];k++){Class c=NSClassFromString(@(names[k]));if(!c){for(unsigned int j=0;j<allCount;j++){const char*n=class_getName(all[j]);if(strstr(n,k==1?"IdleUserDetection":k==2?"WindowGestureInstaller":k==3?"PassiveTouchDown":"DOESNOTMATCH")){c=all[j];break;}}}printf("CLASS %s resolved=%s\n",names[k],c?class_getName(c):"nil");if(!c)continue;for(int meta=0;meta<2;meta++){unsigned int n=0;Method *ms=class_copyMethodList(meta?object_getClass(c):c,&n);for(unsigned int j=0;j<n;j++)printf("METHOD %c%s 0x%lx %s\n",meta?'+':'-',sel_getName(method_getName(ms[j])),(unsigned long)method_getImplementation(ms[j])-slide,method_getTypeEncoding(ms[j]));free(ms);}unsigned int n=0;Ivar*ivs=class_copyIvarList(c,&n);for(unsigned int j=0;j<n;j++)printf("IVAR %s %td %s\n",ivar_getName(ivs[j]),ivar_getOffset(ivs[j]),ivar_getTypeEncoding(ivs[j])?:"?");free(ivs);}
 free(all);
 }return 0;}
