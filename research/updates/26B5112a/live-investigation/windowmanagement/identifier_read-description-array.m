#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>
#import <objc/runtime.h>
#import <dlfcn.h>

@interface LocalWindowMetadata : NSObject
- (instancetype)initWithWindowIdentifier:(NSString *)identifier;
- (NSString *)windowIdentifier;
- (id)windowConstraints;
@end

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        if (argc != 4) { fprintf(stderr, "usage: identifier_read pid window-id persistent-identifier\n"); return 1; }
        int pid = atoi(argv[1]);
        unsigned wid = (unsigned)strtoul(argv[2], NULL, 10);
        NSString *identifier = @(argv[3]);
        NSArray *descriptions = CFBridgingRelease(CGWindowListCreateDescriptionFromArray((__bridge CFArrayRef)@[@(wid)]));
        NSDictionary *native = descriptions.firstObject;
        if ([native[(id)kCGWindowOwnerPID] intValue] != pid || [native[(id)kCGWindowNumber] unsignedIntValue] != wid) {
            fprintf(stderr, "target identity mismatch or missing target\n"); return 2;
        }
        if (!dlopen("/System/Library/PrivateFrameworks/WindowManagement.framework/WindowManagement", RTLD_LAZY | RTLD_LOCAL)) {
            fprintf(stderr, "dlopen: %s\n", dlerror()); return 3;
        }
        NSMutableArray *results = [NSMutableArray array];
        for (NSString *name in @[@"_WMWindow", @"WMWindowPropertySnapshot"]) {
            Class cls = NSClassFromString(name);
            NSDictionary *contracts = @{
                @"initWithWindowIdentifier:": @"@24@0:8@16",
                @"windowIdentifier": @"@16@0:8",
                @"windowConstraints": @"@16@0:8"
            };
            for (NSString *selector in contracts) {
                Method method = class_getInstanceMethod(cls, NSSelectorFromString(selector));
                if (!method || strcmp(method_getTypeEncoding(method), [contracts[selector] UTF8String])) {
                    fprintf(stderr, "ABI mismatch: %s %s\n", name.UTF8String, selector.UTF8String); return 4;
                }
            }
            @try {
                LocalWindowMetadata *value = [(LocalWindowMetadata *)[cls alloc] initWithWindowIdentifier:identifier];
                id constraints = [value windowConstraints];
                [results addObject:@{
                    @"class": name,
                    @"identifier_equal": @([[value windowIdentifier] isEqualToString:identifier]),
                    @"window_constraints_nil": @(constraints == nil),
                    @"window_constraints_class": constraints ? NSStringFromClass([constraints class]) : [NSNull null]
                }];
            } @catch (NSException *exception) {
                fprintf(stderr, "%s: %s\n", exception.name.UTF8String, exception.reason.UTF8String); return 5;
            }
        }
        NSDictionary *output = @{
            @"target_pid": @(pid),
            @"target_window_id": @(wid),
            @"native_identity_verified": @YES,
            @"target_persistent_identifier": identifier,
            @"local_metadata_results": results,
            @"scope": @"Local metadata initialization and getters only. Identical target persistent identifier is not assumed to be a server windowIdentifier. No setters, window transaction, tiling, resize, activation or target mutation.",
            @"foreign_window_constraints_obtained": @NO
        };
        NSData *json = [NSJSONSerialization dataWithJSONObject:output options:NSJSONWritingPrettyPrinted | NSJSONWritingSortedKeys error:NULL];
        fwrite(json.bytes, 1, json.length, stdout); fputc('\n', stdout);
        return 0;
    }
}
