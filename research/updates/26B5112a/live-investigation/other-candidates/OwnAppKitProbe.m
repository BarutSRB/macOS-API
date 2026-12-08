#import <AppKit/AppKit.h>
#import <objc/runtime.h>
#import <dlfcn.h>

@interface NSWindow (OwnAppKitProbe)
- (NSView *)_resizeAnchorContentView;
- (void)_setResizeAnchorContentView:(NSView *)view;
- (uint32_t)_resizeAnchorContentLayerContextID;
- (uint64_t)_resizeAnchorContentLayerRenderID;
@end

@interface NSObject (OwnAppKitProbe)
- (BOOL)windowManagerResizeAnimationIsSizeOnly;
- (void)setWindowManagerResizeAnimationIsSizeOnly:(BOOL)value;
@end

static BOOL methodCheck(Class cls, NSString *name, const char *resultType, NSArray<NSString *> *argumentTypes, NSMutableArray *checks) {
    Method method = class_getInstanceMethod(cls, NSSelectorFromString(name));
    NSMutableDictionary *record = [@{ @"class": NSStringFromClass(cls) ?: @"nil", @"selector": name, @"available": @(method != NULL) } mutableCopy];
    BOOL matches = NO;
    if (method) {
        const char *encoding = method_getTypeEncoding(method);
        NSMethodSignature *signature = [NSMethodSignature signatureWithObjCTypes:encoding];
        record[@"encoding"] = @(encoding);
        matches = !strcmp(signature.methodReturnType, resultType) && signature.numberOfArguments == argumentTypes.count + 2;
        for (NSUInteger index = 0; matches && index < argumentTypes.count; index++) {
            matches = !strcmp([signature getArgumentTypeAtIndex:index + 2], argumentTypes[index].UTF8String);
        }
    }
    record[@"matches_expected_ABI"] = @(matches);
    [checks addObject:record];
    return matches;
}

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        if (argc != 2) return 2;
        NSError *error = nil;
        NSData *manifestData = [NSData dataWithContentsOfFile:@(argv[1])];
        NSDictionary *manifest = [NSJSONSerialization JSONObjectWithData:manifestData options:0 error:&error];
        if (!manifest || error) return 3;
        NSMutableDictionary *result = [NSMutableDictionary dictionary];
        result[@"scope"] = @"Own hidden NSWindow/NSView only; no ordering, global gesture activation or foreign windows. Private Swift exports are looked up but not called.";
        NSMutableArray *checks = [NSMutableArray array];
        NSApplication *application = [NSApplication sharedApplication];
        [application setActivationPolicy:NSApplicationActivationPolicyProhibited];
        NSWindow *window = [[NSWindow alloc] initWithContentRect:NSMakeRect(0, 0, 240, 160) styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskResizable backing:NSBackingStoreBuffered defer:YES];
        window.releasedWhenClosed = NO;
        NSView *content = [[NSView alloc] initWithFrame:NSMakeRect(0, 0, 240, 160)];
        window.contentView = content;
        NSView *anchor = [[NSView alloc] initWithFrame:NSMakeRect(20, 20, 40, 40)];
        [content addSubview:anchor];
        BOOL anchorGetter = methodCheck(window.class, @"_resizeAnchorContentView", "@", @[], checks);
        BOOL anchorSetter = methodCheck(window.class, @"_setResizeAnchorContentView:", "v", @[@"@"], checks);
        if (anchorGetter && anchorSetter) {
            NSView *previous = [window _resizeAnchorContentView];
            [window _setResizeAnchorContentView:anchor];
            BOOL afterMatches = [window _resizeAnchorContentView] == anchor;
            [window _setResizeAnchorContentView:previous];
            result[@"anchor_round_trip"] = @{ @"tested": @YES, @"stored_supplied_view": @(afterMatches), @"restored_original": @([window _resizeAnchorContentView] == previous), @"visible": @(window.visible), @"window_number": @(window.windowNumber) };
        } else {
            result[@"anchor_round_trip"] = @{ @"tested": @NO, @"reason": @"Missing selector or ABI mismatch" };
        }
        BOOL contextGetter = methodCheck(window.class, @"_resizeAnchorContentLayerContextID", "I", @[], checks);
        BOOL renderGetter = methodCheck(window.class, @"_resizeAnchorContentLayerRenderID", "Q", @[], checks);
        if (contextGetter && renderGetter) result[@"hidden_window_anchor_identifiers"] = @{ @"context": @([window _resizeAnchorContentLayerContextID]), @"render": @([window _resizeAnchorContentLayerRenderID]) };
        Ivar auxiliaryIvar = class_getInstanceVariable(window.class, "_auxiliaryStorage");
        const char *auxiliaryType = auxiliaryIvar ? ivar_getTypeEncoding(auxiliaryIvar) : NULL;
        id auxiliary = auxiliaryType && auxiliaryType[0] == '@' ? object_getIvar(window, auxiliaryIvar) : nil;
        if (auxiliary) {
            BOOL flagGetter = methodCheck([auxiliary class], @"windowManagerResizeAnimationIsSizeOnly", "B", @[], checks);
            BOOL flagSetter = methodCheck([auxiliary class], @"setWindowManagerResizeAnimationIsSizeOnly:", "v", @[@"B"], checks);
            if (flagGetter && flagSetter) {
                BOOL previous = [auxiliary windowManagerResizeAnimationIsSizeOnly];
                [auxiliary setWindowManagerResizeAnimationIsSizeOnly:!previous];
                BOOL afterMatches = [auxiliary windowManagerResizeAnimationIsSizeOnly] == !previous;
                [auxiliary setWindowManagerResizeAnimationIsSizeOnly:previous];
                result[@"size_only_flag_round_trip"] = @{ @"tested": @YES, @"before": @(previous), @"stored_supplied_value": @(afterMatches), @"restored_original": @([auxiliary windowManagerResizeAnimationIsSizeOnly] == previous) };
            }
        }
        if (!result[@"size_only_flag_round_trip"]) result[@"size_only_flag_round_trip"] = @{ @"tested": @NO, @"reason": @"Auxiliary object unavailable or ABI mismatch" };
        methodCheck([NSView class], @"beginTouchDraggingSessionWithItems:source:locationInView:modifierFlags:", "@", @[@"@", @"@", @"{CGPoint=dd}", @"Q"], checks);
        Class dragManager = NSClassFromString(@"NSCoreDragManager");
        if (dragManager) methodCheck(dragManager, @"beginTouchDraggingSessionWithItems:fromWindow:windowLocation:clipRect:source:modifierFlags:", "@", @[@"@", @"@", @"{CGPoint=dd}", @"{CGRect={CGPoint=dd}{CGSize=dd}}", @"@", @"Q"], checks);
        result[@"method_checks"] = checks;
        NSMutableArray *classes = [NSMutableArray array];
        for (NSString *name in @[@"NSDocumentDragButtonIconDragGestureRecognizer", @"NSDocumentDragButtonWindowMoveGestureRecognizer", @"_NSSplitViewDividerPanGestureRecognizer"]) [classes addObject:@{ @"name": name, @"available": @(NSClassFromString(name) != Nil) }];
        result[@"new_class_availability"] = classes;
        NSMutableArray *lookups = [NSMutableArray array];
        NSMutableDictionary *handles = [NSMutableDictionary dictionary];
        for (NSDictionary *entry in manifest[@"lookups"]) {
            NSString *library = entry[@"library"];
            NSValue *stored = handles[library];
            void *handle = stored ? stored.pointerValue : dlopen(library.UTF8String, RTLD_LAZY | RTLD_LOCAL);
            if (!stored && handle) handles[library] = [NSValue valueWithPointer:handle];
            const char *loadError = handle ? NULL : dlerror();
            NSString *name = entry[@"symbol"];
            NSString *runtimeName = [name hasPrefix:@"_"] ? [name substringFromIndex:1] : name;
            void *address = handle ? dlsym(handle, runtimeName.UTF8String) : NULL;
            NSMutableDictionary *record = [entry mutableCopy];
            record[@"library_loaded"] = @(handle != NULL);
            record[@"symbol_available"] = @(address != NULL);
            record[@"invoked"] = @NO;
            if (address) record[@"runtime_address"] = [NSString stringWithFormat:@"%p", address];
            if (loadError) record[@"load_error"] = @(loadError);
            [lookups addObject:record];
        }
        result[@"Swift_symbol_lookups"] = lookups;
        NSData *output = [NSJSONSerialization dataWithJSONObject:result options:NSJSONWritingPrettyPrinted | NSJSONWritingSortedKeys error:&error];
        if (!output || error) return 4;
        fwrite(output.bytes, 1, output.length, stdout);
        fputc('\n', stdout);
        return 0;
    }
}
