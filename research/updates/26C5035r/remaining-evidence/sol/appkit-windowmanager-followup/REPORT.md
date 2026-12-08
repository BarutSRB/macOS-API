# AppKit / WindowManager mechanism follow-up

Context: static comparison of **macOS 27.2, 26B123, arm64e** and **macOS 27.3, 26C5035r, arm64e**, using bounded Ghidra exports from retained capture binaries. Assembly controls the body interval; C is supporting evidence, and its recovered prototypes are not trusted. No live API calls, probes, app/window manipulation, settings or SIP changes occurred in this pass.

The inspected AppKit additions implement local window/view interactions and layout. They do not establish a new way to resize, move, hide or change Spaces for another app’s native windows. WindowManager implements real source-dependent touch/trackpad recognizer construction. The paired SkyLight entry wrappers and two direct rights helpers retain the same inspected flow; untraced callees and actual server effects remain unknown.

## Exact read coverage

[read-coverage.json](read-coverage.json) lists every actual read: **81 whole exported assembly intervals**, **two partial assembly ranges** (old/new preferences aggregate lines 350–435), plus individually listed full or partial C reads. Whole means the explicit selected source interval, not every callee. Only seven old AppKit bodies were read; all eleven old ASM outputs were mechanically compared byte-equal between the first old-only attempt and isolated import. No unlisted generated body is claimed as read. The failed new non-isolated import is not final evidence.

The two SkyLight rights-helper pairs match after only full address operands are normalized. Move/order additionally differ in data-address offsets; their visible flow was read directly. This does not prove semantic equivalence. SLSMoveWindow/OrderWindow C incorrectly continues into neighboring functions after a stack-check-fail call; only prefixes 1–140 / 1–47 count as deliberate supporting reads. Complete bounded ASM is authoritative.

## AppKit: actual mechanisms

**Popover layout.** The new positioning-mask setter stores an explicit mask and snapshots the rect and view bounds ([popover-mask], lines 5–32). The new rectangle setter honors that explicit setting; otherwise a rect equal to full bounds selects mask `0x12`, then saves reference geometry ([popover-set-new], 14–58). Positioning now checks the view/window relationship and passes reference rect, reference bounds, mask and current bounds through the autoresize helper ([popover-position-new], 40–80). The helper calls the existing `_NSViewAutoresizedFrame` calculation ([popover-autoresize], 12–25). The old setter/position path used a special flag to follow full bounds ([popover-set-old], 8–43; [popover-position-old], 40–62). This is local popover layout, not native foreign-window resize. The old one-instruction alignment-bounds body is a tail branch, not an empty method.

**Direct-touch exclusion and custom-button regions.** Getter/setter capability-check, then use the window auxiliary storage and its object at `+0x2d8`; the getter combines three predicate results, and the setter forwards the Boolean through three calls ([touch-get], 5–32; [touch-set], 5–30). Capability is once-cached, with three short-circuit selector checks in its initializer ([touch-capability], 1–18; [touch-capability-block], 5–23). This does not establish hardware support, entitlement policy or a SIP requirement. Custom standard-button touch-region accessors forward to the local frame object when it supports the selector ([button-get], 5–20; [button-set], 5–21).

**Anchored child windows.** Show stores the positioning view, anchors and resize flags, then attaches child relationships and observations ([anchor-show], 31–95). The rect is `parentOrigin + parentAnchor × parentSize − childAnchor × childSize`; bits `0x2` and `0x10` select the parent width/height for child dimensions ([anchor-formula], 25–48). Geometry change repositions or dismisses based on local view/window state ([anchor-geometry], 10–27). Dismiss removes observations, clears the view and detaches relationships ([anchor-dismiss], 21–46, 66–74). Parent-resign-key is a one-instruction tail branch. No foreign identifier or server authority is established.

**Stoplight eligibility and hit region.** Interactive-region calculation reads local geometry, rejects an empty rect, applies `-9.0` operands and edge-specific adjustments clamped to 0–10, then calls `_NSEdgeInsetsOutsetRect` ([stoplight-region], 15–36, 86–188). Should-receive checks recognizer/context, geometry and touch position ([stoplight-receive], 13–33, 64–82, 118–133). Should-begin checks context/type, local view/window availability and button indices 0,1,2 geometry ([stoplight-begin], 11–31, 60–153). Attach/detach callbacks operate on local view recognizer relationships; active reads local controller state. Unresolved message targets prevent broader eligibility claims.

**Stoplight controller/menu.** Actual Objective-C IMP wrappers slots 7,5,8,4,0,6,9 were read, in addition to Swift entry points. The main press helper clears state/highlights on cancellation paths, chooses among three button geometries, saves point/time/identity, computes deltas and updates highlights ([stoplight-press], 111–195, 218–260, 419–559, 740–766, 893–948). C diagnostic strings support the continuous-press interpretation. All 357 instructions of the show helper were read. Menu construction reads controller-held window/button state, replaces a callback and observes `NSThemeZoomWidgetMenuDidDismissNotification` ([stoplight-menu], 41–222). Second-hop callbacks are not all traced. These bodies implement local titlebar UI, not new cross-process window-control authority.

## WindowManager: source policy, preferences and surviving controller

The new source constructor truth table for `(touch,trackpad)` is `00 → nil(3)`, `01 → trackpad(1)`, `10 → touch(0)`, `11 → both(2)`; the old constructor used only the trackpad Boolean ([source-old], 1–3; [source-new], 1–9). New configurations store source and direction as separate bytes. Radial PPI computes `sqrt(widthPPI × heightPPI)` ([radial-ppi], 1–3).

The new helpers close the recognizer-selection gap. Expose source 1 calls `0x1d30f9994`, source 0 calls `0x1d30f9278`, and source 2 builds both and feeds both buffers to `0x1d8100be0` ([expose-construction], 96–180, 244). Desktop selects `0x1d31075d0` for trackpad, `0x1d3106e58` for touch, or constructs both and feeds the same composition routine ([desktop-construction], 94–178, 240). Both full bodies and C were read. Source policy is real; the composition operator is not yet identified as simultaneous/exclusive/racing, and thresholds/event adapters in the child recognizers remain untraced. This is gesture policy, not a foreign-window setter.

The aggregate constructor’s former three enable getters and stores are absent in the corresponding new section ([aggregate-old], 385–396; [aggregate-new], 386–399). Only aggregate lines 350–435 were inspected. This does not prove the features default off. Old feature-enabled and desktop enable methods perform feature/testing-preference logic. One-instruction old App Expose/Mission Control outputs are tail branches, not constant false results.

The distinct ExposeSystemGesturePreferencesController survives. Its default initializer in both builds passes class-name and `init()` data to a failure helper and executes `brk` ([expose-init-old], 1–12; [expose-init-new], 1–12). Survival does not establish a supported default constructor or a replacement for removed SystemGesturePreferencesController.

[Captured consumer identities/imports](sources/consumers/identities-and-imports.json), old lines 209–235 and new 1125–1137, preserve matching executable/inventory hashes. Thirteen old WindowManager.app imports are no longer observed in new framework exports: three enable getters, feature-enabled/three Feature symbols and six removed controller symbols. None of these exact thirteen names is in the new app’s imports. Apple’s consumer adapted; this is not an actual third-party dyld failure, and weak-import semantics were not checked.

## SkyLight and SIP-on practical use

Both SLSMoveWindow bodies ([move-old], 1–93; [move-new], 1–93) require a mapped-window result using SLSMainConnection; null returns `1000`. Both truncate x/y to integers, update cached origin, obtain the supplied connection port, and submit Mach message `0x7536`. This is an observed mapped-window gate, not proof of universal owner-only behavior without its callee/server policy. Cache updates and successful submissions do not establish another app’s native frame changed.

SLSOrderWindow remains a one-item SLSOrderWindowList wrapper ([order-old], 1–25; [order-new], 1–25). This shows no direct newly added bypass; server ordering/hide effects are not established by the wrapper.

Universal-owner access retains the same direct check: requested bit0 plus connection flag25 returns1; otherwise it intersects the request with the connection word at `+0x2e0` and tests bits3/4/6 ([universal-old], 1–13; [universal-new], 1–13). Window-rights checking retains `0x30007` mask validation and delegates each selected bit to __ConnectionHoldsSingleRightOnWindow ([rights-old], 7–33; [rights-new], 7–33). Provisioning of connection fields and transitive right policy were not read here. These are authorization checks; they do not prove disabling SIP is required.

Historical [26B123 resize evidence](sources/archive/research/updates/26B123/resize-capabilities/README.md), lines5,9,23–31,40,71, records SIP-on AX size changes affecting a separate target’s native frame/content/draw/CG geometry. Private shape/transaction/locked-bounds/broker candidates did not demonstrate equivalent native foreign resize. Historical [26B5112a visibility evidence](sources/archive/research/updates/26B5112a/single-window-visibility/README.md), lines3,9–13, records own-window orderOut success, external SLSOrderWindow error1000, no observed transaction order-out hide, and AXMinimized success. These are older tested-build outcomes, **not 26C5035r revalidation**. Nothing here establishes new native foreign resize or cross-process Spaces movement.

Remaining unknowns are the gesture composition operator/child tuning, unresolved Objective-C messages/callbacks, server move/order policy, and current-build live effects. No SIP-disabled classification follows from entitlement/ownership checks or no-op results.

[popover-mask]: <sources/out/26C5035r-AppKit-isolated/-_NSPopover_setPositioningRectAutoresizingMask__-18b0df958.asm>

[popover-set-new]: <sources/out/26C5035r-AppKit-isolated/-_NSPopover_setPositioningRect__-18a680244.asm>

[popover-position-new]: <sources/out/26C5035r-AppKit-isolated/__NSPopoverPositionOnScreen-18a67f138.asm>

[popover-autoresize]: <sources/out/26C5035r-AppKit-isolated/__NSPopoverAutoresizeRect-18b0f357c.asm>

[popover-set-old]: <sources/out/26B123-AppKit-isolated/-_NSPopover_setPositioningRect__-18a674ff8.asm>

[popover-position-old]: <sources/out/26B123-AppKit-isolated/__NSPopoverPositionOnScreen-18a673f44.asm>

[touch-get]: <sources/out/26C5035r-AppKit-isolated/-_NSWindow_NSWindowDisablesDirectTouchSystemGestures__disablesDirectTouchSy-18ad8b27c.asm>

[touch-set]: <sources/out/26C5035r-AppKit-isolated/-_NSWindow_NSWindowDisablesDirectTouchSystemGestures__setDisablesDirectTouc-18ad8b2fc.asm>

[touch-capability]: <sources/out/26C5035r-AppKit-isolated/__NSWindow_NSWindowDisablesDirectTouchSystemGestures_Private___windowsSuppo-18ad8b380.asm>

[touch-capability-block]: <sources/out/26C5035r-AppKit-isolated/direct-touch-capability-block.asm>

[button-get]: <sources/out/26C5035r-AppKit-isolated/-_NSWindow_hasCustomStandardWindowButtonTouchRegions_-18ad87034.asm>

[button-set]: <sources/out/26C5035r-AppKit-isolated/-_NSWindow_setHasCustomStandardWindowButtonTouchRegions__-18ad87090.asm>

[anchor-show]: <sources/out/26C5035r-AppKit-isolated/-_NSAnchoredChildWindow_showRelativeToView_childAnchor_parentAnchor_resizeO-18ab58798.asm>

[anchor-formula]: <sources/out/26C5035r-AppKit-isolated/-_NSAnchoredChildWindow__anchoredRectRelativeToPositioningViewWithChildSize-18ab58bac.asm>

[anchor-geometry]: <sources/out/26C5035r-AppKit-isolated/-_NSAnchoredChildWindow__positioningViewDidChangeGeometryInWindow__-18ab58a48.asm>

[anchor-dismiss]: <sources/out/26C5035r-AppKit-isolated/-_NSAnchoredChildWindow__dismissManagedChildWindow_-18ab58ce8.asm>

[stoplight-region]: <sources/out/26C5035r-AppKit-isolated/__sSo26NSStoplightZoomInteractionC6AppKitE17interactiveRegion2inSo6CGRectVS-18b52ac7c.asm>

[stoplight-receive]: <sources/out/26C5035r-AppKit-isolated/__sSo26NSStoplightZoomInteractionC6AppKitE17gestureRecognizer_13shouldRecei-18b52badc.asm>

[stoplight-begin]: <sources/out/26C5035r-AppKit-isolated/__sSo26NSStoplightZoomInteractionC6AppKitE28gestureRecognizerShouldBeginySb-18b52bd74.asm>

[stoplight-press]: <sources/out/26C5035r-AppKit-isolated/__s6AppKit27NSStoplightZoomUIControllerCfD_anon7-18b4ea4dc.asm>

[stoplight-menu]: <sources/out/26C5035r-AppKit-isolated/__s6AppKit27NSStoplightZoomUIControllerCfD_anon22-18b4ed5c8.asm>

[source-old]: <sources/out/26B123-WindowManager-isolated/gesture-source-constructor.asm>

[source-new]: <sources/out/26C5035r-WindowManager-isolated/gesture-source-constructor.asm>

[radial-ppi]: <sources/out/26C5035r-WindowManager-isolated/radial-points-per-inch.asm>

[expose-construction]: <sources/open-ends/26C5035r-WindowManager/expose-recognizer-construction.asm>

[desktop-construction]: <sources/open-ends/26C5035r-WindowManager/desktop-recognizer-construction.asm>

[aggregate-old]: <sources/out/26B123-WindowManager-isolated/preferences-aggregate.asm>

[aggregate-new]: <sources/out/26C5035r-WindowManager-isolated/preferences-aggregate.asm>

[expose-init-old]: <sources/out/26B123-WindowManager-isolated/expose-controller-initializer.asm>

[expose-init-new]: <sources/out/26C5035r-WindowManager-isolated/expose-controller-initializer.asm>

[move-old]: <sources/open-ends/26B123-SkyLight/_SLSMoveWindow-1829a7208.asm>

[move-new]: <sources/open-ends/26C5035r-SkyLight/_SLSMoveWindow-1829ca3b4.asm>

[order-old]: <sources/open-ends/26B123-SkyLight/_SLSOrderWindow-1829a77f4.asm>

[order-new]: <sources/open-ends/26C5035r-SkyLight/_SLSOrderWindow-1829ca9a0.asm>

[universal-old]: <sources/open-ends/26B123-SkyLight/__ConnectionCheckUniversalOwnerAccess-182865588.asm>

[universal-new]: <sources/open-ends/26C5035r-SkyLight/__ConnectionCheckUniversalOwnerAccess-1828862b8.asm>

[rights-old]: <sources/open-ends/26B123-SkyLight/__ConnectionHoldsRightsOnWindow-1828655bc.asm>

[rights-new]: <sources/open-ends/26C5035r-SkyLight/__ConnectionHoldsRightsOnWindow-1828862ec.asm>
