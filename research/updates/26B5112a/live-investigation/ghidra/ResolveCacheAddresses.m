#import <Foundation/Foundation.h>
#import <mach-o/dyld.h>
#import <mach/mach.h>
#import <mach/mach_vm.h>
#import <dlfcn.h>
#import <unistd.h>
#import <ptrauth.h>

static BOOL readMemory(uint64_t address, void *output, size_t length) {
    mach_vm_size_t copied = 0;
    return mach_vm_read_overwrite(mach_task_self(), address, length, (mach_vm_address_t)output, &copied) == KERN_SUCCESS && copied == length;
}

static NSString *readName(uint64_t address) {
    NSMutableData *data = [NSMutableData data];
    for (size_t offset = 0; offset < 2048; offset++) {
        char byte;
        if (!readMemory(address + offset, &byte, 1)) return nil;
        if (!byte) return [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
        [data appendBytes:&byte length:1];
    }
    return nil;
}

int main(int argc, const char **argv) {
    @autoreleasepool {
        if (!dlopen("/System/Library/PrivateFrameworks/WindowManagement.framework/Versions/A/WindowManagement", RTLD_NOW)) {
            fprintf(stderr, "%s\n", dlerror());
            return 1;
        }
        intptr_t slide = 0;
        BOOL found = NO;
        for (uint32_t index = 0; index < _dyld_image_count(); index++) {
            if (strstr(_dyld_get_image_name(index), "/WindowManagement.framework/")) {
                slide = _dyld_get_image_vmaddr_slide(index);
                found = YES;
                break;
            }
        }
        if (!found) return 2;
        NSMutableArray *records = [NSMutableArray array];
        for (int index = 1; index < argc; index++) {
            uint64_t unslid = strtoull(argv[index], NULL, 16);
            uint64_t runtime = unslid + slide;
            NSMutableDictionary *record = [@{@"unslid_address": [NSString stringWithFormat:@"0x%llx", unslid], @"runtime_address": [NSString stringWithFormat:@"0x%llx", runtime]} mutableCopy];
            Dl_info info;
            if (dladdr((void *)runtime, &info)) {
                record[@"image"] = @(info.dli_fname ?: "");
                record[@"symbol"] = @(info.dli_sname ?: "");
                record[@"symbol_runtime_address"] = [NSString stringWithFormat:@"0x%llx", (uint64_t)info.dli_saddr];
            }
            uint32_t words[6];
            if (readMemory(runtime, words, sizeof(words))) {
                NSMutableString *bytes = [NSMutableString string];
                for (size_t byte = 0; byte < sizeof(words); byte++) [bytes appendFormat:@"%02x", ((unsigned char *)words)[byte]];
                record[@"bytes_hex"] = bytes;
                uint64_t selectorAddress = 0;
                if ((words[0] & 0x9f00001f) == 0x90000001) {
                    int64_t immediate = ((words[0] >> 29) & 3) | (((words[0] >> 5) & 0x7ffff) << 2);
                    if (immediate & (1 << 20)) immediate -= (1 << 21);
                    uint64_t page = (runtime & ~0xfffULL) + immediate * 4096;
                    if ((words[1] & 0xff8003ff) == 0x91000021) {
                        selectorAddress = page + (((words[1] >> 10) & 0xfff) << ((words[1] & (1 << 22)) ? 12 : 0));
                        record[@"selector_decoder"] = @"ADRP x1 + ADD x1 immediate";
                    } else if ((words[1] & 0xffc003ff) == 0xf9400021) {
                        uint64_t pointerAddress = page + (((words[1] >> 10) & 0xfff) * 8);
                        if (!readMemory(pointerAddress, &selectorAddress, 8)) selectorAddress = 0;
                        record[@"selector_decoder"] = @"ADRP x1 + LDR x1 pointer";
                    }
                }
                if (selectorAddress) {
                    record[@"selector_runtime_address"] = [NSString stringWithFormat:@"0x%llx", selectorAddress];
                    NSString *name = readName(selectorAddress);
                    if (name) record[@"selector"] = name;
                }
                if ((words[0] & 0x9f00001f) == 0x90000011 && (words[1] & 0xff8003ff) == 0x91000231 && (words[2] & 0xffc003ff) == 0xf9400230) {
                    int64_t immediate = ((words[0] >> 29) & 3) | (((words[0] >> 5) & 0x7ffff) << 2);
                    if (immediate & (1 << 20)) immediate -= (1 << 21);
                    uint64_t page = (runtime & ~0xfffULL) + immediate * 4096;
                    uint64_t slot = page + (((words[1] >> 10) & 0xfff) << ((words[1] & (1 << 22)) ? 12 : 0));
                    uint64_t pointer;
                    if (readMemory(slot, &pointer, 8)) {
                        void *target = ptrauth_strip((void *)pointer, ptrauth_key_function_pointer);
                        record[@"indirect_slot_runtime_address"] = [NSString stringWithFormat:@"0x%llx", slot];
                        record[@"indirect_target_runtime_address"] = [NSString stringWithFormat:@"0x%llx", (uint64_t)target];
                        if (dladdr(target, &info)) {
                            record[@"target_image"] = @(info.dli_fname ?: "");
                            record[@"target_symbol"] = @(info.dli_sname ?: "");
                            record[@"target_symbol_exact_entry"] = @((uint64_t)info.dli_saddr == (uint64_t)target);
                        }
                    }
                }
            } else {
                record[@"read_status"] = @"unmapped_or_unreadable_in_resolver";
            }
            [records addObject:record];
        }
        NSDictionary *output = @{@"method": @"local-process shared-cache address/selector inspection", @"cache_slide": [NSString stringWithFormat:@"0x%llx", (uint64_t)slide], @"pid": @(getpid()), @"records": records};
        NSData *json = [NSJSONSerialization dataWithJSONObject:output options:NSJSONWritingPrettyPrinted error:nil];
        fwrite(json.bytes, 1, json.length, stdout);
        putchar('\n');
    }
    return 0;
}
