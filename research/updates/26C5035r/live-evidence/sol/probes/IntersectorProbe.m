#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>
#include <dlfcn.h>
#include <stdint.h>
#include <unistd.h>

typedef struct { uint16_t x, y; } SeedPoint;
typedef bool (*BuildMask)(void *, uint32_t, uint32_t, uint32_t, uint32_t, const void *, const SeedPoint *, uint32_t, float);
typedef bool (*Intersects)(const void *, CGRect, float, CGPoint *);

int main(void) {
    @autoreleasepool {
        void *quartz = dlopen("/System/Library/Frameworks/QuartzCore.framework/QuartzCore", RTLD_NOW);
        void *(*create)(void) = dlsym(quartz, "CAContentIntersectorCreate");
        void (*destroy)(void *) = dlsym(quartz, "CAContentIntersectorDestroy");
        BuildMask build = dlsym(quartz, "CAContentIntersectorBuildAccelerationStructure");
        Intersects intersects = dlsym(quartz, "CAContentIntersectorIntersectsLayer");
        CGRect (*top)(const void *) = dlsym(quartz, "CAContentIntersectorGetTopLevelRect");
        uint32_t (*count)(const void *, uint32_t) = dlsym(quartz, "CAContentIntersectorRectCountForLevel");
        CFDataRef (*serialize)(const void *) = dlsym(quartz, "CAContentIntersectorCopySerializedData");
        void *(*deserialize)(CFDataRef) = dlsym(quartz, "CAContentIntersectorCreateWithSerializedData");
        if (!create || !destroy || !build || !intersects || !top || !count || !serialize || !deserialize) return 60;
        const uint32_t width = 64, height = 64, channels = 4;
        const CGRect mask = {{16, 16}, {16, 16}};
        const CGRect inside = CGRectInset(mask, mask.size.width / 4, mask.size.height / 4);
        const CGRect outside = CGRectMake(CGRectGetMaxX(mask) + mask.size.width, CGRectGetMaxY(mask) + mask.size.height, inside.size.width, inside.size.height);
        SeedPoint seed = {(uint16_t)mask.origin.x, (uint16_t)mask.origin.y};
        const uint32_t bgraFormat = UINT32_C(0x42475241);
        const uint32_t defaultRectangleLimit = 0;
        const float alphaThreshold = 0.5f;
        NSMutableArray *cases = [NSMutableArray array];
        BOOL passed = YES;
        for (NSNumber *filled in @[@NO, @YES]) {
            NSMutableData *pixels = [NSMutableData dataWithLength:width * height * channels];
            if (filled.boolValue) {
                uint8_t *bytes = pixels.mutableBytes;
                for (uint32_t y = (uint32_t)mask.origin.y; y < CGRectGetMaxY(mask); y++)
                    for (uint32_t x = (uint32_t)mask.origin.x; x < CGRectGetMaxX(mask); x++)
                        bytes[(y * width + x) * channels + (channels - 1)] = UINT8_MAX;
            }
            void *value = create();
            if (!value) return 61;
            bool built = build(value, width, height, width * channels, bgraFormat, pixels.bytes, &seed, defaultRectangleLimit, alphaThreshold);
            CGPoint hit = CGPointZero;
            bool insideHit = intersects(value, inside, 0, &hit);
            bool outsideHit = intersects(value, outside, 0, NULL);
            CGRect bounds = top(value);
            CFDataRef data = serialize(value);
            void *roundtrip = data ? deserialize(data) : NULL;
            bool decodedInside = roundtrip ? intersects(roundtrip, inside, 0, NULL) : false;
            bool decodedOutside = roundtrip ? intersects(roundtrip, outside, 0, NULL) : false;
            uint32_t roots = count(value, 0);
            BOOL casePassed = built && insideHit == filled.boolValue && !outsideHit && data && roundtrip && decodedInside == insideHit && decodedOutside == outsideHit;
            passed = passed && casePassed;
            [cases addObject:@{@"filled_mask":filled, @"built":@(built), @"inside_hit":@(insideHit), @"outside_hit":@(outsideHit),
                               @"root_count":@(roots), @"top_rect":@[@(bounds.origin.x), @(bounds.origin.y), @(bounds.size.width), @(bounds.size.height)],
                               @"serialized_bytes":@(data ? CFDataGetLength(data) : 0), @"decoded_inside_hit":@(decodedInside),
                               @"decoded_outside_hit":@(decodedOutside), @"passed":@(casePassed)}];
            if (roundtrip) destroy(roundtrip);
            if (data) CFRelease(data);
            destroy(value);
        }
        NSDictionary *result = @{@"operation":@"local_alpha_mask_intersection", @"pid":@(getpid()), @"passed":@(passed), @"cases":cases,
                                 @"input":@{@"width":@(width), @"height":@(height), @"format":@(bgraFormat), @"threshold":@(alphaThreshold),
                                            @"opaque_rect":@[@(mask.origin.x), @(mask.origin.y), @(mask.size.width), @(mask.size.height)],
                                            @"seed":@[@(seed.x), @(seed.y)]},
                                 @"scope":@"newly functional implementation using local generated bitmap only; no foreign window, input or display mutation"};
        NSData *json = [NSJSONSerialization dataWithJSONObject:result options:0 error:NULL];
        fwrite(json.bytes, 1, json.length, stdout); fputc('\n', stdout);
        return passed ? 0 : 62;
    }
}
