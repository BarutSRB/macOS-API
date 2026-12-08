#include <dlfcn.h>
#include <stdio.h>

typedef int (*extract_fn)(const char *cache, const char *destination, void (^progress)(unsigned current, unsigned total));

int main(int argc, const char *argv[]) {
    if (argc != 4) {
        fprintf(stderr, "usage: %s <dsc_extractor.bundle> <dyld_shared_cache> <destination>\n", argv[0]);
        return 2;
    }
    void *bundle = dlopen(argv[1], RTLD_LAZY);
    if (!bundle) {
        fprintf(stderr, "%s\n", dlerror());
        return 1;
    }
    extract_fn extract = (extract_fn)dlsym(bundle, "dyld_shared_cache_extract_dylibs_progress");
    if (!extract) {
        fprintf(stderr, "%s\n", dlerror());
        return 1;
    }
    int result = extract(argv[2], argv[3], ^(unsigned current, unsigned total) {
        if (current % 500 == 0 || current == total) {
            fprintf(stderr, "extracted %u/%u\n", current, total);
        }
    });
    if (result != 0) {
        fprintf(stderr, "extraction failed: %d\n", result);
    }
    return result;
}
