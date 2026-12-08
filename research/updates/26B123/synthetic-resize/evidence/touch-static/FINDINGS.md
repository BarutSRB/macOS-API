# Current direct-touch event construction and delivery candidate

Static slice on captured macOS27.2 build26B123 arm64e AppKit/SkyLight. No builds, input posting, live handlers, settings changes or product edits were performed by this investigation. Current on-disk cache was read only for external stub identity; its map matches the archived map and host build was26B123. Input hashes are in `input-identities.json`.

## Concrete candidate

The current private methods make a construction-only experiment possible without guessing a raw CGS/HID record layout:

- `-[NSTouch(InternalExtensions) _initWithIdentity:uid:device:view:properties:]` at0x18af20548, runtime encoding `@144@0:8@16q24@32@40{?=qqqQq{CGPoint=dd}{CGPoint=dd}ddB}48`.
- `+[NSEvent _eventWithTouches:]` at0x18a929134, encoding `@24@0:8@16`.
- `-[NSEvent CGEvent]` at0x18a54d510 serializes a local direct-touch NSEvent into a CGEvent and constructs IOHID digitizer parent/child events itself.
- Exported `SLEventSetIOHIDEvent` at0x182762de4 stores a copy of an IOHID event into the event's backing object; matching `SLEventCopyIOHIDEvent` is0x182762e90. Their existence is a bridge, not proof of external delivery or native resize.

The NSTouch properties struct is96bytes on the inspected64-bit ABI:

| Offset | Field inferred by writes to known NSTouch ivars |
| --- | --- |
|0 | signed64 touchType; Direct=0 in current public NSTouch.h |
|8 | signed64 index |
|16 | signed64 value narrowed to pathIdentity byte |
|24 | unsigned64 phase |
|32 | signed64 targetId |
|40 | CGPoint current position |
|56 | CGPoint previous position |
|72 | double timestamp |
|80 | double force |
|88 | BOOL resting; trailing padding to96 |

The initializer explicitly writes these offsets; the companion constructor copies96bytes before forwarding. This establishes a call ABI, not the full semantic validity of all fabricated field values. In particular, targetId can contain context/window identity and coordinate spaces must be checked independently.

## Important CGEvent/NSEvent type distinction

Current `-[NSEvent _initWithCGEvent:eventRef:]` at0x18a520778 compares incoming CGEvent type with18 (`0x12`), then writes NSEvent type37 (`0x25`, DirectTouch) and invokes `__initTouches` at0x18a5207a4. CGEvent type29 takes the separate generic gesture path. Consequently, setting CGEvent type37 simply because NSEventDirectTouch is37 would use the wrong namespace.

Conversely, the NSEvent.CGEvent serializer's DirectTouch branch0x18a54db4c sets CGEvent type29 and field18 to59, builds a digitizer parent, appends child events for each touch, and attaches its IOHID event at0x18a54de3c. It uses a literal senderID0x8000000800a15171. A candidate conversion can copy that event and set CGEvent type18 to exercise the current direct-touch decoder; whether this conversion is complete must be checked by a sender-local NSEvent roundtrip before any posting.

## Decoder requirements and unknowns

`__initTouches` at0x18a92c560 obtains the CGEvent, copies its IOHID payload, distinguishes a MultitouchSupport path-collection payload from a digitizer payload, and for the digitizer path requires IOHID type11 plus at least one type11 child. It calls `_initDigitizerTouchesFromIOHidEvent:window:windowIsViewBridged:contextID:` with CGEvent integer field146 as contextID.

The digitizer decoder calls `IOHIDEventGetSenderID` and `+[NSTouchDevice _touchDeviceFromTrueDeviceID:]`. The latter simply forwards to `touchDeviceFromDeviceID:`, which scans registered touch devices. There is a special DFRAgent touch-bar fallback, but the serializer's literal senderID is not that fallback value. A missing sender/device association can therefore invalidate a fabricated packet. This was not tested and is not a SIP-denial finding.

The decoder also obtains `BKSHIDEventGetDigitizerAttributes`. Device/BackBoard attributes, target context/window identity, phase history and coordinates remain admission/interpretation questions. Setting process/window event fields does not by itself prove any target consumes or accepts the gesture.

## Requested construction helper

The separate temporary `source/TouchBuilder.h` and `.m` expose `BuildDirectTouchEvent`. They verify exact runtime method encodings and all struct offsets before calling private constructors, preserve a stable identity/previous point on the main thread, construct a local NSEvent, serialize/copy its CGEvent, assign candidate type18 and window fields51/91/92, then decode it again. The function returns a retained event only if sender-local decoding produces DirectTouch37 and exactly one direct touch with the requested phase. Otherwise it returnsNULL with diagnostic metadata. It performs no event posting.

Successful sender-local construction would still not prove that coordinates, targeting, input admission or resizing work in a separate app. That requires the parent's disposable foreign-target probe and exact native/content/draw/CG checks. The helper does not call a target's NSWindow or fabricate an object pointer.

## Evidence

Selected raw disassembly files and `selected-functions.json` retain bounds. `stub-resolution.json` resolves the bridge, IOHID accessors, digitizer attributes and relevant selectors from current cache bytes/export records. The current runtime encodings are also present in the captured `ObjC/AppKit.txt`; the construction helper revalidates them at execution rather than treating static names as an ABI guarantee.

No proof of a usable external touch transport, SIP requirement, speed advantage, or batch resizing is claimed by this static slice.
