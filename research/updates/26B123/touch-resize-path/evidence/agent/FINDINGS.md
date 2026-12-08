# AppKit direct touch resize follow-up, 26B123

Read-only static inspection of the captured arm64e AppKit image. No gesture injection, runtime resize calls, builds, imports, or product edits were performed in this slice.

Input image: `/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/AppKit`
SHA-256: `39e36d14738a611dc68284337d738063907cb4d92722a0508eed6474bfa82937`.

## Concrete path

1. `-[NSThemeFrame setUpGestureRecognizers]` (`0x18acad510`, 628 bytes) allocates two pan gesture recognizers using class-reference slot `0x1e0773a98`, target `self`, action selector `handlePanGesture:` (`0x1f58e23cb`). It stores the two pan objects using ivar-offset slots `0x1ed8c0414` and `0x1ed8c0418`; captured ObjC metadata names the frame ivars `panMouseGestureRecognizer` and `panTouchGestureRecognizer`. The second pan receives `setDirectTouch:YES` through stub `0x1900764d0`, `setAllowedTouchTypes:1` through `0x190072d30`, and is added through `addGestureRecognizer:` stub `0x190040500`.
2. `-[NSThemeFrame gestureRecognizer:shouldReceiveTouch:]` (`0x18acadd08`, 192 bytes) specifically recognizes the touch-pan ivar (`0x1ed8c0418`) and another touch recognizer, gets the event/touch location through stub `0x1900627c0`, calls a window resize-direction hit test through stub `0x190028930` with `forTouch=YES`, and rejects direction `-1`. The exact unresolved hit-test selector should be read with the coordinator's raw-cache selector resolver before quoting it as fully resolved.
3. `-[NSThemeFrame handlePanGesture:]` (`0x18acade9c`, 176 bytes) obtains its own window from the frame's window ivar-offset slot `0x1eb41abb4`. A successful `_isResizable` check through confirmed stub `0x19001bf20` dispatches `_resizeWithGestureRecognizer:` through confirmed stub `0x190028a80`. Other branches exist for a nonresizable frame.
4. `-[NSWindow(NSWindowResizing) _resizeWithGestureRecognizer:]` (`0x18b031740`, 752 bytes) reads the recognizer's `isDirectTouch` (confirmed stub `0x19005e5b0`), position, and state. On begin, an attempted drag routes to `_attemptWindowDragFromLocation:modifierFlags:` (stub `0x1900055b0`); resize routes to `_beginResizeWithDirection:locationInWindow:forDirectTouch:` (stub `0x190006580`). End/cancel routes to `_endResizeForDirectTouch:` (`0x190012a70`). Changed state follows the tail beginning `0x18b0319c8`: it calls confirmed `velocityInView:` stub `0x19008d0c0`, scales the returned CGPoint, gets modifier flags, and tail-dispatches confirmed `_resizeChangedForDirectTouch:locationInWindow:incrementalDelta:modifierFlags:` stub `0x1900288d0` at `0x18b031a2c` with direct-touch flag, current location, incremental delta and modifier flags. The changed path first obtains `translationInView:` through `0x19008a5e0` and resets it through `setTranslation:inView:` stub `0x190080720`; it optionally samples a movement tracker before computing its delta from velocity.
5. `-[NSWindow(NSWindowResizing) _resizeChangedForDirectTouch:locationInWindow:incrementalDelta:modifierFlags:]` (`0x18b030f78`, 916 bytes) calculates edge-dependent geometry and calls `_frame:resizedFromEdge:withDelta:withEvent:withState:` (confirmed stub `0x190015400`) at `0x18b031258`. If the returned frame differs, it calls **`setFrame:display:`** (confirmed stub `0x190077bb0`) on **its own NSWindow** at `0x18b0312ac`, with the new CGRect and `display=YES`. This is the important actual native geometry operation in this direct-touch path.
6. `-[NSWindow(NSWindowResizing) _beginResizeWithDirection:locationInWindow:forDirectTouch:]` (`0x18b031a30`, 616 bytes) allocates and installs per-window resize state, records edges and pointer offsets, begins the live resize lifecycle, and optionally adds samples to a movement tracker. The tracker call `0x1900408b0` is **`addMovementWithMouseLocation:timestamp:`**, not a resize setter.

Selector resolutions marked confirmed above were communicated by the coordinating agent after decoding the matching current dyld-cache stub bytes (ADRP+ADD x1 C strings). Reproducible records are `../root/resolve-selectors.py` and `../root/resolved-selectors.json`; the latter verifies the current build, matching archive cache map, and AppKit SHA-256. The decisive selectors were independently decoded by another reviewer. Extracted AppKit's disassembler gives misleading names for these external shared-cache stubs; its fabricated nearest-symbol labels must not be cited as selectors.

## Boundaries and limits

The existence of AppKit's direct-touch resizing implementation is established. It is more than resize-hit-region registration. The inspected handler resizes the app's own NSWindow through its native frame setter. It does not call the Accessibility size setter in this function.

This does not establish an externally callable, ordinary SIP-enabled API for OmniWM to resize arbitrary foreign application windows, nor any batch-resize operation. It also does not prove whether the native touch implementation is faster than the foreign AX path. Native owner-local dispatch avoids the foreign Accessibility request boundary by construction, but timing and practical access are different questions. No latency was measured here.

The WindowManagement receive/callback route is separate. The traced direct AppKit gesture path reaches the owning app public `NSWindow.setFrame:display:` method; it does not need to be described as a WM resize request.

## B118 to B123 comparison

`AppKit-touch-function-comparison.json` compares nine selected input/gesture/begin/change/end methods through the retained `fndiff-v2/fndiff.py` implementation. All normalized instruction token sequences match. Eight methods contain raw instruction changes and unresolved external references (6 to 48), so this is not complete semantic identity proof. `_setLiveResizedFrame:animated:` is byte-identical; it is a separate 12-byte convenience wrapper for `setFrame:display:animate:` and is **not** the setter used by the inspected direct-touch change handler.

## Evidence

- `NSThemeFrame-setUpGestureRecognizers.asm.txt`
- `NSThemeFrame-gesture-routing.asm.txt`
- `resizeWithGestureRecognizer.asm.txt`
- `beginResizeWithDirection.asm.txt`
- `resizeChangedForDirectTouch.asm.txt`
- `endResizeForDirectTouch.asm.txt`
- `setLiveResizedFrame.asm.txt`
- `captured-AppKit-metadata.txt`
- `AppKit-touch-function-comparison.json`

Assembly was obtained with `xcrun llvm-objdump --disassemble --start-address=<entry> --stop-address=<next entry> <captured AppKit binary>` using bounded known function intervals. Retained metadata is from the same snapshot's `ObjC/AppKit.txt`.
