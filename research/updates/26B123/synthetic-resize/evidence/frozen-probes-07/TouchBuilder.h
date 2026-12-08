#import "BenchCommon.h"

CGEventRef BuildDirectTouchEvent(CGWindowID wid, CGPoint location, NSTouchPhase phase, uint64_t identity, NSDictionary **metadata) CF_RETURNS_RETAINED;

NSDictionary *TouchDeviceDiagnostics(void);
