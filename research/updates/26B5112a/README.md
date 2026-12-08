# macOS 27.2 update: 26B5101f → 26B5112a

[Single-window visibility investigation](single-window-visibility/README.md) records current-build per-window hide/minimize APIs and controlled two-window results.

[Resume broader OmniWM API probes](PROBE-HANDOFF.md) provides the saved queue, evidence, next tests, and a new-session prompt.

[Broader API opportunities for OmniWM](BROAD-API-OPPORTUNITIES.md) ranks launcher, shell/HUD, gesture, animation, search-action, drag, and native overview additions separately from the resize investigation.

The installed build **26B5112a** was missing from this archive and was captured on 2026-10-14. Its preceding archived build is **26B5101f**. Both captures cover the arm64e dyld shared cache and the selected window-management frameworks. All 42 datasets in the new capture are recorded as captured.

[New capture manifest](../../../snapshots/27.2-26B5112a-arm64e/manifest.json) · [Complete comparison](../../../changes/27.2-26B5101f-arm64e--27.2-26B5112a-arm64e/README.md) · [Affected frameworks](../../../changes/27.2-26B5101f-arm64e--27.2-26B5112a-arm64e/FRAMEWORKS.md) · [Ghidra findings](ghidra/FINDINGS.md)

[Plain-language explanation and OmniWM usefulness](omniwm-opportunities/README.md) covers constraints, below-minimum resizing, AppKit anchors, gestures, and all changed-export candidate groups. The follow-up retains [focused WindowManagement/AppKit Ghidra evidence](omniwm-opportunities/ghidra/FINDINGS.md); it establishes local metadata/rendering state, with no demonstrated universal minimum bypass or faster foreign-window resize operation.

## Observed changes

| Evidence | Added | Removed | Changed |
|---|---:|---:|---:|
| Export identities (library + symbol) | 15,042 | 1,080 | 0 export-metadata changes |
| Libraries | 0 | 0 | 3,907 UUID sets |
| Selected Objective-C declarations | 292 | 45 | 29 |
| Selected supporting strings | 373 | 245 | 0 |
| Named SkyLight internal functions | 96 | 92 | 0 |

Both builds contain 4,113 distinct libraries. These counts were independently checked against normalized change records and the raw library UUID sets. Symbols include Swift metadata, conformance records, thunks, and accessors; they are not counts of independent public APIs. UUID changes identify changed binaries, not specific changed behavior.

The largest export differences include HomeKitDaemonFoundation (+2,731/−2), the iOSSupport HomeKit image (+2,002/−0), the system HomeKit image (+1,888/−0), system HomeDataModel (+1,038/−21), SiriSetup (+445/−111), and OmniSearch (+396/−5). The system and iOSSupport images are distinct identities and remain separate in the comparison.

The developer environment still reports Xcode 27.0 build 27A5209h and SDK 27.0, matching the previous snapshot. This is a runtime comparison; no new SDK headers were collected.

## Window-management changes

### Gesture regions changed from one rectangle to an array

WindowManager has **97 added and 17 removed exported symbols**. The Stage Manager strip configuration initializer changed from `region: CGRect` to `regions: [CGRect]`. Campo and Notification Center configurations also gain plural-region declarations while their singular-region accessors disappear.

Ghidra corroborates an implementation change in the Stage Manager configuration: the old constructor stores four rectangle doubles inline, whereas the new constructor stores an array reference. Old equality compares one rectangle; new equality calls a helper that checks collection lengths and loops over 32-byte rectangle elements. This establishes the changed representation and comparison logic. It does not establish when the live system supplies multiple regions or how gestures feel.

See [the raw WindowManager exports](../../../snapshots/27.2-26B5112a-arm64e/Symbols/WindowManager_exports.txt), including lines 68, 3351, and 4302, and [the Ghidra evidence and limitations](ghidra/FINDINGS.md). The corresponding old Stage Manager initializer appears on line 68 of [the previous export dump](../../../snapshots/27.2-26B5101f-arm64e/Symbols/WindowManager_exports.txt).

### Explicit Exposé exit reasons and new gesture metadata

New declarations include `WindowManagerExposeExitReason.dismiss` and `.selection`, a secure-coding `WindowManagerXPCExposeExitReason` wrapper, `ExposeCoordinator.exit(reason:completion:)`, and the reason-bearing admin XPC exit method. Stage Manager strip and desktop “shown by” types include hotkey-related cases. Exposé direction/tag declarations and `GestureTrait.horizontalEdgeShow` also appear.

Ghidra decompiled the Exposé coding wrappers and local helpers. Their imported encoding/decoding callees remain unresolved in the extracted image, so the payload representation, exact NSCoder key contract, and runtime failure behavior are unknown. These are new observed declarations, not a validated encoding specification.

Focused source lines in [the new export dump](../../../snapshots/27.2-26B5112a-arm64e/Symbols/WindowManager_exports.txt): exit reasons 1175/1178; shown-by types 2807/2826; reason-bearing exit 3240 and 3835; direction tags 3499; horizontal-edge trait 4664.

### Window constraints and AppKit interaction declarations

WindowManagement introduces `_WMWindowConstraints`, declaring minimum, maximum, and preferred sizes, secure coding, and copying. Window and property-snapshot objects gain `windowConstraints` accessors. Client declarations also gain hold/release methods for tear-off tab dragging. These declarations do not establish permission to override another application's size constraints.

Source: [new WindowManagement runtime declarations](../../../snapshots/27.2-26B5112a-arm64e/ObjC/WindowManagement.txt) and the [Objective-C diff](../../../changes/27.2-26B5101f-arm64e--27.2-26B5112a-arm64e/objc-WindowManagement.diff).

AppKit's **240 additions, 42 removals, and 8 metadata changes** include touch-dragging session declarations, separate document-icon-drag and window-move recognizers, window resize-anchor declarations, and window-control validation gaining a `sender:` argument. The totals include classes, ivars, methods, and properties; they do not represent 240 newly documented public SDK APIs. Source: [new AppKit declarations](../../../snapshots/27.2-26B5112a-arm64e/ObjC/AppKit.txt) and [their diff](../../../changes/27.2-26B5101f-arm64e--27.2-26B5112a-arm64e/objc-AppKit.diff).

SkyLight's exported symbol names have **no additions or removals** in this update. Its binary UUID, some runtime type encodings, strings, and internal function names changed. An unchanged export list does not prove unchanged implementation behavior.

## Evidence and limits

Ghidra 12.1.4 through REA analyzed isolated old/new WindowManager copies. The archive retains binary UUIDs and hashes, 12 function dossiers, a canonical 13-record evidence bundle, and reusable analysis snapshots. Both native sessions were closed. No target library or live application was executed or attached for the Ghidra investigation.

The capture and static comparison do not establish live gesture behavior, performance, API compatibility, or an official release changelog. Introduction/removal statements are bounded to these captured builds. The detailed [Ghidra note](ghidra/FINDINGS.md) separates confirmed storage/iteration observations from unresolved external coding behavior.

The first live capture exposed a verification-model defect: FileProvider changed directory timestamps and visibility/tracking flags after publication while all 664 regular-file hashes, file timestamps, sizes, modes, and all 1,068 paths remained identical. The verifier now reports only that non-content metadata as exact provenance drift and preserves the original inventory. File and tree identity remain strict. [Diagnostic evidence](fileprovider-metadata-drift.json) records the changes; 35 fixture tests and an independent review checked the bounded correction.
