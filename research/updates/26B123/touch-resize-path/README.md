# Direct-touch resizing and OmniWM's AX path on 26B123

**Touch resizing exists, and its inspected AppKit gesture path does not issue OmniWM's public AX size request. It calls the owning app's public `NSWindow.setFrame:display:`. The ordinary AppKit AX size callback reaches that same native setter after the external AX request.** This establishes a transport/ownership difference, not a measured faster resizing engine or a replacement foreign-window API for OmniWM.

## Context and scope

Static analysis of captured macOS **27.2 build 26B123, arm64e AppKit**, SHA-256 `39e36d14738a611dc68284337d738063907cb4d92722a0508eed6474bfa82937`. Current on-disk shared-cache selector bytes were read with the host build verified as 26B123 and its cache map verified byte-equal to the captured map. [Resolver and exact read ranges](evidence/root/resolve-selectors.py), [raw bytes, mapping identities and resolved strings](evidence/root/resolved-selectors.json). This follow-up ran no gesture injection, touch hardware test, resize call, helper, build or benchmark. Capture-host SIP was enabled; static inspection does not test an API's SIP requirement.

Apple's [October 28 announcement](https://www.apple.com/newsroom/2026/10/apple-unveils-groundbreaking-macbook-pro-with-proled-xdr-display/) confirms Touch on the new MacBook Pro, with window fill and tiling gestures. The earlier investigation's touch-region slice was incomplete for the question of how finger resizing changes real window geometry. It should not be read as evidence that macOS has no touch resize path. That accepted report and its experiments remain intact.

## Actual input to geometry path

1. `NSThemeFrame.setUpGestureRecognizers`, **0x18acad510**, creates pan recognizers targeted at `handlePanGesture:`. The touch recognizer gets `setDirectTouch:YES` and `setAllowedTouchTypes:1`. The resize hit-test delegate calls `_resizeDirectionForMouseLocation:forTouch:` with `forTouch=YES`. [Setup assembly](evidence/agent/NSThemeFrame-setUpGestureRecognizers.asm.txt), [routing assembly](evidence/agent/NSThemeFrame-gesture-routing.asm.txt).
2. `NSThemeFrame.handlePanGesture:`, **0x18acade9c**, checks `_isResizable`, obtains its own window and sends `_resizeWithGestureRecognizer:`. That window method, **0x18b031740**, reads `isDirectTouch` and recognizer state. Begin calls `_beginResizeWithDirection:locationInWindow:forDirectTouch:`; changed state tail-dispatches `_resizeChangedForDirectTouch:locationInWindow:incrementalDelta:modifierFlags:` at **0x18b031a2c**; end/cancel goes to `_endResizeForDirectTouch:`. [Gesture method assembly](evidence/agent/resizeWithGestureRecognizer.asm.txt).
3. The changed handler, **0x18b030f78**, computes the proposed rectangle through `_frame:resizedFromEdge:withDelta:withEvent:withState:` at **0x18b031258**. When the frame differs, it sends **`setFrame:display:` to its own NSWindow at 0x18b0312ac, with display=YES**. This is the actual frame-changing call, beyond the previously inspected hit regions. [Changed-handler assembly](evidence/agent/resizeChangedForDirectTouch.asm.txt).

External shared-cache call labels emitted by llvm-objdump on the extracted AppKit image are misleading nearest-symbol labels. The selector names above come from decoding the actual current stub's ADRP+ADD x1 string address, retained with raw bytes. In particular, **0x190077bb0 is `setFrame:display:`**, not `_setLiveResizedFrame:animated:`; **0x1900408b0 is movement sampling**, not a frame setter. The separate 12-byte live-resize convenience wrapper is not on the established changed-state edge. [Detailed analysis](evidence/agent/FINDINGS.md), [public SDK declaration](evidence/root/public-header-evidence.txt).

## Comparison with OmniWM and the target's AX handler

OmniWM still calls `AXUIElementSetAttributeValue(window.element, kAXSizeAttribute, sizeValue)` at line **155** of the [retained source](../resize-capabilities/evidence/sol/current-source/AXWindowService+FrameWrites.swift). Position is a separate AX write at line 165. Its batches schedule and loop individual writes per app; they are not an OS batch-size setter. All seven relevant source files remain byte-equal to the preceding frozen evidence at HEAD `ea87db9d32e4ed64ba3b4cb2fca1d2055c44fc6c`. [Source recheck](evidence/root/source-recheck.json).

In current AppKit, `-[NSWindow(NSWindowAccessibility) accessibilitySetSizeAttribute:]`, **0x18ad78db4–0x18ad7903c**, extracts the requested size, calculates a frame and, on its ordinary non-full-screen path, tail-calls **the same `setFrame:display:` stub at 0x18ad78fb0** with the owning NSWindow and display=YES. Another branch uses an animator receiver and sends that same selector at 0x18ad79000. Its full-screen branch instead calls `performTileResizeToFit:acceptIncorrectSize:` and was not traced further. [AX callback assembly](evidence/root/accessibilitySetSizeAttribute.asm.txt).

| Route | Geometry-changing application step | Difference established here |
| --- | --- | --- |
| AppKit touch resize | Own-window `setFrame:display:` after gesture/frame calculation | No external AX size request on the inspected gesture edge. |
| OmniWM AX resize into an ordinary AppKit window | External AX size request; target's AppKit AX handler reaches `setFrame:display:` | Adds the external AX request and target attribute handling before native resizing. |

This traces selected current implementations; it is not a runtime observation of every physical touch, every AX dispatch layer, every full-screen operation or other toolkit. Other app/toolkit implementations may differ.

## Performance and practical access

The owner-local touch path avoids the external AX request by construction. That is a concrete reduction in transport work at this boundary. Both paths still require native app layout/drawing and WindowServer work; this static evidence does not quantify end-to-end latency or prove a speedup.

`NSWindow.setFrame:display:` is already public, but its receiver is an in-process object owned by the app. OmniWM cannot turn a foreign window ID or AX element into that app's NSWindow pointer by calling this selector locally. The inspected touch methods accept a local window/recognizer, not a foreign-window rectangle list. **No reusable foreign-window batch resize or ordinary-caller shortcut was established.** The earlier controlled SIP-enabled shape/bounds tests remain relevant only to those tested candidates; they do not prove this touch feature is absent or universally blocked by SIP.

Keep the current public AX resizing path for foreign content. No product change or new timing claim is justified by this trace. Making the native setter externally callable would require a separately established app-cooperation or authorized system transport; neither was demonstrated here. No API is marked SIP-restricted from this static result.

## Comparison and independent review

All nine selected gesture/setup/begin/change/end function token lists match between retained **26B118 and 26B123**. Eight have raw instruction differences; unresolved external identities remain. This is a bounded normalized-instruction observation, not proof of semantic identity, no system touch changes, or an API arrival date. [Reproducible comparison](evidence/agent/compare-AppKit-touch-functions.py), [comparison results](evidence/agent/AppKit-touch-function-comparison.json).

An independent Codex reviewer separately read OmniWM's current write path, decoded the decisive raw cache stubs, and checked both AppKit handlers. Review specifically corrected the tempting but wrong `_setLiveResizedFrame:` intermediate and kept timing, owner access and full-screen limits explicit. The final review record is alongside this report. Claude was not retried; the user's independent-review choice remains in force.
