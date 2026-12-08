# Current AppKit synthetic mouse resize gate inspection

Build26B123, captured arm64e AppKit SHA25639e36d14738a611dc68284337d738063907cb4d92722a0508eed6474bfa82937. Read-only bounded disassembly, with actual current shared-cache ADRP+ADD selector strings decoded. `index.json` and `inspect-mouse-gate.py` retain exact methods, intervals, selector byte records and producer. No runtime input or build performed in this slice.

## Confirmed native gates

- `-[NSWindow(NSWindowResizing) _hitTestForLeftMouseDownEvent:]`0x18b030dec gets event.locationInWindow and calls `_resizeDirectionForMouseLocation:forTouch:NO` at0x18b030e4c. A direction other than−1 makes it return the window's frame view (ivar slot0x1eb41ad5c), before general content hit-testing. It does not inspect a special window-resize annotation in this inspected body.
- The resize direction method0x18b02f5e4 checks the rounded resize border, coarse resize rectangles and resizable edges. The rounded-border method0x18b02f920 requires both inner/outer paths and tests outside the inner path, inside the outer. It then can reject a view that blocks resizing. Thus correct targetwindow and localpoint do not by themselves prove a resize hit.
- `NSThemeFrame.gestureRecognizer:shouldAttemptToRecognizeWithEvent:`0x18acadbfc handles the mouse pan/tap recognizers. For mouse pan it rejects when the legacy tracking-loop mode is required. It then requires `window._lastLeftHit == self(NSThemeFrame)` at0x18acadcb4–0x18acadcbc; content-view last hit rejects recognition. If that matches, it rejects an already live-resizing frame, and requires a non−1 resize direction for the event's localpoint at0x18acadcf8.
- `NSThemeFrame.handleMouseDown:`0x18a5ef2a4 calls its own window's `_attemptResizeUsingTrackingLoopWithEvent:` when `_isResizable` is true. That method0x18b031f44 first asks `_resizeNeedsMouseTrackingLoop`, then hit-tests and invokes begin(false)→tracking loop→end(false). `_resizeNeedsMouseTrackingLoop`0x18b031edc reads an app config and test-host/global state; normal modern gestures can bypass this legacy loop. No settings were changed or inferred from static defaults.
- `NSWindow.sendEvent:`0x18a521744 uses its gesture environment, then `_reallySendEvent:isDelayedEvent:`0x18a521a64 dispatches mouse-down to `_handleLeftMouseDownEvent:isDelayedEvent:`0x18adf3c3c. The latter performs left hit-testing, activation/acceptsFirstMouse checks, gesture delivery and eventual view.mouseDown. It includes no named `_isWindowResizeEvent` predicate in the inspected calls.

## Important recognizer phase distinction

The previously retained `_resizeWithGestureRecognizer:`0x18b031740 handles Began by calling `_beginResizeWithDirection:locationInWindow:forDirectTouch:` at0x18b031974. Its Changed path separately reaches `_resizeChangedForDirectTouch:...` at0x18b031a2c. Begin alone does not apply a new rectangle. A three-event down→one-drag→up sequence can therefore begin then end without delivering any Changed-state geometry step. This is a plausible, source-grounded incompleteness of the initial trial, not proof that it actually occurred: recognizer states need observation, or a second distinct drag must be delivered and observed. Coalescing must not silently remove that extra phase.

## Bounded next checks

A read-only own-fixture hit-test/last-hit diagnostic is justified at the already delivered point(619,225); it calibrates the native hit gate without implementing resize behavior. Normal NSWindow.sendEvent logging should establish whether event routing reaches the window. If the point is a valid frame hit, inspect/observe recognizer state and ensure a changed phase after begin. Do not patch the fixture's hit-test or gesture delegate to force acceptance, and do not call that an external native resize capability.

No required WindowServer resize annotation was identified in these inspected gates. This does not prove none exists deeper in gesture/event ingestion. Current evidence does not justify assigning an undocumented event bit blindly or concluding all synthetic resizing is impossible.
