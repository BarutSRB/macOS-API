# Bounded external resize alternatives, current 26B123

Read-only scan. No helper build, live setter, AppleEvent, input event, protection/settings or product edit was performed. Captured inputs: macOS27.2 build26B123 arm64e AppKit/HIServices/SkyLight. The installed SDK is27.0 and installed Finder scripting definition is read-only host evidence, not a runtime resize test. `identities.json` retains binary and Finder-definition hashes; `inspect.py` reproduces selected assembly and names.

## 1. AppleEvent window bounds: concrete, conditional owner-executed transport

The installed Finder scripting definition has window class `cwin` and writable rectangle property `pbnd` (`Finder.sdef`, lines311–316). This is an existing app-addressed command contract, rather than a constructed local NSWindow with a foreign ID.

Current captured AppKit has `-[NSWindow(NSScripting) setBoundsAsQDRect:]` at **0x18ad8294c–0x18ad82adc**. It checks for an8-byte value, reads signed16-bit QDRect components, converts coordinates to a CGRect and sends the owning NSWindow **`setFrame:display:YES` at0x18ad829f8**, through stub **0x190077bb0**. That stub was already independently resolved as `setFrame:display:` in the prior touch trace. It subsequently iterates another collection and can send the same setter to its members; that collection selector was not decoded in this slice. See `setBoundsAsQDRect.asm.txt`.

A plausible external benchmark can construct a standard `core/setd` AppleEvent addressed by `typeKernelProcessID` and a window/property object specifier, then call `AESendMessage` directly. Avoid launching `osascript` for each sample: that would measure process startup. Public current ABI:

```
OSErr AECreateAppleEvent(AEEventClass, AEEventID, const AEAddressDesc *, AEReturnID, AETransactionID, AppleEvent *);
OSStatus AESendMessage(const AppleEvent *, AppleEvent *, AESendMode, long timeOutInTicks);
OSStatus AEDeterminePermissionToAutomateTarget(const AEAddressDesc *, AEEventClass, AEEventID, Boolean askUserIfNeeded);
```

Preflight permission with `askUserIfNeeded=false` (and send with `kAEDoNotPromptForPermission` if a send is attempted) preserves the no-prompt/settings boundary. A scripting window ID/index must be resolved; do **not** assume every app's scripting identifier equals CGWindowID. The target must expose suitable scripting support, so this is app-specific and cannot be presented as a universal window-manager transport. A locally added custom AppleEvent handler in a fixture would prove cooperation only. A standard AppKit scripting-enabled fixture can test the built-in bridge, but still does not establish support in non-scriptable apps. No speed was measured here. No one-way send may count as completed geometry without independent observation.

Primary host/SDK references:

- `/System/Library/CoreServices/Finder.app/Contents/Resources/Finder.sdef:311` (`window`, `id`, `position`, `bounds`).
- Current SDK `CoreServices.framework/Versions/A/Frameworks/AE.framework/Versions/A/Headers/AEDataModel.h:1761`, `AEMach.h:212`, `AppleEvents.h:601`.
- Current snapshot `ObjC/AppKit.txt:79845`,`:80164` for bounds getter/setter; `setBoundsAsQDRect.asm.txt` is the actual implementation evidence.

## 2. AXFrame support: cheap per-target capability query, not an established setter

Current AppKit retains the literal `AXFrame` (`Strings/AppKit.txt:3511`), but current public AX attribute constants have AXPosition and AXSize and no public frame constant. Captured NSWindow metadata has no `accessibilitySetFrameAttribute:`. A literal or public owner-side `setAccessibilityFrame:` property does not prove an externally settable NSWindow frame attribute.

A bounded query on the disposable genuine AX window can ask `AXUIElementIsAttributeSettable(element, CFSTR("AXFrame"), &settable)`. Only if supported should a genuine CGRect AXValue write be tried with full native/content/draw/CG evidence. The public call ABI is already used by the benchmark; `AXValueCreate(kAXValueCGRectType, &frame)` supplies the encoded rectangle. If a particular target supports setting it, it could reduce a combined position+size update from two requests to one. It would not inherently beat a single AXSize call for the existing width-only benchmark, and there is no success evidence here. Do not infer universal support or a private async/batch transport from the name.

## 3. Current lower-level AX / WindowManagement / resize-state leads: bounded negatives, no rerun justified

- Current HIServices names expose the public setter and `__AXMIGSetAttributeValue`, `__AXXMIGSetAttributeValue`, `__XSetAttributeValue`; async-named operations in the bounded inventory are notification registration/removal, not value setters. `HIServices-setter-symbols.txt` retains the exact current list. The earlier26B5091g transport analysis showed a synchronous request/reply underneath the public setter, not a proven async/batch write. This current name check is not a new current-build transport decompilation.
- Current WindowManagement metadata has incoming `performResizeWindowRequest:` and `WMXPCClientInterface`; its action inventory includes `actionForClientResizeWindowResponseActionInfo:` and tiling requests, not an exposed arbitrary outbound rectangle request. The earlier26B5112a callback trace uses NSApp's own-window lookup; the current26B123 foreign native Left request already submitted without native resize. No repeat of that tested route is proposed. Snapshot/property publication is not equivalent to native content resize.
- **Do not probe `SLSSetWindowResizeState` / `SLSGetWindowResizeState`:** both current functions are unconditional **`mov w0,#1006; ret`**, at **0x182b05a0c** and **0x182b05a14**. `SLSWindowResizeState.asm.txt` contains their complete8-byte bodies. They perform no state update/read and cannot create a new live-resize optimization on this capture. No calling ABI guess or live test is needed.

The mouse/direct-touch delivery route remains a separate investigation. These bounded results neither establish an external native setter for every app nor rule out all synthetic input or undiscovered private transports.
