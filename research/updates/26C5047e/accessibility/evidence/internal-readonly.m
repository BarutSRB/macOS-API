#import <Foundation/Foundation.h>
#import <ApplicationServices/ApplicationServices.h>
#include <dlfcn.h>
#include <mach-o/loader.h>
#include <ptrauth.h>
int main(void) {@autoreleasepool {
 void *exported=dlsym(RTLD_DEFAULT,"AXIsProcessTrustedWithOptions");Dl_info info={0};dladdr(exported,&info);
 const struct mach_header_64 *h=info.dli_fbase;const uint8_t *c=(const uint8_t*)h+sizeof(*h);NSString *uuid=@"unknown";
 for(uint32_t i=0;i<h->ncmds;i++){const struct load_command*l=(const void*)c;if(l->cmd==LC_UUID){const struct uuid_command*u=(const void*)l;uuid=[[NSUUID alloc]initWithUUIDBytes:u->uuid].UUIDString;}c+=l->cmdsize;}
 if(![uuid isEqualToString:@"91D2B96A-7BC0-3CC8-8FD7-5E42C53E5B62"]){fprintf(stderr,"HIServices UUID mismatch\n");return 2;}
 uintptr_t slide=(uintptr_t)exported-0x1929faef8ULL;
 BOOL (*available)(void)=ptrauth_sign_unauthenticated((void*)(slide+0x192a0663cULL),ptrauth_key_function_pointer,0);
 BOOL (*feature)(void)=ptrauth_sign_unauthenticated((void*)(slide+0x192a1029cULL),ptrauth_key_function_pointer,0);
 NSDictionary*r=@{@"image":@(info.dli_fname),@"image_uuid":uuid,@"internal_feature_enabled":@(feature()),@"any_target_query_available":@(available()),@"global_trusted":@(AXIsProcessTrusted())};
 NSData*d=[NSJSONSerialization dataWithJSONObject:r options:NSJSONWritingPrettyPrinted|NSJSONWritingSortedKeys error:NULL];fwrite(d.bytes,1,d.length,stdout);puts("");
}return 0;}
