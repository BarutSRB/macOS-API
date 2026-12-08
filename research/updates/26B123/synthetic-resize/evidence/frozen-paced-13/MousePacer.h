#import "BenchCommon.h"

BOOL StartPacedExternalMouse(pid_t pid, NSString *mode, CGRect currentFrame, double targetWidth,
    int64_t tag, void (^completion)(NSDictionary *reply));
void CancelPacedExternalMouse(void);
