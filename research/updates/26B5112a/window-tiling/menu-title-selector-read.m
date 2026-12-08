#import <Foundation/Foundation.h>
#import <mach-o/dyld.h>
#import <dlfcn.h>
#include <stdint.h>
#include <string.h>
int main(int argc, const char *argv[]) { @autoreleasepool {
    if (argc != 2) return 1;
    void *handle = dlopen("/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit", RTLD_LAZY);
    if (!handle) return 2;
    intptr_t slide = 0;
    for (uint32_t i = 0; i < _dyld_image_count(); i++) {
        if (strcmp(_dyld_get_image_name(i), "/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit") == 0) {
            slide = _dyld_get_image_vmaddr_slide(i);
            break;
        }
    }
    NSData *data = [NSData dataWithContentsOfFile:[NSString stringWithUTF8String:argv[1]]];
    NSArray *records = [NSJSONSerialization JSONObjectWithData:data options:0 error:NULL];
    NSMutableArray *results = [NSMutableArray array];
    for (NSDictionary *record in records) {
        NSMutableDictionary *result = [record mutableCopy];
        uintptr_t address = [record[@"title"] unsignedLongLongValue];
        NSString *title = (__bridge NSString *)(void *)(address + slide);
        result[@"titleAddress"] = [NSString stringWithFormat:@"0x%lx", address];
        result[@"title"] = title;
        address = [record[@"selector"] unsignedLongLongValue];
        result[@"selectorAddress"] = [NSString stringWithFormat:@"0x%lx", address];
        result[@"selector"] = address ? [NSString stringWithUTF8String:(const char *)(address + slide)] : @"(none)";
        [results addObject:result];
    }
    NSData *out = [NSJSONSerialization dataWithJSONObject:results options:NSJSONWritingPrettyPrinted | NSJSONWritingSortedKeys error:NULL];
    fwrite(out.bytes, 1, out.length, stdout);
    puts("");
    return 0;
}}
