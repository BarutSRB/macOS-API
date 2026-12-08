#import <Foundation/Foundation.h>
#import <mach-o/dyld.h>
#import <mach/mach.h>
#import <mach/mach_vm.h>
#import <objc/runtime.h>
#import <dlfcn.h>
#import <ptrauth.h>
#include <stdint.h>
#include <string.h>
static int readMemory(uintptr_t addr, void *out, size_t count) {
    mach_vm_size_t copied = 0;
    return mach_vm_read_overwrite(mach_task_self(), addr, count, (mach_vm_address_t)out, &copied) == KERN_SUCCESS && copied == count;
}
static void namePointer(uintptr_t p) {
    char buf[200] = {0};
    if (readMemory(p,buf,sizeof(buf)-1)) {
        int ok=1;
        for (int i=0; i<sizeof(buf)-1 && buf[i]; i++) if (buf[i]<32 || buf[i]>126) ok=0;
        if(ok) printf(" string=%s",buf);
    }
}
int main(void) { @autoreleasepool {
    void *h=dlopen("/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit", RTLD_LAZY);
    if(!h) { puts(dlerror()); return 1; }
    intptr_t slide=0;int found=0;
    for(uint32_t i=0;i<_dyld_image_count();i++) if(strcmp(_dyld_get_image_name(i),"/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit")==0) {slide=_dyld_get_image_vmaddr_slide(i);found=1;break;}
    if(!found)return 2;
    printf("AppKit slide=0x%lx\n",(unsigned long)slide);
    uintptr_t targets[]={0x1900144f0,0x190054ad0,0x190054430,0x190084110,0x19000b0f0,0x19002d160,0x190070640,0x19008d870,0x19002eec0,0x1900851d0,0x1900338e0,0x190081630,0x190081640};
    for(int t=0;t<sizeof(targets)/sizeof(targets[0]);t++) {
        uintptr_t base=targets[t]+slide; uint64_t registers[32]={0};
        printf("unslid=0x%lx loaded=0x%lx\n",targets[t],base);
        for(int i=0;i<5;i++) {
            uint32_t w;uintptr_t pc=base+i*4;
            if(!readMemory(pc,&w,4)){puts(" unreadable");break;}
            printf(" +%02x %08x",i*4,w);
            if((w&0x9f000000)==0x90000000) {
                int rd=w&31;int64_t imm=(((uint64_t)(w>>5)&0x7ffff)<<2)|((w>>29)&3);
                if(imm&(1<<20)) imm-=(1<<21);
                registers[rd]=(pc&~0xfffULL)+(imm<<12);
                printf(" ADRP x%d=0x%llx",rd,registers[rd]);
            } else if((w&0xff000000)==0x91000000) {
                int rd=w&31,rn=(w>>5)&31;uint64_t imm=(w>>10)&4095;if(w&(1<<22))imm<<=12;
                registers[rd]=registers[rn]+imm;
                printf(" ADD x%d,x%d value=0x%llx",rd,rn,registers[rd]);namePointer(registers[rd]);
            } else if((w&0xffc00000)==0xf9400000) {
                int rt=w&31,rn=(w>>5)&31;uintptr_t loc=registers[rn]+((w>>10)&4095)*8;
                uintptr_t value=0;
                if(readMemory(loc,&value,8)) {
                    registers[rt]=value;
                    printf(" LDR x%d,[x%d] address=0x%lx value=0x%lx",rt,rn,loc,value);
                    namePointer(value);
                }
            } else if((w&0xfc000000)==0x14000000) {
                int64_t imm=w&0x3ffffff;if(imm&(1<<25))imm-=(1<<26);
                uintptr_t dest=pc+(imm<<2);Dl_info info={0};
                printf(" B 0x%lx",dest-slide);
                if(dladdr((void*)dest,&info))printf(" symbol=%s image=%s",info.dli_sname?:"?",info.dli_fname?:"?");
            }
            puts("");
        }
    }
    uintptr_t global=0x1ed8e1f60+slide,value=0;
    if(readMemory(global,&value,8)) {
        uintptr_t clean=(uintptr_t)ptrauth_strip((void*)value,ptrauth_key_process_independent_data);
        printf("global unslid=0x1ed8e1f60 value=0x%lx stripped=0x%lx",value,clean);
        if(clean)printf(" class=%s",object_getClassName((__bridge id)(void*)clean));
        puts("");
    }
    return 0;
}}
