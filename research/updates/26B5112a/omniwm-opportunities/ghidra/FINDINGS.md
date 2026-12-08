# Window constraints, tab drag, and AppKit resizing: bounded static evidence

Question: do the APIs first observed in this archive's macOS 27.2 build 26B5112a capture provide OmniWM with a native below-minimum resize override or a faster resize route?

**Conclusion:** no such capability is established by this investigation. The new WindowManagement constraints object transports size-limit metadata. The inspected AppKit additions manage state on an application's own NSWindow, including SwiftUI rendering anchors and a resize-animation flag. Existing AppKit constraint combination still intersects minimum/maximum bounds. No cross-process authorization, accepted below-minimum geometry, or lower latency was observed.

All analysis was offline on isolated copies of arm64e extracted libraries. Target apps, OmniWM, and system daemons were never executed, attached, or controlled.

## WindowManagement ownership and transport

Authoritative declarations are in [ObjC/WindowManagement.txt](../../../../../snapshots/27.2-26B5112a-arm64e/ObjC/WindowManagement.txt), especially lines 154, 166, 193, 218, 829, 863, 909, 925, 961, 1006, and 1020–1037. The observed addition is [objc-WindowManagement.diff](../../../../../changes/27.2-26B5101f-arm64e--27.2-26B5112a-arm64e/objc-WindowManagement.diff), lines 1–28.

`_WMWindowConstraints` is a value object with three readonly CGSize pairs. Ghidra shows its initializer writing six double-width fields at offsets `+8` through `+0x30`; the three getters read the pairs at `+8`, `+0x18`, and `+0x28`. The inspected constructor does not clamp geometry or change a live window. Coding methods pass these fields to external coder calls, and the declared NSCopying/NSSecureCoding contracts match a metadata value.

Evidence: initializer `ev_80b321e1dc6c7d0b3d75897e88a2d1c098bbd4f37621c9e714c21cac3c63cfb4`; min getter `ev_2715b59cfc690bdf8a0ae6f62834391fa78db90e215caad6229b66b4cdacc810`; max getter `ev_449547785255c6ae8cc684e2aba421b480efbaa1e2a90553a694464aba04e3d5`; preferred getter `ev_8d53a08c1ec118342390a0bfe0ce8c64ef766d41659dccafb8fc0cb7b5cfaac4`.

`_WMWindow.setWindowConstraints:` compares the existing model value with the supplied object, constructs an update block, and invokes an external update dispatcher. The block replaces the model field at `+0xa0`, releases the prior value, then sends flag `0x100000000`. The local `_markPropertiesDirty:` body ORs supplied flags into the client-property bitmap at `+0x10`; `_markServerPropertiesDirty:` instead uses `+0x18`. The getter and readonly/copy declarations identify the field as constraints. Some external shared Objective-C dispatch stubs are not mapped, so the correspondence between an external tail-send and a named selector is an inference rather than a resolved call edge.

`performUpdatesUsingBlock:` brackets a block with a local updating flag, restores its prior value, and drains pending client/server bitmaps through delegate-dispatch paths. `WMWindowPropertySnapshot.windowConstraints` reads `+0x80`; snapshot serialization conditionally includes that field when bit 32 of validProperties is present. `_createWindowPropertySnapshotForWindow:properties:` has the matching bit-32 branch obtaining a value from the window and assigning it to the snapshot. This is evidence of model/snapshot publication, not evidence that changing the model forces an unrelated app's NSWindow to accept smaller dimensions.

Evidence: setter `ev_54c1830b133a2c7f7d4db6a0ae38568271214432b418c4360dbb79847bbe7f90`; block `ev_9687e3962863fe3ba6669f1fc1be65321d82e3bc71007d8955b2968883bc7550`; client dirty bitmap `ev_384978600779eec605a1712682ff1fb5a695e8a388452b62f7e99820235baded`; batching `ev_f2cb53a3b71f7b7e82ee6f4f5c96a96162a57b697dad6d8128f1f9ded4c1920b`; snapshot getter `ev_dc3542ba8f6112fa50321bfca690e6b7cf7cfcad2684fbb99ade8cc431b8ef02`; snapshot coder `ev_947c3943ebaec86493bab4d479f999dc06a6c25b1a843ee79e2ca982d04e90aa`; snapshot creation `ev_c4abf9e271bd3bba8e304c3102d7b5d483315913cc1962f7ec8cba2153a54a51`.

The framework-side enforcement consumer, connection admission, and entitlements were not established. Its reporting data might help a cooperating client describe size limits; this does not establish access for OmniWM to another app's client model, nor a minimum override.

## Tear-off tab drag: client callbacks

Both new `WMClientWindowManager` methods build a block containing the manager and a window identifier and submit it to a queue-like dispatcher. Their blocks load a weak object, check for an optional selector, and invoke an external callback. The captured class conforms to `WMXPCClientInterface` and has a weak `WMClientWindowManagerDelegate` property ([declarations](../../../../../snapshots/27.2-26B5112a-arm64e/ObjC/WindowManagement.txt), lines 17, 33, 43, 47, 52).

These inspected bodies support interpreting the methods as app-client notification handlers for holding/releasing a tab tear-off interaction. They do not show an unrestricted WindowServer primitive that a third-party WM can apply to arbitrary windows. Delegate implementation and the caller's authorization remain unknown.

Evidence: hold `ev_62d2f02e39baa7fadbe94aa6f55d0b251796b5ba52bd3ddbccf25d1dd19065fd`; hold block `ev_51e56e8867b203a9af3178373c9786079ca8deeefa51fe0264a08363b2d6b9a4`; release `ev_4aae7480ad5b2687e188e4f1405162090338ee9903f80e9788fdf49462fcb96d`; release block `ev_2836ffb864119a4a05519374ae8f067c24d8dea0f980bf590629c1f3301198b6`.

## AppKit: local rendering state and existing constraint intersection

The new resize-anchor declarations are in [ObjC/AppKit.txt](../../../../../snapshots/27.2-26B5112a-arm64e/ObjC/AppKit.txt), lines 79070–79072 and 79266–79267. Symbol inventory places the setters in `NSWindow(NSForSwiftUI)`. Instruction listings show that the view setter compares the new object with existing receiver state, then updates state and sends a notification; the context/render setter compares both IDs and updates state only when they differ. Both act on an NSWindow receiver and subsequently access its local auxiliary storage. External runtime calls are unresolved, so the exact association/notification names are not claimed here. The instructions do not introduce a foreign process/window identifier argument or an AX resize shortcut.

`NSWindowAuxiliary.setWindowManagerResizeAnimationIsSizeOnly:` consists solely of `strb w2,[x0,#0x3ac]` and `ret`. It stores a flag; this alone does not establish a faster animation or resize path. The existing manager-resize handler manages an NSWindow's geometry and, when settings are supplied, constructs spring-animation state. It was not compared with an old implementation or measured for latency.

Evidence: view anchor `gs_164dccf57f68fe479dbca077159c7211a2d909cf2f1c594b8c59830ac0b81e38`; context/render IDs `gs_32821a9a1b25674c0462228215a3419120380b11ed85bda421b5ac313e28eee8`; size-only flag `gs_9a6a3b377b7c9cddfe50330facd0bb9a8bfee7c131159f5ea4e7ac486c866c72`; manager-resize handler `gs_1d5026dfca0c65191e3eef6cfa744c0461ef2fb34fc645f2dcf44cddf72e478e`.

Existing `setMinSize:` and `setContentMinSize:` write that NSWindow receiver's local size-limit storage and distinguish frame/content limits with a flag. `_getConstrainedWindowMinSize:maxSize:changingOnlySlightly:` obtains additional bounds, applies SIMD `fmaxnm` to the minimum pair and `fminnm` to the maximum pair, and stores the combined limits. That operation narrows/intersects allowed bounds; it is not a below-minimum override. `accessibilitySetSizeAttribute:` validates/decodes the incoming size and dispatches through internal frame/resize helpers within AppKit. Unresolved shared dispatch targets prevent claiming the complete minimum-enforcement sequence from this method alone.

Evidence: frame minimum setter `gs_50f86ebb9e2228ab955e24bbc4774f044ea7c229eb71e93c9faa6830026748bd`; content minimum setter `gs_fb59e8a7083aa3a7f8fdac3bc7c71581a1167e09344fb26189d07a41d46882a0`; min/max intersection `gs_357bc7398f65ec0c8cdda4de2b6c06b45aeb4cd72af4fb99eaca1ae3cd2d1e97`; accessibility size setter `gs_455bc825760478be0816a6c84b428a9b2ca6e19b31cd65dd66d8cba921a10e03`.

## Evidence, reuse, and limitations

- [WindowManagement-identity.json](WindowManagement-identity.json) and [AppKit-identity.json](AppKit-identity.json) record exact extracted-file SHA-256, UUID, build, and architecture. Isolated inputs are under `inputs/`; originals remain unchanged.
- [windowmanagement-evidence.json](windowmanagement-evidence.json) is a canonical REA bundle. Its 23 WindowManagement records are this investigation's scope; 13 older WindowManager records already present in the ledger are retained as separate subjects. [windowmanagement-dossier-index.json](windowmanagement-dossier-index.json) links 19 raw function dossiers, and [windowmanagement-analysis.json](windowmanagement-analysis.json) is a reusable provider-neutral REA snapshot. The REA native target is closed.
- [appkit-focused-evidence.json](appkit-focused-evidence.json) contains 11 directly produced Ghidra method records. Its `gs_` IDs are deterministic local evidence IDs, distinct from canonical REA `ev_` IDs. [appkit-dossier-index.json](appkit-dossier-index.json) links raw pseudocode and instructions. [FocusedAppKit.java](FocusedAppKit.java), [AppKit-method-seeds.tsv](AppKit-method-seeds.tsv), logs, and the saved native Ghidra project under `projects/AppKitFocusedIsolated.gpr` preserve the workflow.
- AppKit analysis used `-noanalysis`, disabled dependency loading/linking, and disassembled only selected method symbol intervals. Next-symbol bounds can omit shared tails; no full-framework audit was performed. Each decompilation had a 30-second deadline with unavailable output on failure. All eleven produced output, but several pseudocode bodies contain bad-instruction/PIC/ABI warnings and truncated flow. The instruction listings are the decisive observations for state stores and min/max intersection.
- The first headless import failed while resolving dyld-cache dependencies with Java heap exhaustion; a second import succeeded with dependency resolution disabled but could not locate a relative script bundle. Both diagnostics are retained. The successful run reused the imported project with an absolute script path. These failures are tooling limits, not application behavior.
- A bounded attempt to identify shared Objective-C stub targets from captured exports found no matching records; [external-selector-addresses.json](external-selector-addresses.json) retains that negative lookup. Unknown dispatch targets and consumers remain unknown.

No runtime minimum-bypass experiment or latency benchmark was performed. There is no evidence-backed recommendation here to replace OmniWM's existing AX/frame path with these additions.
