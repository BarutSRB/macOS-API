#import "ResizeSPI.h"
#import <objc/message.h>
#import <objc/runtime.h>
#include <unistd.h>

static NSMutableArray<NSWindow *> *windows;
static NSUInteger resizeEvents[3];
static NSUInteger sequence;

static NSRect baseline(NSUInteger index) {
    return NSMakeRect(100 + index * 370, 180 + index * 70, index == 2 ? 360 : 620 + index * 20, index == 2 ? 280 : 450 + index * 20);
}

static NSArray *rect(NSRect r) {
    return @[@(r.origin.x), @(r.origin.y), @(r.size.width), @(r.size.height)];
}

@interface ResizeView : NSView
@property NSUInteger drawCount;
@property NSRect lastDrawBounds;
@end
@implementation ResizeView
- (void)drawRect:(NSRect)dirtyRect {
    self.drawCount++;
    self.lastDrawBounds = self.bounds;
    [[NSColor colorWithCalibratedRed:0.18 green:0.24 blue:0.30 alpha:1] setFill];
    NSRectFill(dirtyRect);
    NSString *label = [NSString stringWithFormat:@"Disposable resize research\nNative content %.0f × %.0f", self.bounds.size.width, self.bounds.size.height];
    [label drawAtPoint:NSMakePoint(15, 20) withAttributes:@{NSForegroundColorAttributeName:NSColor.whiteColor}];
}
@end

static NSDictionary *state(NSString *operation, id extra) {
    NSMutableArray *values = [NSMutableArray array];
    for (NSUInteger i = 0; i < windows.count; i++) {
        NSWindow *window = windows[i];
        ResizeView *view = (ResizeView *)window.contentView;
        view.needsDisplay = YES;
        [view displayIfNeeded];
        SEL auxSelector = NSSelectorFromString(@"_aux");
        Method auxMethod = class_getInstanceMethod(NSWindow.class, auxSelector);
        id identifier = nil;
        if (auxMethod && strcmp(method_getTypeEncoding(auxMethod), "@16@0:8") == 0) {
            id aux = ((id (*)(id, SEL))objc_msgSend)(window, auxSelector);
            Ivar ivar = class_getInstanceVariable([aux class], "_wmWindow");
            if (ivar && ivar_getTypeEncoding(ivar)[0] == '@') {
                id model = object_getIvar(aux, ivar);
                SEL getter = NSSelectorFromString(@"windowIdentifier");
                Method method = class_getInstanceMethod([model class], getter);
                if (method && strcmp(method_getTypeEncoding(method), "@16@0:8") == 0) identifier = ((id (*)(id, SEL))objc_msgSend)(model, getter);
            }
        }
        [values addObject:@{@"index":@(i), @"wid":@(window.windowNumber), @"title":window.title,
                           @"class":NSStringFromClass(window.class), @"frame":rect(window.frame),
                           @"content_frame":rect(view.frame), @"content_bounds":rect(view.bounds),
                           @"last_draw_bounds":rect(view.lastDrawBounds), @"draw_count":@(view.drawCount),
                           @"resize_events":@(resizeEvents[i]),
                           @"identifier": [identifier isKindOfClass:NSString.class] ? identifier : NSNull.null,
                           @"identifier_class": identifier ? NSStringFromClass([identifier class]) : @"nil"}];
    }
    return @{@"operation":operation, @"pid":@(getpid()), @"cid":@(ResizeConnectionID()),
             @"sequence":@(++sequence), @"windows":values, @"extra":extra ?: NSNull.null};
}

static void command(NSDictionary *value) {
    NSString *op = value[@"op"];
    id extra = nil;
    if ([op isEqual:@"restore"]) {
        for (NSUInteger i = 0; i < windows.count; i++) {
            NSRect r = baseline(i);
            [windows[i] setFrame:NSMakeRect(r.origin.x, r.origin.y, r.size.width + 1, r.size.height + 1) display:YES];
            [windows[i] setFrame:r display:YES];
        }
    } else if ([op isEqual:@"native"]) {
        NSUInteger index = [value[@"index"] unsignedIntegerValue];
        if (index >= windows.count) exit(40);
        NSRect r = windows[index].frame;
        r.size = NSMakeSize([value[@"width"] doubleValue], [value[@"height"] doubleValue]);
        [windows[index] setFrame:r display:YES];
    } else if ([op isEqual:@"ownFill"]) {
        SEL selector = NSSelectorFromString(@"_zoomFill:");
        Method method = class_getInstanceMethod(NSWindow.class, selector);
        if (!method || strcmp(method_getTypeEncoding(method), "v24@0:8@16")) {
            extra = @{@"inconclusive":@"Own Fill method contract unavailable"};
        } else {
            ((void (*)(id, SEL, id))objc_msgSend)(windows[0], selector, nil);
        }
    } else if ([op isEqual:@"private"]) {
        NSArray *indices = value[@"indices"];
        NSMutableArray *ids = [NSMutableArray array];
        for (NSNumber *index in indices) {
            if (index.unsignedIntegerValue >= windows.count) exit(41);
            [ids addObject:@(windows[index.unsignedIntegerValue].windowNumber)];
        }
        extra = ApplyResizeSPI(value[@"operation"], ids, value[@"rectangles"]);
    } else if ([op isEqual:@"quit"]) {
        NSMutableDictionary *response = [state(op, nil) mutableCopy];
        response[@"request"] = value[@"request"];
        EmitResizeJSON(response);
        for (NSWindow *window in windows) [window orderOut:nil];
        [NSApp terminate:nil];
        return;
    } else if (![op isEqual:@"state"]) {
        exit(42);
    }
    NSMutableDictionary *response = [state(op, extra) mutableCopy];
    response[@"request"] = value[@"request"];
    EmitResizeJSON(response);
}

int main(void) {
    @autoreleasepool {
        setbuf(stdout, NULL);
        NSApplication *app = NSApplication.sharedApplication;
        [app setActivationPolicy:NSApplicationActivationPolicyRegular];
        windows = [NSMutableArray array];
        for (NSUInteger i = 0; i < 3; i++) {
            NSWindow *window = [[NSWindow alloc] initWithContentRect:NSMakeRect(100, 200, 600, 400)
                styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable | NSWindowStyleMaskResizable backing:NSBackingStoreBuffered defer:NO];
            window.releasedWhenClosed = NO;
            window.animationBehavior = NSWindowAnimationBehaviorNone;
            window.title = [NSString stringWithFormat:@"Disposable resize fixture %lu", (unsigned long)i];
            window.contentView = [[ResizeView alloc] initWithFrame:NSMakeRect(0, 0, 600, 400)];
            window.contentMinSize = NSMakeSize(120, 100);
            window.contentMaxSize = NSMakeSize(1400, 1100);
            [windows addObject:window];
            [[NSNotificationCenter defaultCenter] addObserverForName:NSWindowDidResizeNotification object:window queue:nil
                usingBlock:^(NSNotification *notification) {
                    (void)notification;
                    resizeEvents[i]++;
                    EmitResizeJSON(@{@"event":@"did_resize", @"pid":@(getpid()), @"index":@(i), @"frame":rect(window.frame)});
                }];
            [window setFrame:baseline(i) display:YES];
            [window orderFront:nil];
        }
        [app finishLaunching];
        EmitResizeJSON(state(@"ready", nil));
        [NSThread detachNewThreadWithBlock:^{
            char *line = NULL;
            size_t capacity = 0;
            while (getline(&line, &capacity, stdin) != -1) {
                @autoreleasepool {
                    NSDictionary *value = [NSJSONSerialization JSONObjectWithData:[NSData dataWithBytes:line length:strlen(line)] options:0 error:NULL];
                    if (![value isKindOfClass:NSDictionary.class]) exit(43);
                    dispatch_sync(dispatch_get_main_queue(), ^{ command(value); });
                }
            }
            free(line);
            dispatch_async(dispatch_get_main_queue(), ^{ for (NSWindow *window in windows) [window orderOut:nil]; [NSApp terminate:nil]; });
        }];
        [app run];
    }
    return 0;
}
