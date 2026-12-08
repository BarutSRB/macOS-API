#import <Foundation/Foundation.h>
#include <dlfcn.h>
#include <stdint.h>
#include <unistd.h>

typedef struct { const void *metadata; uintptr_t state; } MetadataResponse;
typedef struct { void *object; void *value; } RuntimeBox;
typedef MetadataResponse __attribute__((swiftcall)) (*MetadataAccessor)(uintptr_t);
typedef RuntimeBox __attribute__((swiftcall)) (*AllocateBox)(const void *);
typedef void __attribute__((swiftcall)) (*IndirectGetter)(void * __attribute__((swift_indirect_result)));

int main(void) {
    @autoreleasepool {
        void *sky = dlopen("/System/Library/PrivateFrameworks/SkyLight.framework/SkyLight", RTLD_NOW);
        void *gestures = dlopen("/System/Library/PrivateFrameworks/Gestures.framework/Gestures", RTLD_NOW);
        void *swift = dlopen("/usr/lib/swift/libswiftCore.dylib", RTLD_NOW);
        if (!sky || !gestures || !swift) return 50;
        MetadataAccessor metadata = (MetadataAccessor)dlsym(gestures, "$s8Gestures12GestureTraitVMa");
        AllocateBox allocate = (AllocateBox)dlsym(swift, "swift_allocBox");
        void (*releaseBox)(void *) = dlsym(swift, "swift_release");
        IndirectGetter getter = (IndirectGetter)dlsym(sky, "$s8Gestures12GestureTraitV8SkyLightE20edgeSwipeSuppressionACvgZ");
        if (!metadata || !allocate || !releaseBox || !getter) return 51;
        const uintptr_t completeMetadataRequest = 0;
        MetadataResponse response = metadata(completeMetadataRequest);
        if (!response.metadata || response.state != 0) return 52;
        RuntimeBox box = allocate(response.metadata);
        if (!box.object || !box.value) return 53;
        getter(box.value);
        releaseBox(box.object);
        NSDictionary *result = @{@"operation":@"edge_swipe_trait_value", @"pid":@(getpid()),
                                 @"metadata_complete":@YES, @"constructed_and_destroyed":@YES,
                                 @"allocation_contract":@"Swift runtime allocBox chooses value size/alignment and release destroys initialized value",
                                 @"calling_contract":@"Swift indirect result, not a C pointer-returning getter",
                                 @"scope":@"trait value only; no recognizer registration, global gestures, input or window changes"};
        NSData *json = [NSJSONSerialization dataWithJSONObject:result options:0 error:NULL];
        fwrite(json.bytes, 1, json.length, stdout); fputc('\n', stdout);
    }
    return 0;
}
