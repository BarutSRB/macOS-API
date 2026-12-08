# Construction-only roundtrip diagnosis, 26B123

The parent's `builders-01/results.json` recorded zero posted events. A fabricated Began packet decoded as one DirectTouch37 with phase1 but location0,0; Moved decoded as another Began; Ended decoded with no touches. These were retained failures, not foreign input/resize results.

## Zero coordinates

Current digitizer-child block `___84-[NSEvent _initDigitizerTouchesFromIOHidEvent:window:windowIsViewBridged:contextID:]_block_invoke`,0x18a92b488–0x18a92c018:

- At0x18a92b514 it calls `IOHIDEventGetEventFlags` and branches on bit2 at0x18a92b518.
- When bit2 is clear,0x18a92b51c–538 obtains raw IOHID X/Y fields0xb0000/0xb0001. At0x18a92b540–554 it calls the associated `NSTouchDevice.surfaceSize` and computes `x*surfaceWidth`, `(1-y)*surfaceHeight`.
- The original builder passed nil device and the serializer's sender ID was not associated with a registered device. A nil surface size gives zero geometry. This explains the observed zero result without an input delivery/SIP theory.
- Bit2 set takes the raw/pixel branch at0x18a92b55c. Subsequent window/view-root and device-type-specific transforms still apply; this is not proof that arbitrary global Quartz coordinates are correct for a target.

## Phase history

At0x18a92b4ec–508 the child block finds a previous touch by the digitizer identity in a dictionary built from `device._touchingTouchesForTargetId:`. With no prior touch and the touching flag present, it creates Began; with no prior touch and an ending packet, it drops the packet. The phase decision bodies are0x18a92bc14–bd38.

Crucially, **the decoder itself updates phase history**: current main method0x18a92ab7c sends `setTouches:forTargetId:` to the device, then0x18a92ab8c sends `_noteDeliveredTouchIdentities:timestamp:forTargetId:`. With a nil device those messages are no-ops. Therefore the failure is not merely a missing later `NSApplication.sendEvent:` call. The sender-local exact-phase gate detects missing coherent device/history and should not be removed on speculation.

## Exact current flag accessors

Export records and current cache bytes establish:

- `IOHIDEventGetEventFlags`,0x184ebceb4: `ldr x8,[x0,#0x60]; ldr w0,[x8,#8]; ret` → uint32 return.
- `IOHIDEventSetEventFlags`,0x184ebcec0: `ldr x8,[x0,#0x60]; str w1,[x8,#8]; ret` → event pointer plus uint32 flags, void.

These are the exported names; `IOHIDEventGetOptions` / `SetOptions` were not found in the current export records. `iohid-options-bridge.json` retains symbols, addresses and raw bytes. No raw-object memory editing is required.

Current AppKit encodings: `+[NSTouchDevice touchDevices] @16@0:8`, `-deviceID Q16@0:8`, `-deviceType q16@0:8`, `-surfaceSize {CGSize=dd}16@0:8`. The new helper only reads this existing process-local device list. It does not create a virtual device, alter the registry, set preferences or fabricate a target's device cache.

## Targeted source revision

The revised TouchBuilder exposes read-only `TouchDeviceDiagnostics()`. It requires an existing registered device; prefers deviceType4 when one is present; records the selected actual ID/type/size; uses the object for local NSTouch construction; sets the copied parent and single child IOHID sender ID to that existing ID and preserves other flags while adding bit2; reattaches the copied payload; then keeps the existing one-DirectTouch/exact-phase roundtrip gate. Absence of an existing device is an explicit NULL diagnostic, not a SIP denial.

No revised helper build or runtime execution was performed by this child agent. This is a proposed correction for the identified construction mismatch. Target coordinates, separate-process admission, actual gesture recognition and resize performance remain to be measured by the parent with disposable windows.
