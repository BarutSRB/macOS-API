#import <AppKit/AppKit.h>
#import <ApplicationServices/ApplicationServices.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/message.h>
#import <objc/runtime.h>
#include <dlfcn.h>
#include <unistd.h>

static void Emit(NSDictionary *value) {
    NSError *error = nil;
    NSData *data = [NSJSONSerialization dataWithJSONObject:value options:0 error:&error];
    if (!data) { fprintf(stderr, "%s\n", error.description.UTF8String); exit(10); }
    fwrite(data.bytes, 1, data.length, stdout);
    fputc('\n', stdout);
    fflush(stdout);
}

static NSArray *RectNumbers(CGRect r) {
    return @[@(r.origin.x), @(r.origin.y), @(r.size.width), @(r.size.height)];
}

static NSString *Encoding(id receiver, NSString *name) {
    Method method = class_getInstanceMethod([receiver class], NSSelectorFromString(name));
    return method ? @(method_getTypeEncoding(method)) : @"missing";
}

static BOOL Check(id receiver, NSString *name, NSString *expected) {
    return [Encoding(receiver, name) isEqual:expected];
}

static NSDictionary *ScreenRead(id screen, NSString *name, NSString *expected) {
    NSMutableDictionary *result = [@{@"selector":name, @"encoding":Encoding(screen, name), @"expected":expected} mutableCopy];
    if (Check(screen, name, expected)) {
        if ([expected hasPrefix:@"{CGRect="]) result[@"value"] = RectNumbers(((CGRect (*)(id, SEL))objc_msgSend)(screen, NSSelectorFromString(name)));
        else result[@"value"] = @(((BOOL (*)(id, SEL))objc_msgSend)(screen, NSSelectorFromString(name)));
    }
    return result;
}

static id ObjectGet(id layer, NSString *name) {
    if (!Check(layer, name, @"@16@0:8")) return @{@"encoding":Encoding(layer, name)};
    return ((id (*)(id, SEL))objc_msgSend)(layer, NSSelectorFromString(name)) ?: NSNull.null;
}

static NSDictionary *LayerProbe(void *quartz) {
    NSMutableDictionary *result = [NSMutableDictionary dictionary];
    for (NSString *className in @[@"CAGainMapLayer", @"CAGainMapExclusionLayer"]) {
        Class cls = NSClassFromString(className);
        if (!cls || ![cls isSubclassOfClass:CALayer.class]) { result[className] = @{@"available":@NO}; continue; }
        CALayer *layer = [cls layer];
        NSMutableDictionary *values = [@{@"available":@YES, @"scope":@"local model-layer properties only; no display-effect claim"} mutableCopy];
        NSMutableArray *booleans = [NSMutableArray array];
        for (NSArray *pair in @[@[@"pinned", @"setPinned:"], @[@"intersectsContents", @"setIntersectsContents:"],
                               @[@"maskableByExclusionLayers", @"setMaskableByExclusionLayers:"],
                               @[@"disableResolutionTransition", @"setDisableResolutionTransition:"]]) {
            NSString *getter = pair[0], *setter = pair[1];
            if (!Check(layer, getter, @"B16@0:8") || !Check(layer, setter, @"v20@0:8B16")) continue;
            BOOL before = ((BOOL (*)(id, SEL))objc_msgSend)(layer, NSSelectorFromString(getter));
            ((void (*)(id, SEL, BOOL))objc_msgSend)(layer, NSSelectorFromString(setter), !before);
            BOOL changed = ((BOOL (*)(id, SEL))objc_msgSend)(layer, NSSelectorFromString(getter));
            ((void (*)(id, SEL, BOOL))objc_msgSend)(layer, NSSelectorFromString(setter), before);
            BOOL restored = ((BOOL (*)(id, SEL))objc_msgSend)(layer, NSSelectorFromString(getter));
            [booleans addObject:@{@"property":getter, @"before":@(before), @"changed":@(changed), @"restored":@(restored)}];
        }
        values[@"booleans"] = booleans;
        if (Check(layer, @"resolutionTransitionStrength", @"f16@0:8") && Check(layer, @"setResolutionTransitionStrength:", @"v20@0:8f16")) {
            float before = ((float (*)(id, SEL))objc_msgSend)(layer, NSSelectorFromString(@"resolutionTransitionStrength"));
            float requested = before == 0 ? 0.5f : 0;
            ((void (*)(id, SEL, float))objc_msgSend)(layer, NSSelectorFromString(@"setResolutionTransitionStrength:"), requested);
            float changed = ((float (*)(id, SEL))objc_msgSend)(layer, NSSelectorFromString(@"resolutionTransitionStrength"));
            ((void (*)(id, SEL, float))objc_msgSend)(layer, NSSelectorFromString(@"setResolutionTransitionStrength:"), before);
            values[@"strength"] = @{@"before":@(before), @"requested":@(requested), @"changed":@(changed)};
        }
        if (Check(layer, @"bitmapSampleAlphaThreshold", @"d16@0:8") && Check(layer, @"setBitmapSampleAlphaThreshold:", @"v24@0:8d16")) {
            double before = ((double (*)(id, SEL))objc_msgSend)(layer, NSSelectorFromString(@"bitmapSampleAlphaThreshold"));
            double requested = before == 0 ? 0.5 : 0;
            ((void (*)(id, SEL, double))objc_msgSend)(layer, NSSelectorFromString(@"setBitmapSampleAlphaThreshold:"), requested);
            double changed = ((double (*)(id, SEL))objc_msgSend)(layer, NSSelectorFromString(@"bitmapSampleAlphaThreshold"));
            ((void (*)(id, SEL, double))objc_msgSend)(layer, NSSelectorFromString(@"setBitmapSampleAlphaThreshold:"), before);
            values[@"threshold"] = @{@"before":@(before), @"requested":@(requested), @"changed":@(changed)};
        }
        NSString *mode = [className isEqual:@"CAGainMapLayer"] ? @"renderMode" : @"exclusionMode";
        values[@"default_mode"] = ObjectGet(layer, mode);
        result[className] = values;
    }
    NSMutableDictionary *constants = [NSMutableDictionary dictionary];
    for (NSString *name in @[@"kCAGainMapLayerRenderModeNone", @"kCAGainMapLayerRenderModeGainFill", @"kCAGainMapLayerRenderModeGainBorderRenderFill"]) {
        const CFStringRef *slot = dlsym(quartz, name.UTF8String);
        constants[name] = slot && *slot ? (__bridge id)*slot : @"unavailable";
    }
    result[@"constants"] = constants;
    return result;
}

static NSDictionary *Entitlement(void) {
    void *security = dlopen("/System/Library/Frameworks/Security.framework/Security", RTLD_NOW);
    CFTypeRef (*create)(CFAllocatorRef) = dlsym(security, "SecTaskCreateFromSelf");
    CFTypeRef (*copy)(CFTypeRef, CFStringRef, CFErrorRef *) = dlsym(security, "SecTaskCopyValueForEntitlement");
    if (!create || !copy) return @{@"status":@"query_unavailable"};
    CFTypeRef task = create(NULL);
    if (!task) return @{@"status":@"task_creation_failed"};
    CFErrorRef error = NULL;
    CFTypeRef value = copy(task, CFSTR("com.apple.private.SkyLight.accessibility.ui"), &error);
    NSMutableDictionary *result = [@{@"value": value ? [(__bridge id)value description] : NSNull.null,
                                    @"error": error ? [(__bridge id)error description] : NSNull.null,
                                    @"status":value ? @"present" : error ? @"absent_or_query_failed" : @"absent"} mutableCopy];
    if (value && CFGetTypeID(value) == CFBooleanGetTypeID()) result[@"boolean"] = @((BOOL)CFBooleanGetValue(value));
    if (value) CFRelease(value);
    if (error) CFRelease(error);
    CFRelease(task);
    return result;
}

int main(void) {
    @autoreleasepool {
        @try {
            [NSApplication.sharedApplication setActivationPolicy:NSApplicationActivationPolicyAccessory];
            void *sky = dlopen("/System/Library/PrivateFrameworks/SkyLight.framework/SkyLight", RTLD_NOW);
            void *quartz = dlopen("/System/Library/Frameworks/QuartzCore.framework/QuartzCore", RTLD_NOW);
            if (!sky || !quartz) { Emit(@{@"error":@"framework_load_failed"}); return 11; }
            bool (*support)(CGDirectDisplayID) = dlsym(sky, "SLSDisplaySupportsNonCompositingGainMapMode");
            NSMutableDictionary *symbols = [NSMutableDictionary dictionary];
            for (NSString *name in @[@"SLSDisplaySupportsNonCompositingGainMapMode", @"SLSSetAccessibilityTouchEnabled",
                                     @"SLSTransactionSetWindowGainMapFullyOccludesContent", @"SLSTransactionSetWindowSupportsNonCompositingGainMapMode",
                                     @"$s8Gestures12GestureTraitV8SkyLightE20edgeSwipeSuppressionACvgZ"]) symbols[name] = @(dlsym(sky, name.UTF8String) != NULL);
            NSMutableArray *screens = [NSMutableArray array];
            for (NSScreen *screen in NSScreen.screens) {
                CGDirectDisplayID displayID = [screen.deviceDescription[@"NSScreenNumber"] unsignedIntValue];
                NSEdgeInsets safe = screen.safeAreaInsets;
                NSMutableDictionary *s = [@{@"display_id":@(displayID), @"name":screen.localizedName, @"frame":RectNumbers(screen.frame),
                                           @"visible_frame":RectNumbers(screen.visibleFrame), @"scale":@(screen.backingScaleFactor),
                                           @"safe_area":@[@(safe.top), @(safe.left), @(safe.bottom), @(safe.right)]} mutableCopy];
                if (support) s[@"new_gainmap_support"] = @(support(displayID));
                NSMutableArray *queries = [NSMutableArray array];
                for (NSString *selector in @[@"_centerHUDDefaultFrame", @"_centerHUDHardwareFrame", @"_centerHUDMinimalObstructionFrame"])
                    [queries addObject:ScreenRead(screen, selector, @"{CGRect={CGPoint=dd}{CGSize=dd}}16@0:8")];
                [queries addObject:ScreenRead(screen, @"_supportsNonCompositingGainMapMode", @"B16@0:8")];
                s[@"client_queries"] = queries;
                [screens addObject:s];
            }
            Emit(@{@"operation":@"read_only_pilot", @"pid":@(getpid()), @"symbols":symbols, @"screens":screens,
                   @"layers":LayerProbe(quartz), @"accessibility_ui_entitlement":Entitlement(),
                   @"ax_trusted":@(AXIsProcessTrusted()), @"screen_capture_preflight":@(CGPreflightScreenCaptureAccess()),
                   @"scope":@"current display queries and private local-layer properties; no window/input/session mutation"});
        } @catch (NSException *exception) {
            Emit(@{@"exception":exception.name, @"reason":exception.reason ?: @""});
            return 12;
        }
    }
    return 0;
}
