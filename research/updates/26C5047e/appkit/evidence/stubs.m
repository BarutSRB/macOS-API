#import <AppKit/AppKit.h>
#import <mach-o/dyld.h>
#import <mach/mach.h>
#import <mach/mach_vm.h>
#import <dlfcn.h>
static int readAt(uint64_t a,void*b,size_t n){mach_vm_size_t got=0;return mach_vm_read_overwrite(mach_task_self(),a,n,(mach_vm_address_t)b,&got)==KERN_SUCCESS&&got==n;}
int main(int argc,char**argv){@autoreleasepool{uint64_t slide=0;for(uint32_t i=0;i<_dyld_image_count();i++)if(strstr(_dyld_get_image_name(i),"/AppKit.framework/"))slide=_dyld_get_image_vmaddr_slide(i);for(int k=1;k<argc;k++){uint64_t a=strtoull(argv[k],0,16),pc=a+slide;uint32_t ins[8]={0};Dl_info d={0};dladdr((void*)pc,&d);printf("TARGET 0x%llx %s %s\n",a,d.dli_fname?:"?",d.dli_sname?:"?");if(!readAt(pc,ins,sizeof(ins)))continue;for(int i=0;i<8;i++)printf("%08x ",ins[i]);puts("");if((ins[0]&0x9f00001f)==0x90000001 && ((ins[1]&0xffc003ff)==0xf9400021 || (ins[1]&0xffc003ff)==0x91000021)){int64_t imm=(((ins[0]>>29)&3)|(((ins[0]>>5)&0x7ffff)<<2));if(imm&(1<<20))imm-=1<<21;uint64_t slot=(pc&~0xfffULL)+(imm<<12)+(((ins[1]>>10)&0xfff)*(((ins[1]&0xffc003ff)==0xf9400021)?8:1)),ptr=slot;if((ins[1]&0xffc003ff)==0x91000021 || readAt(slot,&ptr,8)){char s[240]={0};if(readAt(ptr,s,239))printf("SELECTOR %s\n",s);}}}}return 0;}
