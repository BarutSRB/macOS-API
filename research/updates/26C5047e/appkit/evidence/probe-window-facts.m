#import <AppKit/AppKit.h>
#import <objc/runtime.h>
#import <objc/message.h>
#import <mach-o/dyld.h>
static id field(id obj,const char*n){Ivar iv=class_getInstanceVariable(object_getClass(obj),n);if(!iv)return nil;void *ptr=0;memcpy(&ptr,(char*)(__bridge void*)obj+ivar_getOffset(iv),sizeof(ptr));return (__bridge id)ptr;}
@interface ProbeWindow:NSWindow
@end
@implementation ProbeWindow
-(BOOL)canBecomeKeyWindow{return YES;}
-(BOOL)isKeyWindow{return YES;}
@end
int main(){@autoreleasepool{setbuf(stdout,NULL);[NSApplication sharedApplication];
 uint64_t slide=0;for(uint32_t i=0;i<_dyld_image_count();i++)if(strstr(_dyld_get_image_name(i),"/AppKit.framework/"))slide=_dyld_get_image_vmaddr_slide(i);
 CFStringRef key=(CFStringRef)(0x1e28f2958+slide);char buf[200]={0};if(CFStringGetCString(key,buf,sizeof(buf),kCFStringEncodingUTF8))printf("DISPLAY_TOUCH_KEY %s\n",buf);
 Class c=NSClassFromString(@"NSCGSDisplay");for(NSScreen*s in NSScreen.screens){uint32_t did=[s.deviceDescription[@"NSScreenNumber"] unsignedIntValue];id d=((id(*)(id,SEL,int,double))objc_msgSend)([c alloc],sel_registerName("initWithDisplayID:flipOffset:"),did,0.0);BOOL support=((BOOL(*)(id,SEL))objc_msgSend)(d,sel_registerName("supportsTouch"));printf("SCREEN %u %s supportsTouch=%d\n",did,s.localizedName.UTF8String,support);}
 NSWindow *w=[[ProbeWindow alloc]initWithContentRect:NSMakeRect(-10000,-10000,300,200) styleMask:NSWindowStyleMaskBorderless backing:NSBackingStoreBuffered defer:NO];w.releasedWhenClosed=NO;NSView *v=w.contentView;Class ctl=NSClassFromString(@"NSDocumentNonModalAlertPopoverController");id obj=((id(*)(id,SEL,id,id))objc_msgSend)([ctl alloc],sel_registerName("initWithAnchorView:documentWindowProvider:"),v,^NSWindow*{return w;});printf("CONTROLLER class=%s created=%d\n",object_getClassName(obj),obj!=nil);printf("IDLE_AFTER_INIT %s\n",object_getClassName(field(obj,"idleDetectionInteraction")));
 NSPopover*p=((id(*)(id,SEL))objc_msgSend)(obj,sel_registerName("popover"));printf("POPOVER class=%s behavior=%lu shown=%d\n",object_getClassName(p),(unsigned long)p.behavior,p.shown);printf("IDLE_AFTER_POPOVER %s\n",object_getClassName(field(obj,"idleDetectionInteraction")));
 
 __block BOOL shown=NO,closed=NO;CFAbsoluteTime started=CFAbsoluteTimeGetCurrent();
 ((void(*)(id,SEL,id))objc_msgSend)(obj,sel_registerName("setDidShowHandler:"),^{shown=YES;printf("DID_SHOW elapsed=%.3f\n",CFAbsoluteTimeGetCurrent()-started);});
 ((void(*)(id,SEL,id))objc_msgSend)(obj,sel_registerName("setDidCloseHandler:"),^{closed=YES;printf("DID_CLOSE elapsed=%.3f\n",CFAbsoluteTimeGetCurrent()-started);});
 [w orderFront:nil];NSError*error=[NSError errorWithDomain:@"ArchiveOwnFixture" code:1 userInfo:@{NSLocalizedDescriptionKey:@"Own fixture error"}];
 ((void(*)(id,SEL,id,NSRect,id,NSUInteger,BOOL))objc_msgSend)(obj,sel_registerName("showError:relativeToRect:ofView:preferredEdge:ignoringRecentEvents:"),error,NSMakeRect(10,10,20,20),v,NSMaxYEdge,YES);
 id idle=field(obj,"idleDetectionInteraction");p=((id(*)(id,SEL))objc_msgSend)(obj,sel_registerName("popover"));printf("AFTER_SHOW idle=%s popover=%s shown=%d\n",object_getClassName(idle),object_getClassName(p),p.shown);
 NSWindow *pw=p.contentViewController.view.window;printf("POPOVER_WINDOW class=%s level=%ld styleMask=0x%lx role=%s subrole=%s canBecomeKey=%d closeButton=%d miniaturizeButton=%d zoomButton=%d\n",object_getClassName(pw),(long)pw.level,(unsigned long)pw.styleMask,pw.accessibilityRole.UTF8String,pw.accessibilitySubrole.UTF8String,pw.canBecomeKeyWindow,[pw standardWindowButton:NSWindowCloseButton]!=nil,[pw standardWindowButton:NSWindowMiniaturizeButton]!=nil,[pw standardWindowButton:NSWindowZoomButton]!=nil);
 if(idle){for(const char**n=(const char*[]){"idleTimeInterval","eventMask","isIdle","initialInactiveDuration",NULL};*n;n++){Ivar iv=class_getInstanceVariable(object_getClass(idle),*n);ptrdiff_t o=ivar_getOffset(iv);unsigned long long bits=0;memcpy(&bits,(char*)(__bridge void*)idle+o,8);printf("IDLE_FIELD %s offset=%td bits=0x%llx\n",*n,o,bits);}}
 NSView *border=((id(*)(id,SEL))objc_msgSend)(w,sel_registerName("_borderView"));for(NSGestureRecognizer *gr in border.gestureRecognizers){printf("BORDER_RECOGNIZER %s name=%s allowedTouchTypes=%lu state=%ld\n",object_getClassName(gr),gr.name.UTF8String,(unsigned long)gr.allowedTouchTypes,(long)gr.state);}
 [w makeKeyWindow];printf("OWN_WINDOW_KEY %d\n",w.keyWindow);
 NSEvent *ev=[NSEvent mouseEventWithType:NSEventTypeLeftMouseDragged location:NSMakePoint(15,15) modifierFlags:0 timestamp:NSProcessInfo.processInfo.systemUptime windowNumber:w.windowNumber context:nil eventNumber:1 clickCount:1 pressure:0.2];
 [NSApp sendEvent:ev];if(idle){Ivar iv=class_getInstanceVariable(object_getClass(idle),"isIdle");unsigned char value=*(unsigned char*)((char*)(__bridge void*)idle+ivar_getOffset(iv));printf("IDLE_AFTER_OWN_EVENT %u\n",value);}
 CFAbsoluteTime deadline=started+8.0;while(!closed&&CFAbsoluteTimeGetCurrent()<deadline){@autoreleasepool{[[NSRunLoop mainRunLoop]runMode:NSDefaultRunLoopMode beforeDate:[NSDate dateWithTimeIntervalSinceNow:0.05]];}}
 printf("RESULT shown=%d closed=%d elapsed=%.3f\n",shown,closed,CFAbsoluteTimeGetCurrent()-started);[p close];[w orderOut:nil];[w close];

 for(NSString*sel in @[@"addInteraction:",@"removeInteraction:",@"interactions"]){printf("VIEW_SELECTOR %s available=%d\n",sel.UTF8String,[v respondsToSelector:NSSelectorFromString(sel)]);}
 }
 return 0;}
