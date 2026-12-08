#import "BenchCommon.h"

BOOL InitializeExternalMouse(pid_t pid, CGWindowID window, NSDictionary **diagnostics);
BOOL ExternalMouseCanBegin(pid_t pid);
NSDictionary *ApplyExternalMouse(NSString *mode, CGRect currentCGFrame, double targetWidth, int64_t tag);
void CloseExternalMouse(void);
