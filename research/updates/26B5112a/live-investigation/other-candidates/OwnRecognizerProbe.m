#import <AppKit/AppKit.h>
#import <objc/runtime.h>

int main(void) {
    @autoreleasepool {
        [[NSApplication sharedApplication] setActivationPolicy:NSApplicationActivationPolicyProhibited];
        NSView *view = [[NSView alloc] initWithFrame:NSMakeRect(0, 0, 100, 100)];
        NSMutableArray *results = [NSMutableArray array];
        for (NSString *name in @[@"NSDocumentDragButtonIconDragGestureRecognizer", @"NSDocumentDragButtonWindowMoveGestureRecognizer", @"_NSSplitViewDividerPanGestureRecognizer"]) {
            Class cls = NSClassFromString(name);
            NSMutableDictionary *record = [@{ @"class": name, @"class_available": @(cls != Nil), @"real_input_delivered": @NO } mutableCopy];
            BOOL isRecognizer = cls && [cls isSubclassOfClass:[NSGestureRecognizer class]];
            Method initializer = isRecognizer ? class_getInstanceMethod(cls, @selector(initWithTarget:action:)) : NULL;
            NSMethodSignature *signature = initializer ? [NSMethodSignature signatureWithObjCTypes:method_getTypeEncoding(initializer)] : nil;
            BOOL matches = signature && !strcmp(signature.methodReturnType, "@") && signature.numberOfArguments == 4 && !strcmp([signature getArgumentTypeAtIndex:2], "@") && !strcmp([signature getArgumentTypeAtIndex:3], ":");
            record[@"is_NSGestureRecognizer_subclass"] = @(isRecognizer);
            record[@"public_initializer_ABI_matches"] = @(matches);
            if (matches) {
                @try {
                    NSGestureRecognizer *recognizer = [[cls alloc] initWithTarget:nil action:NULL];
                    record[@"constructed"] = @(recognizer != nil);
                    record[@"initial_state"] = @(recognizer.state);
                    record[@"enabled"] = @(recognizer.enabled);
                    record[@"view_initially_nil"] = @(recognizer.view == nil);
                    [view addGestureRecognizer:recognizer];
                    record[@"attached_to_own_unwindowed_view"] = @(recognizer.view == view);
                    [view removeGestureRecognizer:recognizer];
                    record[@"detached"] = @(recognizer.view == nil);
                } @catch (NSException *exception) {
                    record[@"exception"] = @{ @"name": exception.name, @"reason": exception.reason ?: @"" };
                }
            }
            [results addObject:record];
        }
        NSDictionary *output = @{ @"scope": @"Own recognizers and unwindowed NSView only; no input events or drag sessions were generated", @"results": results };
        NSError *error = nil;
        NSData *data = [NSJSONSerialization dataWithJSONObject:output options:NSJSONWritingPrettyPrinted | NSJSONWritingSortedKeys error:&error];
        if (!data || error) return 1;
        fwrite(data.bytes, 1, data.length, stdout);
        fputc('\n', stdout);
        return 0;
    }
}
