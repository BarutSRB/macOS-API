#import "BenchCommon.h"
#import <dlfcn.h>
#include <errno.h>
#include <limits.h>
#include <math.h>

static pid_t targetPID;
static CGWindowID targetWindow;
static CGWindowID sentinelWindow;
static AXUIElementRef cachedWindow;

static unsigned long ParsePositive(const char *value, unsigned long maximum) {
    if (!value || !*value || *value == '-') exit(72);
    char *end = NULL;
    errno = 0;
    unsigned long result = strtoul(value, &end, 10);
    if (errno || !end || *end || !result || result > maximum) exit(73);
    return result;
}

static NSArray *ServerState(void) {
    NSMutableArray *result = [NSMutableArray arrayWithCapacity:2];
    for (NSNumber *identifier in @[@(targetWindow), @(sentinelWindow)]) {
        NSArray *rows = CFBridgingRelease(CGWindowListCopyWindowInfo(kCGWindowListOptionIncludingWindow, identifier.unsignedIntValue));
        if (!rows) exit(74);
        if (!rows.count) {
            [result addObject:@{@"wid":identifier, @"unpublished":@YES}];
            continue;
        }
        if (rows.count != 1 || ![rows[0] isKindOfClass:NSDictionary.class]) exit(75);
        NSDictionary *row = rows[0];
        NSNumber *owner = row[(id)kCGWindowOwnerPID];
        NSDictionary *bounds = row[(id)kCGWindowBounds];
        if (![owner isKindOfClass:NSNumber.class] || owner.intValue != targetPID || ![bounds isKindOfClass:NSDictionary.class]) exit(76);
        CGRect rectangle;
        if (!CGRectMakeWithDictionaryRepresentation((__bridge CFDictionaryRef)bounds, &rectangle)) exit(77);
        if (!isfinite(rectangle.origin.x) || !isfinite(rectangle.origin.y) || !isfinite(rectangle.size.width) || !isfinite(rectangle.size.height) || rectangle.size.width <= 0 || rectangle.size.height <= 0) exit(78);
        [result addObject:@{@"wid":identifier, @"owner_pid":owner, @"bounds":bounds}];
    }
    return result;
}

static NSDictionary *OwnershipState(void) {
    return @{@"foreign_local_window_found":@([NSApp windowWithWindowNumber:(NSInteger)targetWindow] != nil),
             @"sentinel_local_window_found":@([NSApp windowWithWindowNumber:(NSInteger)sentinelWindow] != nil),
             @"local_window_count":@(NSApp.windows.count)};
}

static void CacheAXWindow(void) {
    void *handle = dlopen("/System/Library/Frameworks/ApplicationServices.framework/ApplicationServices", RTLD_NOW | RTLD_LOCAL);
    AXError (*getWindow)(AXUIElementRef, CGWindowID *) = handle ? dlsym(handle, "_AXUIElementGetWindow") : NULL;
    if (!getWindow) exit(79);
    AXUIElementRef application = AXUIElementCreateApplication(targetPID);
    if (!application) exit(80);
    CFTypeRef raw = NULL;
    AXError error = AXUIElementCopyAttributeValue(application, kAXWindowsAttribute, &raw);
    if (error != kAXErrorSuccess || !raw || CFGetTypeID(raw) != CFArrayGetTypeID()) exit(81);
    CFArrayRef elements = (CFArrayRef)raw;
    for (CFIndex index = 0; index < CFArrayGetCount(elements); index++) {
        AXUIElementRef element = (AXUIElementRef)CFArrayGetValueAtIndex(elements, index);
        if (CFGetTypeID(element) != AXUIElementGetTypeID()) exit(82);
        CGWindowID identifier = 0;
        if (getWindow(element, &identifier) == kAXErrorSuccess && identifier == targetWindow) {
            if (cachedWindow) exit(83);
            cachedWindow = (AXUIElementRef)CFRetain(element);
        }
    }
    CFRelease(raw);
    CFRelease(application);
    if (!cachedWindow) exit(84);
    Boolean settable = false;
    if (AXUIElementIsAttributeSettable(cachedWindow, kAXSizeAttribute, &settable) != kAXErrorSuccess || !settable) exit(85);
}

static void Command(NSDictionary *value) {
    NSString *operation = value[@"op"];
    NSMutableDictionary *response = [@{@"operation":operation ?: @"invalid", @"request":value[@"request"] ?: NSNull.null, @"pid":@(getpid())} mutableCopy];
    if ([operation isEqualToString:@"ax"]) {
        double width = [value[@"width"] doubleValue];
        double height = [value[@"height"] doubleValue];
        if (!isfinite(width) || !isfinite(height) || width < 120 || width > 1400 || height < 100 || height > 1100 || !cachedWindow) exit(86);
        CGSize size = CGSizeMake(width, height);
        AXValueRef encoded = AXValueCreate(kAXValueCGSizeType, &size);
        if (!encoded) exit(87);
        uint64_t begin = BenchNow();
        AXError error = AXUIElementSetAttributeValue(cachedWindow, kAXSizeAttribute, encoded);
        uint64_t end = BenchNow();
        CFRelease(encoded);
        response[@"invoke_ns"] = @(BenchNS(end - begin));
        response[@"error"] = @(error);
    } else if ([operation isEqualToString:@"server"]) {
        response[@"windows"] = ServerState();
    } else if ([operation isEqualToString:@"foreign_lookup"]) {
        [response addEntriesFromDictionary:OwnershipState()];
    } else if ([operation isEqualToString:@"quit"]) {
        BenchEmit(response);
        if (cachedWindow) { CFRelease(cachedWindow); cachedWindow = NULL; }
        [NSApp terminate:nil];
        return;
    } else {
        exit(88);
    }
    BenchEmit(response);
}

int main(int argc, const char **argv) {
    @autoreleasepool {
        if (argc != 4) return 89;
        targetPID = (pid_t)ParsePositive(argv[1], INT_MAX);
        targetWindow = (CGWindowID)ParsePositive(argv[2], UINT32_MAX);
        sentinelWindow = (CGWindowID)ParsePositive(argv[3], UINT32_MAX);
        if (targetPID == getpid() || targetWindow == sentinelWindow) return 90;
        setbuf(stdout, NULL);
        NSApplication *application = NSApplication.sharedApplication;
        [application setActivationPolicy:NSApplicationActivationPolicyProhibited];
        [application finishLaunching];
        BOOL trusted = AXIsProcessTrusted();
        NSMutableDictionary *ready = [@{@"operation":@"ready", @"pid":@(getpid()), @"target_pid":@(targetPID), @"ax_trusted":@(trusted)} mutableCopy];
        [ready addEntriesFromDictionary:OwnershipState()];
        if (!trusted) { BenchEmit(ready); return 91; }
        ready[@"windows"] = ServerState();
        CacheAXWindow();
        BenchEmit(ready);
        BenchRead(^(NSDictionary *value) { Command(value); });
        [application run];
        if (cachedWindow) { CFRelease(cachedWindow); cachedWindow = NULL; }
    }
    return 0;
}
