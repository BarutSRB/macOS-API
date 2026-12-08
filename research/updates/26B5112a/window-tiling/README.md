# Native Window menu tiling APIs

The Window → Move & Resize submenu uses private AppKit `NSWindow` actions that request native desktop tiling through `NSWMWindowCoordinator` and `WindowManagement.framework`. The archive already lists the underlying transaction API in private API catalog section 62 and a related Swift entry point in section 57. Full Screen Tile uses separate AppKit actions.

Follow-up [foreign-window live tests](foreign-probes/README.md) found that the tested external native requests returned without changing the fixture or TextEdit geometry, while owning-app native Fill and external AX controls worked. The declarations below establish API shape and menu wiring; they do not establish an external geometry replacement.

The static evidence below is for **macOS 27.2, build 26B5112a, arm64e**, investigated on 2026-10-16. The installed system matches the captured build. No existing application was attached to, and no window command was executed for this initial static investigation. Its owned helper loads AppKit and reads its own mapped selector strings and instructions; the separate live-test report records later window mutations and cleanup.

## Menu actions and positions

These are Objective-C selectors on `NSWindow`. Their runtime encoding is `v24@0:8@16`: a `void` action with one object argument, conventionally `id sender`. The numeric values are the unsigned position arguments passed by the compiled AppKit handlers to `requestTilingForWindow:tilingPosition:`. They are **not an established Swift enum memory representation**.

| Menu command | NSWindow action | Position |
| --- | --- | ---: |
| Top | `_zoomTop:` | 1 |
| Left | `_zoomLeft:` | 2 |
| Bottom | `_zoomBottom:` | 3 |
| Right | `_zoomRight:` | 4 |
| Center | `_zoomCenter:` | 5 |
| Fill | `_zoomFill:` | 6 |
| Return to Previous Size | `_zoomUntile:` | 7 |
| Top Left | `_zoomTopLeft:` | 8 |
| Top Right | `_zoomTopRight:` | 9 |
| Bottom Left | `_zoomBottomLeft:` | 10 |
| Bottom Right | `_zoomBottomRight:` | 11 |
| Left & Right | `_zoomLeftAndRight:` | 12 |
| Right & Left | `_zoomRightAndLeft:` | 13 |
| Top & Bottom | `_zoomTopAndBottom:` | 14 |
| Bottom & Top | `_zoomBottomAndTop:` | 15 |
| Quarters | `_zoomQuarters:` | 16 |

The title-to-action bindings are directly recorded in [menu construction results](menu-title-selector-results.json), with source assembly lines, instruction addresses, and label/selector addresses. The menu insertion stubs resolve to `_insertSystemItemWithTitle:action:keyEquivalent:atIndex:` and its related insertion methods, establishing the argument roles. The label key for the arrangement command is `Quarters_MenuItem`; the section heading uses `Quarters_Header`. `Move & Resize` has no action because it owns a submenu.

Declarations: [AppKit Objective-C capture](../../../../snapshots/27.2-26B5112a-arm64e/ObjC/AppKit.txt), lines 79670–79694. Machine instructions: [selected AppKit disassembly](AppKit-selected.asm.txt), individual `NSWindow-zoom*.asm.txt` files, [halves menu construction](NSAddMoveAndResizeByHalvesItems.asm.txt), [quarters menu construction](NSAddMoveAndResizeByQuartersItems.asm.txt), and [provenance](provenance.json). The owned-process readers and parser are retained as [selector reader](selector-resolve.m), [menu argument parser](menu-title-selector-parse.py), and [menu string reader](menu-title-selector-read.m).

`_zoomLeft:`, `_zoomRight:`, and `_zoomUntile:` contain a feature-gated fallback path; the position values above identify their native WindowManagement branch. The other listed actions dispatch directly through that coordinator path. The `_zoomFill:` action is distinct from the public `zoom:` action, and `_zoomCenter:` is distinct from public `center`.

## Native request path

The handlers load the `__sWindowCoordinator` global at unslid address `0x1ed8e1f30`, place the target window in `x2` and the position in `x3`, then branch to the selector stub at `0x19006e740`. Reading that stub in the owned helper resolves it to `requestTilingForWindow:tilingPosition:`. This establishes the call from the compiled handlers rather than inferring it from similar names.

The coordinator method at `0x18b05fc3c` obtains a window identifier, accepts positions 1 through 21, initializes `_WMRequestTilingPositionActionInfo`, and calls `performTransactionUsingBlock:`. Its block wraps that request using `+[WMWindowTransactionAction actionForRequestTilingPositionActionInfo:fences:]` and calls `addAction:` on the transaction.

| Unslid call target | Resolved selector |
| --- | --- |
| `0x19006e740` | `requestTilingForWindow:tilingPosition:` |
| `0x19005c570` | `initWithWindowID:tilingPosition:` |
| `0x190068d40` | `performTransactionUsingBlock:` |
| `0x19003faf0` | `actionForRequestTilingPositionActionInfo:fences:` |
| `0x19003ff90` | `addAction:` |

Sources: [coordinator disassembly](NSWMWindowCoordinator-requestTilingForWindow-tilingPosition.asm.txt), [transaction block disassembly](63-NSWMWindowCoordinator-requestTilingForWindow-tilingPosition-block-invoke.asm.txt), and [selector-resolution output](selector-resolve-results.txt). The class declaration is in [AppKit Objective-C capture](../../../../snapshots/27.2-26B5112a-arm64e/ObjC/AppKit.txt), line 78025. Transaction declarations are in [WindowManagement Objective-C capture](../../../../snapshots/27.2-26B5112a-arm64e/ObjC/WindowManagement.txt), lines 282 and 723–736.

This trace stops at transaction construction. It does not establish the final WindowServer geometry operation, entitlements for a third-party caller, or permission to control a foreign window through these APIs.

## Related Swift API already in the catalog

`WindowManager.framework` exports the following private Swift API shape:

```swift
WindowManager.WindowManager.synchronouslyTileWindow(
    WindowManager.WindowManagerTilingPositionRequest
) throws -> ()
```

The request initializer is `init(target:tilingPosition:)`. Targets include `.frontmostWindow` and `.window(UInt32)`. Position cases include all the screenshot modes, plus `rightQuarters` and four `ThreeUp` variants. The captured exports and Swift demangling establish these names and signatures; they do not establish that AppKit calls this Swift entry point. The AppKit menu path directly demonstrated here uses the Objective-C transaction route above.

Sources: [WindowManager exports](../../../../snapshots/27.2-26B5112a-arm64e/Symbols/WindowManager_exports.txt), lines 2153–2202 and 4616; [historical catalog section 57](../../../private-apis/privateapi.md), lines 837–862.

## Corrections to historical transaction declarations

The signatures in [historical catalog section 62](../../../private-apis/privateapi.md), lines 941–957, should not be copied for this build. Preserve the historical source and use the following build-specific corrections:

```objc
- (instancetype)initWithWindowID:(NSString *)windowID
                 tilingPosition:(NSUInteger)position;

- (instancetype)initWithTilingPosition:(NSInteger)position
                         untiledFrame:(CGRect)frame
                       normalizedSize:(double)size;
```

`_WMRequestTilingPositionActionInfo.windowID` is an `NSString *`, not a `uint32_t`. Its position is an unsigned 64-bit integer. `_WMRestoreTilingStateActionInfo.windowID` is also an `NSString *`. `_WMWindowTilingState.normalizedSize` is a scalar `double`, not `CGSize`, and its position is signed `NSInteger`. These types are recorded in the [WindowManagement Objective-C capture](../../../../snapshots/27.2-26B5112a-arm64e/ObjC/WindowManagement.txt), lines 728–736, 768–783, and 1199–1212. The string identifier on this transaction path must not be conflated with Swift `Target.window(UInt32)`.

## Full screen tiling and public APIs

Full Screen Tile uses `-[NSWindow _tileLeft:]` and `-[NSWindow _tileRight:]`, declared in the [AppKit capture](../../../../snapshots/27.2-26B5112a-arm64e/ObjC/AppKit.txt), lines 79459 and 79461. Their disassembly calls `_enterATUWithTileOnLeft:` with `true` or `false`, respectively, through selector stub `0x190013010`, unlike the desktop `_zoom*:` actions. The [resolved stub output](menu-stubs-results.txt) records its selector and raw instructions. `__NSWindowMenuPopulateFullScreenTileMenu` constructs the corresponding menu. [Apple documents desktop tiling and full screen tiling separately](https://support.apple.com/en-euro/guide/mac-help/mchl9674d0b0/27/mac/27).

No dedicated desktop half, quarter, arrangement, Fill, or restore action was declared in a focused search of the installed macOS 27.0 SDK AppKit public headers. Public `NSWindow.cascadingReferenceFrame`, available since macOS 15, supplies the untiled reference frame; it is not a tiling command. Public `NSWindowCollectionBehaviorFullScreenAllowsTiling` and `FullScreenDisallowsTiling`, available since macOS 10.11, govern full screen tile eligibility. See [Apple's AppKit session](https://developer.apple.com/videos/play/wwdc2024/10124/?time=211) and [cascadingReferenceFrame documentation](https://developer.apple.com/documentation/appkit/nswindow/cascadingreferenceframe).

## Capture history and evidence limits

The inspected action and menu-factory declarations and `requestTilingForWindow:tilingPosition:` have identical Objective-C type encodings in captures 26B5091g, 26B5101f, and 26B5112a. AppKit Objective-C declarations were not captured for 26A428. This establishes presence across those three captured builds, not an exact introduction date.

The captured AppKit SHA-256 is `30e9f1439992185225c46d7c335786087ff3ec66d592cbff33fc7f8417a8ef92`, UUID `3206139E-A0E3-3E2A-AD3F-C432C0554FD5`. REA `list_architectures` independently identifies the file as arm64e: Evidence `ev_d7225fff4fbaeb940d1a25cd4bf88066c6ec6a81b7b9e63b828afcb46505c95b` in [REA evidence](rea-evidence.json). REA native metadata Evidence `ev_82b9a5ade4bddc60190973b9e5b53eb7a159b254b1ee7274e1e118087728cf22` reports unsupported fixups and undecoded metadata; it does not support the action mapping.

REA Ghidra analysis exhausted Java heap while importing dependent shared-cache images. REA Mach-O inspection also rejected the extracted image's Objective-C stub alignment. Neither failed operation supplies decompilation evidence. The positive call-chain evidence above comes from Apple `otool` disassembly, the archived runtime declarations, and owned-process selector-stub reads, each identified separately from REA evidence.
