# Desktop click messages: actual role and OmniWM usability

Question: can OmniWM use `notifyClickDidEndOnDesktopBackgroundWindow:location:fromTouch:` and `_WMDesktopBackgroundClickInfo`, and what do they do?

**Assessment:** this is an outgoing, privileged report of a desktop-background click to Apple's WindowManager agent. It is not a new global desktop-event subscription. The payload adds optional click coordinates and a touch-origin flag to native desktop processing. Ordinary current OmniWM has no required desktop-owner entitlement. Simply adding that entitlement to an ad-hoc signature **does not work on the tested host**: AMFI rejects the helper at launch. This is not a demonstrated tiling, focus or resize improvement for OmniWM. OmniWM already receives mouse-event coordinates through its existing event tap.

Context: **macOS 27.3, build 26C5047e**; archived framework/cache architecture **arm64e**, first arm64e slice of the captured universal WindowManager.app executable, and newly compiled **arm64** helper fixtures. Static and bounded eligibility checks performed 2026-11-17, SIP enabled. [Runtime/compiler context](evidence/runtime-context.txt), lines 1 onward. The prior build is 26C5035r, but this note's deeper implementation and eligibility claims are for 26C5047e only. [Original new manifest](../../../../snapshots/27.3-26C5047e-arm64e/manifest.json) records capture coverage. Snapshot source hashes match the inventory: [identities](evidence/input-identities.json); [agent slice identity](evidence/agent-input.json) records original hash, FAT slice offset and extracted hash.

## 1. What the client sends

The captured WindowManagement Objective-C dataset declares the old and new methods at [lines 21–22](../../../../snapshots/27.3-26C5047e-arm64e/ObjC/WindowManagement.txt), and the payload class at lines 662–678. These are private-framework interfaces; neither is classified as public here.

The new method constructs `_WMDesktopBackgroundClickInfo` with window ID, coordinates and the boolean. It executes a block synchronously on the client's internal queue; the block obtains `_serverProxy` and invokes `notifyClickDidEndOnDesktopBackgroundWindowWithInfo:`. The old method sends the old one-argument server selector. Exact bounded code:

- [New client method](evidence/windowmanagement/187fad984.asm), lines 44–51 and 79–80: constructs the payload and dispatches the block.
- [New block](evidence/windowmanagement/187fadaf8.asm), lines 6–12: `_serverProxy`, then server `WithInfo:` selector.
- [Old block](evidence/windowmanagement/187fad938.asm), same sequence but the old selector.
- [Dispatch resolutions](evidence/dispatch-resolutions.json), records keyed by `stub_address`: `0x188064630` → `_serverProxy`, `0x188064bc0` → `initWithWindowID:location:fromTouch:`, `0x188064ca0` → `notifyClickDidEndOnDesktopBackgroundWindowWithInfo:`, `0x188064c90` → old selector, `0x1880766d0` → `dispatch_sync`.

These stub resolutions read bounded installed-cache ranges omitted from the extracted framework. The JSON retains raw stub bytes, selector text, VM/file offsets, cache UUID/header identities and export-trie identity for C calls. No cached code was executed to resolve them. [Resolver source](scripts/resolve.py).

`_serverProxy` follows `_connection` then `remoteTarget`: [code](evidence/connection/187fafcf0.asm), [pseudocode](evidence/connection/187fafcf0.c), and [resolved call summary](evidence/connection-dispatch-summary.txt), lines 1 and 7. `_createBSConnection` obtains `appServiceEndpoint`, calls `connectionWithEndpoint:`, configures the interface/client target/queue, and activates it; see [connection construction](evidence/connection/187faee90.c), [configuration block](evidence/connection/187faf03c.c), and the same summary. [Service interface code](evidence/endpoint/187fbd244.c) sets `WMXPCServerInterface` and `WMXPCClientInterface` on a BaseBoard service interface. This is client-to-agent IPC rather than NotificationCenter registration.

## 2. Receiving it requires an audited desktop-owner privilege

The actual consumer is the captured **WindowManager.app executable**, not just the similarly named cache framework. In its relative Objective-C method list, the implementations are:

- Old server selector: `0x10007d160`.
- New `WithInfo:` selector: `0x10007d268`.

[Method-list evidence](evidence/agent-methods.json) records list/entry addresses and flags; Ghidra independently identifies both names in [agent inventory](evidence/agent-find.txt), lines 1–2. New reception unwraps `windowID`, `location` and `fromTouch`, forwards the coordinate registers and touch byte, and marks the location present: [bridge assembly](evidence/agent/10007d1d0.asm), lines 7–28. The legacy adapter supplies no location and false touch: [old adapter](evidence/agent/10007ce14.asm). Both converge on [the same main-queue asynchronous bridge](evidence/agent-followup/10007ce28.c); [captured block](evidence/agent-tail/10008eb84.c) and [weak-delegate bridge](evidence/agent-behavior/10007d2cc.c) lead to the common handler.

The connection constructor reads the connection's **remote audit token**, then calls `hasEntitlement:` for **`com.apple.private.windowmanager.desktopwindowowner`**, caching the result in `cachedHasDesktopWindowOwnerEntitlement`. [Constructor assembly](evidence/agent/1000766d8.asm), lines 313–338, contains the token, exact entitlement string address `0x1004fcbd0`, entitlement call and stored byte; [pseudocode](evidence/agent/1000766d8.c), lines 173–195, names the cached field. The string's direct reference is retained in [reference evidence](evidence/agent-string-references.json).

The common handler only invokes the delegate when this byte equals 1: [handler assembly](evidence/agent/100092c0c.asm), lines 114–145. Otherwise it logs **“Deny notifyClickDidEndOnDesktopBackgroundWindow … missing entitlement”**: same assembly lines 196–202 and [pseudocode](evidence/agent/100092c0c.c), entitlement branch and denial block. This uses the connecting process's token, not a caller-supplied boolean.

## 3. The payload reaches native desktop processing

The downstream mapping routine resolves the source application/window identifier, then forwards the optional position and touch flag: [mapping handler](evidence/agent-followup/100430274.asm), lines 17–25, 47–49 and final delegate call; [pseudocode](evidence/agent-followup/100430274.c). The resulting event constructor stores the values in **`ComponentCommonEvent.finderDesktopClickEnd`**:

- [Event construction](evidence/agent-tail/1003ddf74.asm), lines 1–35, normalizes the optional coordinate payload, stores the touch byte and selects payload case `0x1b` (27).
- [Swift enum metadata](evidence/event-enum.json), descriptor `0x10052cee4`, has 58 payload cases; case index 27 is `finderDesktopClickEnd`. The [accessor](evidence/agent-behavior/1001cf99c.asm) identifies the descriptor, and [metadata parser](scripts/enum-metadata.py) retains relative field records.
- [Event submission](evidence/agent-final/1003c81e4.c) wraps and submits the component event.

There is concrete native use for position and touch in **DesktopOverlayModifier**. A matching-window acceptance path treats absent position differently from supplied position; for a supplied position it calls the hit-test helper using the touch flag. [Acceptance code](evidence/agent-edge/1001ec2cc.c), lines 15–29; [source assembly](evidence/agent-edge/1001ec2cc.asm). The helper reads **`showDesktopTouchEdgeInsetInInches` when touch is true**, otherwise uses zero, computes a rectangle and tests point containment: [hit-test code](evidence/agent-final/1001ec6d0.c), lines 30–58; [assembly](evidence/agent-final/1001ec6d0.asm). [Call evidence](evidence/agent-showdesktop-calls.txt), lines 7–10, corroborates the preference getter and its caller. It also considers existing overlay/input state and another guard; this is not merely attaching unused metadata.

**Bounded interpretation:** richer desktop-click reports participate in native desktop/overlay input acceptance. No Show Desktop transition, desktop setting, user window or workspace was changed to demonstrate a visible effect. Indirect Swift component dispatch/effect tables were not exhaustively reconstructed, so this note does not claim a complete final animation/state-change trace or measured responsiveness gain.

## 4. Can an ordinary helper self-grant the entitlement?

This was tested without sending a desktop message or opening a service connection. The [Objective-C helper](scripts/eligibility.m) only reads its own Security task and BaseBoard token/handle entitlement values, plus runtime method signatures. It sets unbuffered output and prints an entry marker before querying anything.

Two copies of the same compiled helper were ad-hoc signed:

| Fixture | Signing entitlement | Observed outcome |
|---|---|---|
| `probe-control` | Empty dictionary | Exit 0; reaches main; Security value null; `BSAuditToken.hasEntitlement:` false; `BSProcessHandle.hasEntitlement:` false |
| `probe-owner` | Only `com.apple.private.windowmanager.desktopwindowowner=true` | SIGKILL (`subprocess` return code -9), no main marker |

[Exact results](evidence/eligibility-results.json), records `probe-control` and `probe-owner`; [empty entitlements](scripts/empty.entitlements), [candidate entitlement](scripts/desktop-owner.entitlements), [control signature](evidence/control-signature.log), [candidate signature](evidence/owner-signature.log). Signed fixture bytes are retained under [fixtures](evidence/fixtures/); hashes are in input identities. Compilation used `xcrun clang -fobjc-arc -framework Foundation -framework Security`, with the compiler version recorded in runtime context. Codesigning used `codesign --force --sign - --entitlements <fixture plist> <fixture executable>`.

The scoped [system log](evidence/eligibility-system-log.txt), entries for `probe-owner`, identifies **AppleMobileFileIntegrityError -424: “The file is adhoc signed but contains restricted entitlements”**, followed by fatal signature validation and launch refusal. This rules out interpreting the mere presence of an entitlement in `codesign --display` as successful grant. A preliminary identical entitlement fixture produced the same AMFI denial; its logs are retained separately.

**Limits:** this establishes rejection of the tested ad-hoc self-grant on this SIP-enabled build. It does not prove that only Apple can ever receive the entitlement, rule out approved provisioning/signing arrangements, or establish that disabling SIP is required or sufficient. “Restricted entitlements” is AMFI's error wording, **not** the archive's API category `restricted` (which requires evidence of a SIP-disable requirement). No security policy was changed or bypassed.

## 5. Consequences for OmniWM

Current local OmniWM at `2c52f49f1` has no desktop-owner entitlement in [its entitlement file](../../../../../OmniWM/OmniWM/OmniWM.entitlements), lines 5–13. Its existing input handler already reads `event.location` and processes left-button down/up: [InputTapThread.swift](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Input/InputTapThread.swift), lines 159–175 and 309–324. Source copies/hashes are retained in [source identities](evidence/omniwm-source-identities.json) and the adjacent `omniwm-*.txt` files; no OmniWM source was changed.

The AppKit caller traced independently in [the AppKit evidence](../appkit/evidence/out/f001.asm) and [coordinator](../appkit/evidence/out/f002.asm) still invokes the **old** `notifyClickDidEndOnDesktopBackgroundWindow:` route. The addition does not force existing callers onto a new signature. This is static caller evidence, not a full compatibility test of the running OmniWM.

Practical decision:

- **Receiving desktop mouse coordinates:** already covered by OmniWM's event tap; this outbound IPC adds no global observation capability.
- **Receiving physical-touch information globally:** no subscription mechanism was found here. Supplying a `fromTouch` argument is not observing authentic touch input.
- **Controlling native desktop behavior:** this path feeds Apple's desktop/overlay processing, requires the audited desktop-owner entitlement, and a simple self-signed entitlement fails on this build. It is not a replacement for general foreign-window movement/resizing APIs.
- **Integration now:** do not add these calls to OmniWM on the basis of this update. There is no demonstrated unmet OmniWM capability or performance gain, and the tested ordinary signing route cannot satisfy the gate. An approved entitlement would only change eligibility; usefulness and visible effects would still need a separate concrete product requirement and controlled behavioral test.

## Coverage and preservation

All **47** selected Ghidra assembly exports exactly match their source symbol/LC_FUNCTION_STARTS intervals and contain zero undecoded instructions: [boundary check](evidence/boundary-check.json). Ghidra 12.2/OpenJDK 25 reused the existing framework project and a separately imported thin-copy agent project. [Agent import log](evidence/agent-import.log) reports successful default analysis in 244 seconds, with no analysis timeout. Extracted pseudocode has Swift ABI/parameter recovery and unresolved flow limitations; assembly, runtime eligibility results and reflection records underpin the claims.

Original captures were read only. Newly compiled helpers were the only app-like processes launched. No live OmniWM process was controlled; no desktop notification, window operation, workspace transition, permission prompt, system setting change or background-service installation was performed. The candidate entitlement was embedded in a new fixture signature and rejected at launch; no existing application signature was changed. Root index/metadata updates are left to the parent investigation.
