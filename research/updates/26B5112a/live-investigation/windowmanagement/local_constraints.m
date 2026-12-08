#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>
#import <objc/runtime.h>
#import <dlfcn.h>

@interface LocalConstraints : NSObject <NSCopying, NSSecureCoding>
- (instancetype)initWithMinSize:(CGSize)minimum maxSize:(CGSize)maximum preferredSize:(CGSize)preferred;
- (CGSize)minSize;
- (CGSize)maxSize;
- (CGSize)preferredSize;
@end

static NSDictionary *sizes(LocalConstraints *value) {
    CGSize minimum = [value minSize];
    CGSize maximum = [value maxSize];
    CGSize preferred = [value preferredSize];
    return @{
        @"minimum": @[@(minimum.width), @(minimum.height)],
        @"maximum": @[@(maximum.width), @(maximum.height)],
        @"preferred": @[@(preferred.width), @(preferred.height)]
    };
}

int main(void) {
    @autoreleasepool {
        if (!dlopen("/System/Library/PrivateFrameworks/WindowManagement.framework/WindowManagement", RTLD_LAZY | RTLD_LOCAL)) {
            fprintf(stderr, "dlopen: %s\n", dlerror()); return 1;
        }
        Class cls = NSClassFromString(@"_WMWindowConstraints");
        NSDictionary *contracts = @{
            @"initWithMinSize:maxSize:preferredSize:": @"@64@0:8{CGSize=dd}16{CGSize=dd}32{CGSize=dd}48",
            @"minSize": @"{CGSize=dd}16@0:8",
            @"maxSize": @"{CGSize=dd}16@0:8",
            @"preferredSize": @"{CGSize=dd}16@0:8"
        };
        for (NSString *selector in contracts) {
            Method method = class_getInstanceMethod(cls, NSSelectorFromString(selector));
            const char *encoding = method ? method_getTypeEncoding(method) : NULL;
            if (!encoding || strcmp(encoding, [contracts[selector] UTF8String])) {
                fprintf(stderr, "ABI mismatch for %s\n", selector.UTF8String); return 2;
            }
        }
        @try {
            LocalConstraints *value = [(LocalConstraints *)[cls alloc]
                initWithMinSize:CGSizeMake(600, 400)
                maxSize:CGSizeMake(1600, 1000)
                preferredSize:CGSizeMake(900, 650)];
            LocalConstraints *copied = [value copy];
            NSError *archiveError = nil;
            NSData *archive = [NSKeyedArchiver archivedDataWithRootObject:value requiringSecureCoding:YES error:&archiveError];
            NSError *decodeError = nil;
            LocalConstraints *decoded = archive ? [NSKeyedUnarchiver unarchivedObjectOfClass:cls fromData:archive error:&decodeError] : nil;
            NSDictionary *output = @{
                @"value": sizes(value),
                @"copy": sizes(copied),
                @"copy_equal": @([value isEqual:copied]),
                @"copy_same_object": @(value == copied),
                @"secure_archive_bytes": @(archive.length),
                @"decoded": decoded ? sizes(decoded) : @{},
                @"decoded_equal": @(decoded && [value isEqual:decoded]),
                @"archive_error": archiveError ? archiveError.description : [NSNull null],
                @"decode_error": decodeError ? decodeError.description : [NSNull null],
                @"scope": @"Local metadata value only: no window owner, no server client, no connection/registration, no foreign-window access proof."
            };
            NSData *json = [NSJSONSerialization dataWithJSONObject:output options:NSJSONWritingPrettyPrinted | NSJSONWritingSortedKeys error:NULL];
            fwrite(json.bytes, 1, json.length, stdout); fputc('\n', stdout);
            return decoded && [value isEqual:decoded] ? 0 : 3;
        } @catch (NSException *exception) {
            fprintf(stderr, "%s: %s\n", exception.name.UTF8String, exception.reason.UTF8String); return 4;
        }
    }
}
