#import <Foundation/Foundation.h>
#import <dlfcn.h>
#import <objc/runtime.h>

static NSString *protocolNames(Class cls) {
    unsigned count = 0;
    Protocol *__unsafe_unretained *protocols = class_copyProtocolList(cls, &count);
    NSMutableArray<NSString *> *names = [NSMutableArray arrayWithCapacity:count];
    for (unsigned i = 0; i < count; i++) {
        [names addObject:@(protocol_getName(protocols[i]))];
    }
    free(protocols);
    [names sortUsingSelector:@selector(compare:)];
    return [names componentsJoinedByString:@", "];
}

static void addDeclarations(Class cls, NSString *name, NSMutableSet<NSString *> *lines) {
    Class superclass = class_getSuperclass(cls);
    [lines addObject:[NSString stringWithFormat:@"%@ : %s <%@>", name, superclass ? class_getName(superclass) : "", protocolNames(cls)]];

    unsigned ivarCount = 0;
    Ivar *ivars = class_copyIvarList(cls, &ivarCount);
    for (unsigned i = 0; i < ivarCount; i++) {
        [lines addObject:[NSString stringWithFormat:@"%@ ivar %s %s", name, ivar_getName(ivars[i]) ?: "", ivar_getTypeEncoding(ivars[i]) ?: ""]];
    }
    free(ivars);

    for (int meta = 0; meta < 2; meta++) {
        unsigned propertyCount = 0;
        objc_property_t *properties = class_copyPropertyList(meta ? object_getClass(cls) : cls, &propertyCount);
        for (unsigned i = 0; i < propertyCount; i++) {
            [lines addObject:[NSString stringWithFormat:@"%@ %s %s %s", name, meta ? "class-property" : "property", property_getName(properties[i]), property_getAttributes(properties[i]) ?: ""]];
        }
        free(properties);
    }
}

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        if (argc < 3) {
            fprintf(stderr, "usage: %s <output-dir> <image>...\n", argv[0]);
            return 2;
        }
        NSMutableDictionary<NSString *, NSMutableSet<NSString *> *> *linesByImage = [NSMutableDictionary dictionary];
        for (int i = 2; i < argc; i++) {
            if (!dlopen(argv[i], RTLD_LAZY)) {
                fprintf(stderr, "%s\n", dlerror());
                return 1;
            }
            linesByImage[@(argv[i])] = [NSMutableSet set];
        }

        unsigned classCount = 0;
        Class *classes = objc_copyClassList(&classCount);
        for (unsigned c = 0; c < classCount; c++) {
            Class cls = classes[c];
            NSString *name = @(class_getName(cls));
            const char *image = class_getImageName(cls);
            NSMutableSet<NSString *> *owner = image ? linesByImage[@(image)] : nil;
            if (owner) {
                addDeclarations(cls, name, owner);
            }
            for (int meta = 0; meta < 2; meta++) {
                unsigned methodCount = 0;
                Method *methods = class_copyMethodList(meta ? object_getClass(cls) : cls, &methodCount);
                for (unsigned m = 0; m < methodCount; m++) {
                    Dl_info info;
                    if (!dladdr((const void *)method_getImplementation(methods[m]), &info) || !info.dli_fname) {
                        continue;
                    }
                    NSMutableSet<NSString *> *lines = linesByImage[@(info.dli_fname)];
                    [lines addObject:[NSString stringWithFormat:@"%@ %c%s %s", name, meta ? '+' : '-', sel_getName(method_getName(methods[m])), method_getTypeEncoding(methods[m]) ?: ""]];
                }
                free(methods);
            }
        }
        free(classes);

        NSString *outputDirectory = @(argv[1]);
        [[NSFileManager defaultManager] createDirectoryAtPath:outputDirectory withIntermediateDirectories:YES attributes:nil error:nil];
        for (NSString *image in linesByImage) {
            NSArray<NSString *> *sorted = [linesByImage[image].allObjects sortedArrayUsingSelector:@selector(compare:)];
            NSString *contents = [[sorted componentsJoinedByString:@"\n"] stringByAppendingString:@"\n"];
            NSString *path = [outputDirectory stringByAppendingPathComponent:[image.lastPathComponent stringByAppendingPathExtension:@"txt"]];
            NSError *error = nil;
            if (![contents writeToFile:path atomically:YES encoding:NSUTF8StringEncoding error:&error]) {
                fprintf(stderr, "%s\n", error.localizedDescription.UTF8String);
                return 1;
            }
            fprintf(stderr, "%-20s %lu lines\n", image.lastPathComponent.UTF8String, (unsigned long)sorted.count);
        }
    }
    return 0;
}
