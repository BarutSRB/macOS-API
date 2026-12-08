#import <Foundation/Foundation.h>
#import <ApplicationServices/ApplicationServices.h>
#include <mach/mach_time.h>
#include <stdlib.h>

static uint64_t ticks(void) { return mach_continuous_time(); }
static double ms(uint64_t started) {
    mach_timebase_info_data_t t;
    mach_timebase_info(&t);
    return (double)(ticks()-started)*t.numer/t.denom/1000000.0;
}
static void emit(NSDictionary *d) {
    NSData *data = [NSJSONSerialization dataWithJSONObject:d options:0 error:nil];
    fwrite(data.bytes,1,data.length,stdout);
    fputc('\n',stdout);
}
static id readValue(AXUIElementRef e, CFStringRef attr, AXError *error) {
    CFTypeRef v = NULL;
    *error = AXUIElementCopyAttributeValue(e,attr,&v);
    if (!v) return NSNull.null;
    id result = NSNull.null;
    if (CFGetTypeID(v)==AXValueGetTypeID()) {
        if (AXValueGetType(v)==kAXValueCGSizeType) {
            CGSize size;
            AXValueGetValue(v,kAXValueCGSizeType,&size);
            result = @[@(size.width),@(size.height)];
        }
    }
    CFRelease(v);
    return result;
}
int main(int argc, const char **argv) {
    @autoreleasepool {
        if (argc<5) return 2;
        pid_t pid = atoi(argv[1]);
        double width=atof(argv[2]), height=atof(argv[3]);
        unsigned count=(unsigned)atoi(argv[4]);
        if (count>200) return 2;
        BOOL trusted=AXIsProcessTrusted();
        AXUIElementRef app=AXUIElementCreateApplication(pid);
        CFTypeRef windows=NULL;
        AXError listError=AXUIElementCopyAttributeValue(app,kAXWindowsAttribute,&windows);
        if (listError || !windows || CFGetTypeID(windows)!=CFArrayGetTypeID() || CFArrayGetCount(windows)!=1) {
            emit(@{@"trusted":@(trusted),@"pid":@(pid),@"list_error":@(listError),@"window_count":windows && CFGetTypeID(windows)==CFArrayGetTypeID() ? @(CFArrayGetCount(windows)) : @0});
            if (windows) CFRelease(windows);
            CFRelease(app);
            return 3;
        }
        AXUIElementRef window=(AXUIElementRef)CFArrayGetValueAtIndex(windows,0);
        AXUIElementSetMessagingTimeout(window,2);
        AXError error;
        id min=readValue(window,CFSTR("AXMinSize"),&error);
        AXError minError=error;
        id max=readValue(window,CFSTR("AXMaxSize"),&error);
        AXError maxError=error;
        Boolean settable=false;
        AXError settableError=AXUIElementIsAttributeSettable(window,kAXSizeAttribute,&settable);
        NSMutableArray *samples=[NSMutableArray array];
        for (unsigned i=0;i<count;i++) {
            CGSize request=CGSizeMake(width+(count>1 ? i%2:0),height+(count>1 ? i%2:0));
            AXValueRef value=AXValueCreate(kAXValueCGSizeType,&request);
            uint64_t started=ticks();
            AXError setter=AXUIElementSetAttributeValue(window,kAXSizeAttribute,value);
            double duration=ms(started);
            CFRelease(value);
            started=ticks();
            id observed=readValue(window,kAXSizeAttribute,&error);
            [samples addObject:@{@"requested":@[@(request.width),@(request.height)],@"setter_error":@(setter),@"setter_ms":@(duration),@"observed":observed,@"read_error":@(error),@"read_ms":@(ms(started))}];
        }
        emit(@{@"trusted":@(trusted),@"pid":@(pid),@"window_count":@1,@"min":min,@"min_error":@(minError),@"max":max,@"max_error":@(maxError),@"size_settable":@(settable),@"settable_error":@(settableError),@"samples":samples});
        CFRelease(windows);
        CFRelease(app);
    }
    return 0;
}
