#import <Foundation/Foundation.h>
#import <ApplicationServices/ApplicationServices.h>
#include <dlfcn.h>
int main(int argc, char **argv) {
 @autoreleasepool {
  void *his=dlopen("/System/Library/Frameworks/ApplicationServices.framework/Frameworks/HIServices.framework/HIServices",RTLD_LAZY|RTLD_LOCAL);
  void *flags=dlopen("/usr/lib/system/libsystem_featureflags.dylib",RTLD_LAZY|RTLD_LOCAL);
  CFStringRef *key=dlsym(his,"kAXTrustedCheckOptionTargetBundleIdentifier");
  CFStringRef *all=dlsym(his,"kAXTrustedCheckTargetAllApplications");
  BOOL (*feature)(const char*,const char*)=dlsym(flags,"_os_feature_enabled_impl");
  NSMutableDictionary *r=[NSMutableDictionary dictionary];
  r[@"feature_symbol"]=@(feature!=NULL);
  if(feature){r[@"TCC/AX_PER_APP_PERMISSIONS"]=@(feature("TCC","AX_PER_APP_PERMISSIONS"));r[@"WindowServer/PerTargetTCCSupport"]=@(feature("WindowServer","PerTargetTCCSupport"));}
  r[@"target_key_symbol"]=@(key!=NULL);r[@"all_targets_symbol"]=@(all!=NULL);
  if(key)r[@"target_key"]=(__bridge NSString*)*key;
  if(all)r[@"all_targets_value"]=(__bridge NSString*)*all;
  r[@"listen_event_preflight"]=@(CGPreflightListenEventAccess());
  r[@"post_event_preflight"]=@(CGPreflightPostEventAccess());
  r[@"global_trusted"]=@(AXIsProcessTrusted());
  r[@"options_prompt_false"]=@(AXIsProcessTrustedWithOptions((__bridge CFDictionaryRef)@{(__bridge NSString*)kAXTrustedCheckOptionPrompt:@NO}));
  if(key&&all){
   NSString *k=(__bridge NSString*)*key;
   NSArray *values=@[@"com.apple.finder",@"com.apple.TextEdit",@"invalid.omniwm.research.nonexistent",(__bridge NSString*)*all,@[@"com.apple.finder",@"com.apple.TextEdit"]];
   NSMutableArray *queries=[NSMutableArray array];
   for(id v in values){BOOL result=AXIsProcessTrustedWithOptions((__bridge CFDictionaryRef)@{k:v,(__bridge NSString*)kAXTrustedCheckOptionPrompt:@NO});[queries addObject:@{@"target":v,@"trusted":@(result)}];}
   r[@"queries"]=queries;
  }
  NSData *d=[NSJSONSerialization dataWithJSONObject:r options:NSJSONWritingPrettyPrinted|NSJSONWritingSortedKeys error:NULL];if(argc>1){[d writeToFile:[NSString stringWithUTF8String:argv[1]] atomically:YES];}else{fwrite(d.bytes,1,d.length,stdout);puts("");}
 }
 return 0;
}
