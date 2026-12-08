// Resolve unslid shared-cache stub addresses (from the archived 26C5056a SkyLight image) to symbols via the live cache.
// Read-only: decodes stub instructions in this process's own mapping of the shared cache, then dladdr().
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <dlfcn.h>
#include <mach-o/dyld.h>
#include <mach-o/loader.h>
#include <ptrauth.h>
#include <uuid/uuid.h>
static const char *SL = "/System/Library/PrivateFrameworks/SkyLight.framework/Versions/A/SkyLight";
static void name_of(uint64_t p, const char *how) {
  Dl_info i; memset(&i, 0, sizeof i);
  void *q = ptrauth_strip((void *)p, ptrauth_key_asia);
  if (dladdr(q, &i) && i.dli_sname) printf("  -> %s %s (%s) +0x%llx\n", how, i.dli_sname, i.dli_fname, (unsigned long long)((uint64_t)q - (uint64_t)i.dli_saddr));
  else printf("  -> %s %p (no symbol)\n", how, q);
}
int main(int argc, char **argv) {
  dlopen(SL, RTLD_LAZY);
  intptr_t slide = 0; const struct mach_header_64 *mh = NULL;
  for (uint32_t k = 0; k < _dyld_image_count(); k++) if (!strcmp(_dyld_get_image_name(k), SL)) { slide = _dyld_get_image_vmaddr_slide(k); mh = (const struct mach_header_64 *)_dyld_get_image_header(k); }
  if (!mh) { puts("SkyLight not found"); return 1; }
  const uint8_t *lc = (const uint8_t *)(mh + 1);
  for (uint32_t c = 0; c < mh->ncmds; c++) { const struct load_command *l = (const void *)lc; if (l->cmd == LC_UUID) { uuid_string_t s; uuid_unparse_upper(((const struct uuid_command *)l)->uuid, s); printf("live SkyLight UUID %s slide 0x%lx\n", s, (long)slide); } lc += l->cmdsize; }
  for (int a = 1; a < argc; a++) {
    uint64_t un = strtoull(argv[a], NULL, 16), live = un + slide; const uint32_t *w = (const uint32_t *)live;
    printf("stub %s live 0x%llx: %08x %08x %08x %08x\n", argv[a], (unsigned long long)live, w[0], w[1], w[2], w[3]);
    name_of(live, "stub itself");
    if ((w[0] & 0xfc000000) == 0x14000000) { int64_t imm = ((int64_t)(w[0] << 6)) >> 4; name_of(live + imm, "b target"); continue; }
    if ((w[0] & 0x9f000000) == 0x90000000) { // adrp
      uint32_t rd = w[0] & 31; int64_t immlo = (w[0] >> 29) & 3, immhi = (w[0] >> 5) & 0x7ffff; int64_t imm = ((immhi << 2) | immlo); imm = (imm << 43) >> 43; imm <<= 12;
      uint64_t page = (live & ~0xfffULL) + imm;
      if ((w[1] & 0xffc00000) == 0xf9400000 && ((w[1] >> 5) & 31) == rd) { uint64_t off = ((w[1] >> 10) & 0xfff) * 8; uint64_t slot = page + off; uint64_t ptr = *(const uint64_t *)slot; printf("  GOT slot 0x%llx ptr 0x%llx\n", (unsigned long long)slot, (unsigned long long)ptr); name_of(ptr, "GOT target"); }
      else if ((w[1] & 0xff800000) == 0x91000000) { uint64_t off = (w[1] >> 10) & 0xfff; uint64_t slot = page + off; uint64_t ptr = *(const uint64_t *)slot; printf("  auth GOT slot 0x%llx ptr 0x%llx\n", (unsigned long long)slot, (unsigned long long)ptr); name_of(ptr, "auth-stub target"); }
    }
  }
  return 0;
}
