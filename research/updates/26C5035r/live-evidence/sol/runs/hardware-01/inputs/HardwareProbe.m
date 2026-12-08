#import <Foundation/Foundation.h>
#include <dlfcn.h>
#include <stdint.h>
#include <unistd.h>

typedef bool (*IsDeviceOneOf)(const uint8_t *, ...);

int main(void) {
    @autoreleasepool {
        void *library = dlopen("/usr/lib/libMobileGestalt.dylib", RTLD_NOW);
        if (!library) return 70;
        NSString *symbol = @"MGIsDeviceOneOfType";
        IsDeviceOneOf query = (IsDeviceOneOf)dlsym(library, symbol.UTF8String);
        if (!query) { symbol = @"_MGIsDeviceOneOfType"; query = (IsDeviceOneOf)dlsym(library, symbol.UTF8String); }
        if (!query) return 71;
        static const uint8_t identifiers[4][20] = {
            {0xaa, 0x93, 0xa2, 0x13, 0x6e, 0x94, 0x67, 0xcd, 0x7c, 0xed, 0xc0, 0xd9, 0x44, 0x11, 0x6e, 0x63, 0x2f, 0x90, 0x51, 0xd9},
            {0xd7, 0xd8, 0xc5, 0x29, 0xda, 0x92, 0xe0, 0x37, 0xb5, 0xc4, 0xef, 0x4d, 0x7b, 0x51, 0x76, 0x5b, 0x65, 0x7f, 0x1d, 0xe5},
            {0x77, 0xa8, 0xa2, 0xa6, 0x7c, 0x00, 0xce, 0x4d, 0x35, 0x9b, 0xee, 0x58, 0x2f, 0xc8, 0x17, 0x31, 0x3a, 0x38, 0xdf, 0x30},
            {0xb6, 0xed, 0x04, 0xee, 0x14, 0x04, 0xeb, 0x94, 0xc7, 0x72, 0x7c, 0x5d, 0xef, 0x2a, 0xa6, 0x61, 0x68, 0x34, 0x9f, 0x02}
        };
        bool match = query(identifiers[0], identifiers[1], identifiers[2], identifiers[3], (const uint8_t *)NULL);
        NSDictionary *result = @{@"operation":@"gainmap_device_whitelist", @"pid":@(getpid()), @"symbol":symbol,
                                 @"device_matches_backend_identifiers":@(match), @"identifier_count":@4,
                                 @"calling_contract":@"one fixed pointer followed by three true variadic pointers and null terminator",
                                 @"scope":@"read-only predicate in ordinary process; no forced flags/settings; WindowServer cached byte not read",
                                 @"identifier_provenance":@"exact four 20-byte constants used by current QuartzCore CADeviceSupportsHWGainMap initializer"};
        NSData *data = [NSJSONSerialization dataWithJSONObject:result options:0 error:NULL];
        fwrite(data.bytes, 1, data.length, stdout); fputc('\n', stdout);
    }
    return 0;
}
