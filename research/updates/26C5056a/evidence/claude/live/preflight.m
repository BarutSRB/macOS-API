// Non-prompting permission preflight for the current execution context.
#import <Foundation/Foundation.h>
#import <ApplicationServices/ApplicationServices.h>
#import <CoreGraphics/CoreGraphics.h>
int main(void) {
  @autoreleasepool {
    NSDictionary *opts = @{(__bridge NSString *)kAXTrustedCheckOptionPrompt: @NO};
    Boolean ax = AXIsProcessTrustedWithOptions((__bridge CFDictionaryRef)opts);
    printf("AXIsProcessTrustedWithOptions(prompt:false)=%d\n", ax);
    printf("CGPreflightPostEventAccess=%d\n", CGPreflightPostEventAccess());
    printf("CGPreflightListenEventAccess=%d\n", CGPreflightListenEventAccess());
    printf("CGPreflightScreenCaptureAccess=%d\n", CGPreflightScreenCaptureAccess());
    printf("pid=%d ppid=%d\n", getpid(), getppid());
  }
  return 0;
}
