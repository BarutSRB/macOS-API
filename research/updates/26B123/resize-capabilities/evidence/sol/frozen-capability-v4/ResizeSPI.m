#import "ResizeSPI.h"
#include <dlfcn.h>
#include <stdlib.h>

static void *library;
static CFTypeRef retainedObjects[64];
static unsigned retainedCount;

void EmitResizeJSON(NSDictionary *value) {
    NSData *data = [NSJSONSerialization dataWithJSONObject:value options:NSJSONWritingSortedKeys error:NULL];
    if (!data) exit(30);
    fwrite(data.bytes, 1, data.length, stdout);
    fputc('\n', stdout);
    fflush(stdout);
}

static void *symbol(const char *name) {
    if (!library) library = dlopen("/System/Library/PrivateFrameworks/SkyLight.framework/SkyLight", RTLD_NOW | RTLD_LOCAL);
    void *result = library ? dlsym(library, name) : NULL;
    if (!result) {
        EmitResizeJSON(@{@"fatal":@"missing symbol", @"symbol":@(name)});
        exit(31);
    }
    return result;
}

static void keepUntilProcessExit(CFTypeRef object) {
    if (!object || retainedCount == 64) exit(32);
    retainedObjects[retainedCount++] = object;
}

int ResizeConnectionID(void) {
    return ((int (*)(void))symbol("SLSMainConnectionID"))();
}

NSDictionary *ReadResizeBounds(uint32_t windowID) {
    CGRect bounds = CGRectZero;
    CGError error = ((CGError (*)(int, uint32_t, CGRect *))symbol("SLSGetWindowBounds"))(ResizeConnectionID(), windowID, &bounds);
    CGRect onscreen = CGRectZero;
    CGError onscreenError = ((CGError (*)(int, uint32_t, CGRect *))symbol("SLSGetOnscreenWindowBounds"))(ResizeConnectionID(), windowID, &onscreen);
    return @{@"error":@(error), @"X":@(bounds.origin.x), @"Y":@(bounds.origin.y),
             @"Width":@(bounds.size.width), @"Height":@(bounds.size.height),
             @"onscreen":@{@"error":@(onscreenError), @"X":@(onscreen.origin.x), @"Y":@(onscreen.origin.y),
                           @"Width":@(onscreen.size.width), @"Height":@(onscreen.size.height)}};
}

static CGRect rectangle(NSArray<NSNumber *> *a) {
    return CGRectMake(a[0].doubleValue, a[1].doubleValue, a[2].doubleValue, a[3].doubleValue);
}

NSDictionary *ApplyResizeSPI(NSString *operation, NSArray<NSNumber *> *windowIDs, NSArray<NSArray<NSNumber *> *> *rectangles) {
    if (!windowIDs.count || windowIDs.count > 2 || windowIDs.count != rectangles.count) exit(33);
    int cid = ResizeConnectionID();
    NSMutableArray *returns = [NSMutableArray array];
    uint32_t ids[2];
    CGRect bounds[2];
    for (NSUInteger i = 0; i < windowIDs.count; i++) {
        ids[i] = windowIDs[i].unsignedIntValue;
        bounds[i] = rectangle(rectangles[i]);
    }
    if ([operation isEqual:@"list-locked"]) {
        ((void (*)(int, const uint32_t *, const CGRect *, int))symbol("SLSWindowListSetLockedBounds"))(cid, ids, bounds, (int)windowIDs.count);
        return @{@"operation":operation, @"cid":@(cid), @"submitted":@YES, @"return_contract":@"void; no error code read"};
    }
    CFTypeRef transaction = NULL;
    if ([operation hasPrefix:@"transaction-"]) {
        transaction = ((CFTypeRef (*)(int))symbol("SLSTransactionCreate"))(cid);
        keepUntilProcessExit(transaction);
    }
    for (NSUInteger i = 0; i < windowIDs.count; i++) {
        if ([operation isEqual:@"transaction-locked"]) {
            ((void (*)(CFTypeRef, uint32_t, CGRect))symbol("SLSTransactionSetWindowLockedBounds"))(transaction, ids[i], bounds[i]);
            continue;
        }
        CGRect regionRect = CGRectMake(0, 0, bounds[i].size.width, bounds[i].size.height);
        CFTypeRef region = NULL;
        CGError error = ((CGError (*)(const CGRect *, CFTypeRef *))symbol("CGSNewRegionWithRect"))(&regionRect, &region);
        if (error != kCGErrorSuccess || !region) exit(34);
        keepUntilProcessExit(region);
        if ([operation isEqual:@"shape"]) {
            error = ((CGError (*)(int, uint32_t, float, float, CFTypeRef))symbol("SLSSetWindowShape"))(cid, ids[i], 0, 0, region);
            [returns addObject:@(error)];
        } else if ([operation isEqual:@"transaction-shape"]) {
            ((void (*)(CFTypeRef, uint32_t, CFTypeRef))symbol("SLSTransactionSetWindowShape"))(transaction, ids[i], region);
        } else {
            exit(35);
        }
    }
    if (transaction) ((void (*)(CFTypeRef, int))symbol("SLSTransactionCommit"))(transaction, 0);
    return @{@"operation":operation, @"cid":@(cid), @"submitted":@YES, @"shape_statuses":returns,
             @"return_contract":transaction ? @"transaction setters/commit void; submission is not acceptance" : @"SLSSetWindowShape CGError"};
}
