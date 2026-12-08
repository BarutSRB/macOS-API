# Independent Codex review: AppKit direct-touch resizing

Reviewed report SHA-256: `714d4ab8b9a3ea563bc72666453ba667ec3407ac79bf32c073aceca6e13ea8ef`

Reviewed curated finding SHA-256: `a52819c9c9a17c6619d46dbb8322407bb3d86d2dca323154c7411bc96d1464d5`

Verdict: accepted. No confirmed actionable error in the final bounded conclusions.

## Independent checks

- Read the current OmniWM AX write path: ordinary and animation frame application reaches per-app work and individual `AXUIElementSetAttributeValue` calls. The size and position attributes are separate calls. Local batching does not establish an OS batch native-size setter.
- Read the captured current AppKit gesture/change-handler assembly. The changed handler retains its NSWindow receiver, computes a rectangle and sends the frame setter at `0x18b0312ac` with display enabled.
- Independently decoded current shared-cache selector stubs from raw on-disk bytes, including `0x190077bb0` as `setFrame:display:`, `0x1900288d0` as `_resizeChangedForDirectTouch:locationInWindow:incrementalDelta:modifierFlags:`, `0x190028a80` as `_resizeWithGestureRecognizer:`, `0x190015400` as `_frame:resizedFromEdge:withDelta:withEvent:withState:`, and `0x190006580` as the resize-begin method.
- Read the current NSWindow Accessibility size callback. The ordinary branch at `0x18ad78fb0` reaches the same `setFrame:display:` stub with the owning NSWindow. The animation branch also sends that selector, using an animator receiver. The full-screen route is explicitly excluded from the common-setter conclusion.
- Checked the public SDK declaration of `setFrame:display:` and the final report against the raw selector-resolution record, source hashes and nine-function comparison.

## Conclusions and limits upheld

Touch bypasses the external AX request at the inspected application step, but the ordinary AppKit AX callback converges on the same native public frame setter. No separate faster content-resize engine, quantitative latency advantage, ordinary-caller foreign-window authority or batch resize was demonstrated. App-local object ownership prevents treating the local selector as a direct replacement for OmniWM's foreign AX element. The final report distinguishes static evidence from previous controlled probes and does not promote private visibility to a SIP-disable requirement.

The report correctly omits `_setLiveResizedFrame:animated:` from the proven changed-state chain; that separate convenience wrapper was a tempting incorrect intermediate before actual selector resolution. Nine normalized token lists match across 26B118 and 26B123, but unresolved references prevent a semantic-identity or subsystem-wide no-change claim. The report makes no new current-build Mach transport claim and no physical-touch or end-to-end speed measurement claim.

Review was read-only apart from this record. No product code, live input, helpers, builds or private resize probes were run. No Claude retry was used.
