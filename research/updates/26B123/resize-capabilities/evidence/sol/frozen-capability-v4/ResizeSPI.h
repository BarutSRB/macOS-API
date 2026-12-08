#import <AppKit/AppKit.h>
#import <ApplicationServices/ApplicationServices.h>

void EmitResizeJSON(NSDictionary *value);
NSDictionary *ApplyResizeSPI(NSString *operation, NSArray<NSNumber *> *windowIDs, NSArray<NSArray<NSNumber *> *> *rectangles);
int ResizeConnectionID(void);
NSDictionary *ReadResizeBounds(uint32_t windowID);
