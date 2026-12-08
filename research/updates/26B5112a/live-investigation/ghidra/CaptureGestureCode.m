#import <Foundation/Foundation.h>
#import <mach-o/dyld.h>
#import <mach-o/loader.h>
#import <mach/mach.h>
#import <mach/mach_vm.h>
#import <dlfcn.h>
#import <ptrauth.h>

int main(int argc, const char **argv) {
    @autoreleasepool {
        if (argc != 2) return 2;
        NSString *library = @"/System/Library/PrivateFrameworks/Gestures.framework/Versions/A/Gestures";
        void *handle = dlopen(library.UTF8String, RTLD_NOW);
        if (!handle) return 3;
        intptr_t slide = 0;
        NSString *uuid = @"unknown";
        for (uint32_t i = 0; i < _dyld_image_count(); i++) {
            if (strcmp(_dyld_get_image_name(i), library.UTF8String)) continue;
            slide = _dyld_get_image_vmaddr_slide(i);
            const struct mach_header_64 *header = (const struct mach_header_64 *)_dyld_get_image_header(i);
            const struct load_command *command = (const struct load_command *)(header + 1);
            for (uint32_t j = 0; j < header->ncmds; j++) {
                if (command->cmd == LC_UUID) {
                    uuid_t value;
                    memcpy(value, ((const struct uuid_command *)command)->uuid, 16);
                    uuid = [[NSUUID alloc] initWithUUIDBytes:value].UUIDString;
                }
                command = (const struct load_command *)((const char *)command + command->cmdsize);
            }
        }
        NSArray *names = @[@"ignoreFailedPoints", @"disableBackProjection", @"preferNonAcceleratedScrollingDelta", @"requiresCommonEvents"];
        NSArray *symbols = @[@"$s8Gestures14PanComponentV2V7OptionsV18ignoreFailedPointsAEvgZ", @"$s8Gestures16EdgePanComponentV7OptionsV21disableBackProjectionAEvgZ", @"$s8Gestures18ScrollPanComponentV7OptionsV34preferNonAcceleratedScrollingDeltaAEvgZ", @"$s8Gestures22GestureRelationOptionsV20requiresCommonEventsACvgZ"];
        NSString *directory = @(argv[1]);
        [[NSFileManager defaultManager] createDirectoryAtPath:directory withIntermediateDirectories:YES attributes:nil error:nil];
        NSMutableArray *records = [NSMutableArray array];
        for (NSUInteger i = 0; i < symbols.count; i++) {
            void *pointer = dlsym(handle, [symbols[i] UTF8String]);
            pointer = ptrauth_strip(pointer, ptrauth_key_function_pointer);
            uint32_t bytes[8];
            mach_vm_size_t copied = 0;
            if (!pointer || mach_vm_read_overwrite(mach_task_self(), (mach_vm_address_t)pointer, sizeof(bytes), (mach_vm_address_t)bytes, &copied) != KERN_SUCCESS || copied != sizeof(bytes)) return 4;
            NSUInteger length = sizeof(bytes);
            for (NSUInteger j = 0; j < 8; j++) {
                if (bytes[j] == 0xd65f03c0 || bytes[j] == 0xd65f0fff) { length = (j + 1) * 4; break; }
            }
            NSString *path = [directory stringByAppendingPathComponent:[names[i] stringByAppendingString:@".bin"]];
            [[NSData dataWithBytes:bytes length:length] writeToFile:path atomically:YES];
            [records addObject:@{@"name": names[i], @"symbol": symbols[i], @"unslid_address": [NSString stringWithFormat:@"0x%llx", (uint64_t)pointer-slide], @"runtime_address": [NSString stringWithFormat:@"0x%llx", (uint64_t)pointer], @"length": @(length), @"file": path}];
        }
        NSDictionary *output = @{@"library": library, @"uuid": uuid, @"cache_slide": [NSString stringWithFormat:@"0x%llx", (uint64_t)slide], @"method": @"Read own-process live-cache code only; no getters invoked", @"records": records};
        NSData *json = [NSJSONSerialization dataWithJSONObject:output options:NSJSONWritingPrettyPrinted error:nil];
        fwrite(json.bytes, 1, json.length, stdout);putchar('\n');
    }
    return 0;
}
