#import <AppKit/AppKit.h>
#import <ApplicationServices/ApplicationServices.h>
#import <mach/mach_time.h>
#import <objc/runtime.h>
#import <objc/message.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

static inline uint64_t BenchNow(void) { return mach_absolute_time(); }
static inline double BenchNS(uint64_t ticks) {
    mach_timebase_info_data_t info;
    if (mach_timebase_info(&info) != KERN_SUCCESS) abort();
    return (double)ticks * info.numer / info.denom;
}
static inline NSArray *BenchRect(NSRect r) { return @[@(r.origin.x), @(r.origin.y), @(r.size.width), @(r.size.height)]; }
static inline void BenchEmit(NSDictionary *object) {
    NSData *data = [NSJSONSerialization dataWithJSONObject:object options:0 error:NULL];
    if (!data) exit(70);
    fwrite(data.bytes,1,data.length,stdout);fputc('\n',stdout);fflush(stdout);
}
static inline void BenchRead(void (^handler)(NSDictionary *)) {
    [NSThread detachNewThreadWithBlock:^{
        char *line=NULL;size_t size=0;
        while (getline(&line,&size,stdin)!=-1) {
            @autoreleasepool {
                NSDictionary *value=[NSJSONSerialization JSONObjectWithData:[NSData dataWithBytes:line length:strlen(line)] options:0 error:NULL];
                if (![value isKindOfClass:NSDictionary.class]) exit(71);
                dispatch_sync(dispatch_get_main_queue(),^{ handler(value); });
            }
        }
        free(line);
        dispatch_async(dispatch_get_main_queue(),^{ [NSApp terminate:nil]; });
    }];
}
