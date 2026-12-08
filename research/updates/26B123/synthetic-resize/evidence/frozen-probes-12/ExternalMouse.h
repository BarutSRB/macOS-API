#import "BenchCommon.h"

BOOL InitializeExternalMouse(pid_t pid, CGWindowID window, NSDictionary **diagnostics);
NSDictionary *ApplyExternalMouse(NSString *mode, CGRect currentCGFrame, double targetWidth, int64_t tag);
void CloseExternalMouse(void);
