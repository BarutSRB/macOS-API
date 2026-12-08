#import <AppKit/AppKit.h>
#import <objc/runtime.h>
#import <dlfcn.h>
int main(void) {
 @autoreleasepool {
  dlopen("/System/Library/PrivateFrameworks/WindowManagement.framework/Versions/A/WindowManagement",RTLD_NOW);
  for (NSString *name in @[@"_wmWindow",@"_aux",@"_doUpdateTilingConstraintsImmediately",@"_setTileMinSize:tileMaxSize:tilePreferredSize:"]) {
   Method m=class_getInstanceMethod([NSWindow class],NSSelectorFromString(name));
   printf("%s %s\n",name.UTF8String,m?method_getTypeEncoding(m):"ABSENT");
  }
  Class c=NSClassFromString(@"NSWindowAuxiliary");Ivar iv=class_getInstanceVariable(c,"_wmWindow");
  printf("NSWindowAuxiliary._wmWindow %s offset=%td\n",iv?ivar_getTypeEncoding(iv):"ABSENT",iv?ivar_getOffset(iv):0);
 }
 return 0;
}
