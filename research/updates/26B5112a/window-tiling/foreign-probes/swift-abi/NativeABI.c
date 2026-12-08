#include <stdint.h>
typedef void * __attribute__((swiftcall)) (*SharedGetter)(void);
typedef void __attribute__((swiftcall)) (*RequestInitializer)(void * __attribute__((swift_indirect_result)), const void *, const void *);
typedef void __attribute__((swiftcall)) (*TileMethod)(const void *, void * __attribute__((swift_context)), void ** __attribute__((swift_error_result)));
void * __attribute__((swiftcall,noinline)) native_shared(void *fn) {
    return ((SharedGetter)fn)();
}
void __attribute__((swiftcall,noinline)) native_construct(void *fn, const void *target, const void *position, void *output) {
    ((RequestInitializer)fn)(output, target, position);
}
void __attribute__((swiftcall,noinline)) native_tile(const void *request, void *self, void *fn, void * __attribute__((swift_context)) unusedContext, void ** __attribute__((swift_error_result)) error) {
    ((TileMethod)fn)(request, self, error);
}
void __attribute__((swiftcall,noinline)) native_release(void *object, void *fn) {
    ((void (*)(void *))fn)(object);
}
