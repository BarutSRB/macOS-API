#import "BenchCommon.h"

CGEventRef BuildDirectTouchEvent(CGWindowID wid, CGPoint windowLocalLocation, CGSize targetSize, NSTouchPhase phase, uint64_t identity, NSDictionary **metadata) CF_RETURNS_RETAINED;

NSDictionary *TouchDeviceDiagnostics(void);
