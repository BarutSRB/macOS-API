#import <AppKit/AppKit.h>
#import <ApplicationServices/ApplicationServices.h>
#import <objc/message.h>
#import <objc/runtime.h>
#include <unistd.h>
#include <mach/mach_time.h>

static BOOL enforceMinimum;
static NSSize acceptedMinimum;
static NSWindow *probeWindow;
static NSUInteger resizeNotifications;
static NSUInteger updateSequence;
static uint64_t ticks(void) { return mach_continuous_time(); }
static double milliseconds(uint64_t start) {
    mach_timebase_info_data_t t;
    mach_timebase_info(&t);
    return (double)(ticks() - start) * t.numer / t.denom / 1000000.0;
}
static NSArray *sizeArray(NSSize s) { return @[@(s.width), @(s.height)]; }
static NSArray *rectArray(NSRect r) { return @[@(r.origin.x), @(r.origin.y), @(r.size.width), @(r.size.height)]; }
static void emit(NSDictionary *d) {
    NSData *data = [NSJSONSerialization dataWithJSONObject:d options:0 error:nil];
    fwrite(data.bytes, 1, data.length, stdout);
    fputc('\n', stdout);
    fflush(stdout);
}

static NSDictionary *tilingMetadata(void) {
    SEL auxSelector = NSSelectorFromString(@"_aux");
    Method auxMethod = class_getInstanceMethod(probeWindow.class,auxSelector);
    if (!auxMethod || strcmp(method_getTypeEncoding(auxMethod),"@16@0:8")!=0) return @{@"error":@"unavailable auxiliary getter"};
    id aux = ((id(*)(id,SEL))objc_msgSend)(probeWindow,auxSelector);
    Ivar ivar = class_getInstanceVariable([aux class],"_wmWindow");
    if (!ivar || ivar_getTypeEncoding(ivar)[0]!='@') return @{@"error":@"unavailable own model field"};
    id model = object_getIvar(aux,ivar);
    if (!model) return @{@"model_present":@NO};
    SEL getter = NSSelectorFromString(@"windowConstraints");
    Method method = class_getInstanceMethod([model class],getter);
    if (!method || strcmp(method_getTypeEncoding(method),"@16@0:8")!=0) return @{@"error":@"unavailable model constraints getter"};
    id constraints = ((id(*)(id,SEL))objc_msgSend)(model,getter);
    if (!constraints) return @{@"model_present":@YES,@"constraints_present":@NO};
    NSMutableDictionary *d = [@{@"model_present":@YES,@"constraints_present":@YES} mutableCopy];
    for (NSString *key in @[@"minSize",@"maxSize",@"preferredSize"]) {
        SEL s = NSSelectorFromString(key);
        Method m = class_getInstanceMethod([constraints class],s);
        if (m && strcmp(method_getTypeEncoding(m),"{CGSize=dd}16@0:8")==0) d[key] = sizeArray(((NSSize(*)(id,SEL))objc_msgSend)(constraints,s));
    }
    return d;
}

@interface ProbeView : NSView
@property(nonatomic) NSUInteger drawCount;
@property(nonatomic) NSRect lastDrawBounds;
@end
@implementation ProbeView
- (void)drawRect:(NSRect)dirtyRect {
    self.drawCount++;
    self.lastDrawBounds = self.bounds;
    [[NSColor colorWithCalibratedRed:0.13 green:0.18 blue:0.24 alpha:1] setFill];
    NSRectFill(dirtyRect);
    NSString *text = [NSString stringWithFormat:@"Disposable macOS API research window\nNative content: %.0f × %.0f\nDraw: %lu", self.bounds.size.width, self.bounds.size.height, (unsigned long)self.drawCount];
    [text drawAtPoint:NSMakePoint(20, 30) withAttributes:@{NSForegroundColorAttributeName:NSColor.whiteColor, NSFontAttributeName:[NSFont systemFontOfSize:16]}];
}
@end

@interface ProbeWindow : NSWindow
@end
@implementation ProbeWindow
- (void)setFrame:(NSRect)r display:(BOOL)display {
    if (enforceMinimum) {
        r.size.width = MAX(r.size.width, acceptedMinimum.width);
        r.size.height = MAX(r.size.height, acceptedMinimum.height);
    }
    [super setFrame:r display:display];
}
@end

static NSDictionary *state(NSString *operation, NSDictionary *extra) {
    ProbeView *view = (ProbeView *)probeWindow.contentView;
    [view setNeedsDisplay:YES];
    [view displayIfNeeded];
    SEL identifierSelector = NSSelectorFromString(@"_persistentIdentifierForWindowManagement");
    Method identifierMethod = class_getInstanceMethod(probeWindow.class,identifierSelector);
    id identifier = identifierMethod && strcmp(method_getTypeEncoding(identifierMethod),"@16@0:8")==0 ? ((id(*)(id,SEL))objc_msgSend)(probeWindow,identifierSelector) : nil;
    NSMutableDictionary *d = [@{@"operation":operation, @"pid":@(getpid()), @"window_class":NSStringFromClass(probeWindow.class), @"window_id":@(probeWindow.windowNumber), @"persistent_identifier":identifier ? [identifier description] : (id)NSNull.null, @"sequence":@(++updateSequence), @"frame":rectArray(probeWindow.frame), @"content":rectArray(view.frame), @"min_frame":sizeArray(probeWindow.minSize), @"min_content":sizeArray(probeWindow.contentMinSize), @"max_frame":sizeArray(probeWindow.maxSize), @"max_content":sizeArray(probeWindow.contentMaxSize), @"custom_enforcement":@(enforceMinimum), @"draw_count":@(view.drawCount), @"last_draw_bounds":rectArray(view.lastDrawBounds), @"resize_notifications":@(resizeNotifications)} mutableCopy];
    [d addEntriesFromDictionary:extra ?: @{}];
    return d;
}

static void command(NSDictionary *c) {
    NSString *op = c[@"op"];
    if ([op isEqual:@"quit"]) {
        [probeWindow orderOut:nil];
        emit(state(op, nil));
        [NSApp terminate:nil];
        return;
    }
    if ([op isEqual:@"configure"]) {
        enforceMinimum = NO;
        probeWindow.minSize = NSMakeSize(0, 0);
        probeWindow.maxSize = NSMakeSize(10000, 10000);
        probeWindow.contentMinSize = NSMakeSize(0, 0);
        probeWindow.contentMaxSize = NSMakeSize(10000, 10000);
        NSRect r = probeWindow.frame;
        r.size = NSMakeSize(800, 600);
        [probeWindow setFrame:r display:YES];
        probeWindow.contentMinSize = NSMakeSize(600, 400);
        probeWindow.contentMaxSize = NSMakeSize(1000, 800);
        acceptedMinimum = [probeWindow frameRectForContentRect:NSMakeRect(0,0,600,400)].size;
        enforceMinimum = [c[@"enforce"] boolValue];
        emit(state(op, nil));
        return;
    }
    if ([op isEqual:@"tilingLimits"]) {
        SEL s = NSSelectorFromString(@"_setTileMinSize:tileMaxSize:tilePreferredSize:");
        Method m = class_getInstanceMethod(probeWindow.class,s);
        if (!m || strcmp(method_getTypeEncoding(m),"v64@0:8{CGSize=dd}16{CGSize=dd}32{CGSize=dd}48")!=0) {
            emit(state(op,@{@"error":@"unavailable tiling publisher"}));
            return;
        }
        NSDictionary *before = tilingMetadata();
        ((void(*)(id,SEL,NSSize,NSSize,NSSize))objc_msgSend)(probeWindow,s,NSMakeSize(100,100),NSMakeSize(200,200),NSMakeSize(150,150));
        emit(state(op,@{@"tiling_before":before,@"tiling_after":tilingMetadata(),@"full_screen":@((probeWindow.styleMask & NSWindowStyleMaskFullScreen)!=0)}));
        return;
    }
    if ([op isEqual:@"tilingState"]) {
        emit(state(op,@{@"tiling":tilingMetadata(),@"full_screen":@((probeWindow.styleMask & NSWindowStyleMaskFullScreen)!=0)}));
        return;
    }
    if ([op isEqual:@"setFrame"] || [op isEqual:@"setContentSize"] || [op isEqual:@"anchorFrame"]) {
        NSSize s = NSMakeSize([c[@"width"] doubleValue], [c[@"height"] doubleValue]);
        uint64_t started = ticks();
        if ([op isEqual:@"setContentSize"]) [probeWindow setContentSize:s];
        else {
            if ([op isEqual:@"anchorFrame"]) {
                SEL selector = NSSelectorFromString(@"_setResizeAnchorContentView:");
                if ([probeWindow respondsToSelector:selector]) ((void(*)(id,SEL,id))objc_msgSend)(probeWindow,selector,[c[@"enabled"] boolValue] ? probeWindow.contentView : nil);
            }
            NSRect r = probeWindow.frame;
            r.size = s;
            [probeWindow setFrame:r display:YES];
        }
        double elapsed = milliseconds(started);
        emit(state(op, @{@"requested":sizeArray(s), @"setter_ms":@(elapsed)}));
        return;
    }
    if ([op isEqual:@"selfAXSize"]) {
        NSSize requested = NSMakeSize([c[@"width"] doubleValue], [c[@"height"] doubleValue]);
        uint64_t started = ticks();
        SEL selector = NSSelectorFromString(@"accessibilitySetSizeAttribute:");
        Method method = class_getInstanceMethod(probeWindow.class, selector);
        if (!method || method_getNumberOfArguments(method) != 3) {
            emit(state(op, @{@"error":@"missing accessibility size setter"}));
            return;
        }
        ((void(*)(id,SEL,id))objc_msgSend)(probeWindow,selector,[NSValue valueWithSize:requested]);
        emit(state(op, @{@"requested":sizeArray(requested), @"setter_ms":@(milliseconds(started))}));
        return;
    }
    emit(state(op ?: @"state", nil));
}

int main(int argc, const char **argv) {
    @autoreleasepool {
        setbuf(stdout, NULL);
        NSApplication *app = [NSApplication sharedApplication];
        [app setActivationPolicy:NSApplicationActivationPolicyAccessory];
        Class windowClass = argc > 1 && strcmp(argv[1],"--native")==0 ? NSWindow.class : ProbeWindow.class;
        probeWindow = [[windowClass alloc] initWithContentRect:NSMakeRect(30,30,800,600) styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable | NSWindowStyleMaskResizable backing:NSBackingStoreBuffered defer:NO];
        probeWindow.title = @"macOS API disposable resize fixture";
        probeWindow.releasedWhenClosed = NO;
        probeWindow.contentView = [[ProbeView alloc] initWithFrame:NSMakeRect(0,0,800,600)];
        [[NSNotificationCenter defaultCenter] addObserverForName:NSWindowDidResizeNotification object:probeWindow queue:nil usingBlock:^(NSNotification *n) { (void)n; resizeNotifications++; }];
        [probeWindow orderFront:nil];
        [app finishLaunching];
        command(@{@"op":@"configure", @"enforce":@NO});
        [NSThread detachNewThreadWithBlock:^{
            char *line = NULL;
            size_t capacity = 0;
            while (getline(&line, &capacity, stdin) != -1) {
                @autoreleasepool {
                    NSData *data = [NSData dataWithBytes:line length:strlen(line)];
                    NSDictionary *c = [NSJSONSerialization JSONObjectWithData:data options:0 error:nil];
                    if (![c isKindOfClass:NSDictionary.class]) continue;
                    dispatch_sync(dispatch_get_main_queue(), ^{ command(c); });
                }
            }
            free(line);
            dispatch_async(dispatch_get_main_queue(), ^{ [NSApp terminate:nil]; });
        }];
        [app run];
    }
    return 0;
}
