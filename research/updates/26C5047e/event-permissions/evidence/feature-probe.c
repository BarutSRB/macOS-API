#include <stdbool.h>
#include <stdio.h>
#include <dlfcn.h>
int main(void) {
    void *library = dlopen("/usr/lib/system/libsystem_featureflags.dylib", RTLD_NOW | RTLD_LOCAL);
    if (!library) { fprintf(stderr, "%s\n", dlerror()); return 1; }
    bool (*enabled)(const char *, const char *) = dlsym(library, "_os_feature_enabled_impl");
    if (!enabled) { fprintf(stderr, "%s\n", dlerror()); return 2; }
    const char *domains[] = {"TCC", "WindowServer", "WindowServer", "WindowServer"};
    const char *features[] = {"AX_PER_APP_PERMISSIONS", "PerTargetTCCSupport", "DirectTouchEventType", "BackCountry"};
    for (unsigned i = 0; i < sizeof(domains)/sizeof(domains[0]); ++i)
        printf("{\"domain\":\"%s\",\"feature\":\"%s\",\"enabled\":%s}\n", domains[i], features[i], enabled(domains[i],features[i]) ? "true" : "false");
    dlclose(library);
    return 0;
}
