#include <stdbool.h>
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <dlfcn.h>
#include <mach-o/dyld.h>
#include <mach-o/loader.h>
#include <uuid/uuid.h>
int main(int argc, char **argv) {
    if (argc != 3) return 2;
    if (!dlopen("/System/Library/PrivateFrameworks/SkyLight.framework/SkyLight", RTLD_NOW | RTLD_LOCAL)) return 3;
    for (uint32_t i=0;i<_dyld_image_count();i++) {
        const char *path=_dyld_get_image_name(i);
        if (!strstr(path,"/SkyLight.framework/Versions/A/SkyLight")) continue;
        const struct mach_header_64 *h=(const struct mach_header_64 *)_dyld_get_image_header(i);
        const struct load_command *lc=(const struct load_command *)(h+1);
        char observed[37]={0};
        for (uint32_t j=0;j<h->ncmds;j++) {
            if (lc->cmd==LC_UUID) uuid_unparse_upper(((const struct uuid_command *)lc)->uuid,observed);
            lc=(const struct load_command *)((const char *)lc+lc->cmdsize);
        }
        if (strcmp(observed,argv[1])) { fprintf(stderr,"UUID mismatch %s\n",observed); return 4; }
        uintptr_t offset=strtoull(argv[2],NULL,16);
        bool (*fn)(void)=(bool (*)(void))((uintptr_t)h+offset);
        bool value=fn();
        printf("{\"image_uuid\":\"%s\",\"source_offset\":\"0x%llx\",\"WSIsPerTargetTCCSupportAvailable\":%s,\"scope\":\"own helper process\"}\n",observed,(unsigned long long)offset,value?"true":"false");
        return 0;
    }
    return 5;
}
