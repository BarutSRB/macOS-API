#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>
#import <objc/runtime.h>
#import <dlfcn.h>

static NSArray *methodsForClass(Class cls) {
    NSMutableArray *result = [NSMutableArray array];
    unsigned count = 0;
    Method *methods = class_copyMethodList(cls, &count);
    for (unsigned i = 0; i < count; i++) {
        IMP implementation = method_getImplementation(methods[i]);
        Dl_info image = {0};
        dladdr((void *)implementation, &image);
        [result addObject:@{
            @"selector": NSStringFromSelector(method_getName(methods[i])),
            @"encoding": @(method_getTypeEncoding(methods[i])),
            @"implementation": [NSString stringWithFormat:@"0x%llx", (unsigned long long)implementation],
            @"image": image.dli_fname ? @(image.dli_fname) : @"",
            @"image_base": [NSString stringWithFormat:@"0x%llx", (unsigned long long)image.dli_fbase]
        }];
    }
    free(methods);
    return [result sortedArrayUsingComparator:^NSComparisonResult(NSDictionary *a, NSDictionary *b) {
        return [a[@"selector"] compare:b[@"selector"]];
    }];
}

static NSArray *protocolMethods(Protocol *protocol) {
    NSMutableArray *result = [NSMutableArray array];
    for (int required = 0; required <= 1; required++) {
        unsigned count = 0;
        struct objc_method_description *methods = protocol_copyMethodDescriptionList(protocol, required, YES, &count);
        for (unsigned i = 0; i < count; i++) {
            [result addObject:@{
                @"selector": NSStringFromSelector(methods[i].name),
                @"encoding": methods[i].types ? @(methods[i].types) : @"",
                @"required": @(required)
            }];
        }
        free(methods);
    }
    return result;
}

int main(void) {
    @autoreleasepool {
        NSString *path = @"/System/Library/PrivateFrameworks/WindowManagement.framework/WindowManagement";
        void *handle = dlopen(path.fileSystemRepresentation, RTLD_LAZY | RTLD_LOCAL);
        NSMutableDictionary *output = [NSMutableDictionary dictionary];
        output[@"framework"] = path;
        output[@"loaded"] = @(handle != NULL);
        if (!handle) output[@"load_error"] = @(dlerror());
        NSArray *names = @[@"WMClientWindowManager", @"WMWindowPropertySnapshot", @"_WMWindow", @"_WMWindowConstraints", @"WMWindowTransaction"];
        NSMutableDictionary *classes = [NSMutableDictionary dictionary];
        for (NSString *name in names) {
            Class cls = NSClassFromString(name);
            if (!cls) { classes[name] = @{@"found": @NO}; continue; }
            NSMutableArray *ivars = [NSMutableArray array];
            unsigned count = 0;
            Ivar *list = class_copyIvarList(cls, &count);
            for (unsigned i = 0; i < count; i++) {
                [ivars addObject:@{
                    @"name": @(ivar_getName(list[i])),
                    @"encoding": @(ivar_getTypeEncoding(list[i])),
                    @"offset": @(ivar_getOffset(list[i]))
                }];
            }
            free(list);
            classes[name] = @{
                @"found": @YES,
                @"instance_size": @(class_getInstanceSize(cls)),
                @"instance_methods": methodsForClass(cls),
                @"class_methods": methodsForClass(object_getClass(cls)),
                @"ivars": ivars
            };
        }
        output[@"classes"] = classes;
        NSMutableDictionary *protocols = [NSMutableDictionary dictionary];
        for (NSString *name in @[@"WMClientWindowManagerDelegate", @"WMXPCClientInterface", @"WMXPCServerInterface", @"WMWindowDelegate"]) {
            Protocol *protocol = NSProtocolFromString(name);
            protocols[name] = protocol ? @{@"found": @YES, @"methods": protocolMethods(protocol)} : @{@"found": @NO};
        }
        output[@"protocols"] = protocols;
        output[@"scope"] = @"Runtime declarations only. No client instance, server connection, registration, window lookup or mutation.";
        NSError *error = nil;
        NSData *json = [NSJSONSerialization dataWithJSONObject:output options:NSJSONWritingPrettyPrinted | NSJSONWritingSortedKeys error:&error];
        if (!json) { fprintf(stderr, "%s\n", error.description.UTF8String); return 2; }
        fwrite(json.bytes, 1, json.length, stdout);
        fputc('\n', stdout);
        return handle ? 0 : 1;
    }
}
