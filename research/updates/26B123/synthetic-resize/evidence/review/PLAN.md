# Independent review plan: external synthetic resize

Scope: temporary ordinary external controller, disposable AppKit target and sentinel only. No product edits, input to user apps, global HID/session posting, permissions/default changes or custom target event-to-resize handler.

## Capability before timing

1. Preserve existing separate PIDs and exact target/sentinel window IDs; check owner PID for all independent CG descriptions. Keep normal NSApplication/NSWindow event handling. Instrumentation may log and forward to super; it must not implement a synthetic-event resize shortcut.
2. First use process-targeted public mouse down/drag/up at the target's right edge for width-only grow/shrink. CG mouse construction uses global top-left coordinates. PID/window metadata fields request routing; they do not prove that routing happened.
3. Mark each operation with source-user-data sequence and matching mouse event number. Record actual receiving window number, type and local/global location plus native frame-setter/draw observations. This distinguishes dropped events, wrong hit testing, wrong coordinates and accepted native geometry.
4. Post the bounded complete down/drag/up sequence without waiting for a fixture main-queue command between its events. AppKit may enter a nested tracking run loop. Probe verification/quit must not assume dispatch_sync-to-main is serviced until the gesture finishes. Always deliver the owned target's mouse-up on the capability path.
5. If the CG-created route has a concrete delivery/window-coordinate failure, try the distinct public NSEvent mouse constructor with the actual window number, convert to CGEvent, and post to PID. Record the resulting receiver coordinates instead of assuming conversion semantics. Do not forge undocumented payloads or silently switch to global posting.
6. Record global cursor position and frontmost PID before/after capability trials. Process-targeted dispatch is expected to avoid cursor movement, but activation/keying behavior must be measured rather than assumed. Preserve any such behavior as a cost/restriction of the candidate.
7. Require actual requested native frame, content frame/bounds, drawn bounds and independent WindowServer dimensions/origin, plus unchanged sentinel, before admitting a successful case or timed sample. A void post return, event log, callback or visually scaled compositor region is not geometry completion.

## Timing boundaries

- Report event posting duration separately; asynchronous posting is not completed resize latency.
- Compare external sender start to actual native/content/draw completion, with common instrumentation for AX and synthetic routes. Keep independent WindowServer publication time separate where possible.
- After equivalent capability succeeds, compare full gesture setup/update/end separately from steady updates within one accepted interaction. Do not charge begin/end per continuous update, and do not compare an owner-only handler timer with an external AX request as an OmniWM speedup.
- Use balanced route order, exact sample counts and retained raw results. Timing deadlines bound failure; no sleeps or timeout treated as success.
- A lightweight fixture is not a browser or input-to-pixel benchmark. No foreign batch geometry claim follows from a one-window synthetic interaction.

## Stop boundary and alternatives

A bounded input variant failing must retain delivery and geometry facts; it does not prove all synthetic input impossible or SIP-disabled operation required. Direct-touch construction/payload is investigated separately. Owner-local setters require an app-local receiver; event posting is a distinct candidate transport. AppleEvents bounds commands require app scripting support and permissions; OS tiling/menu commands provide discrete geometry. Neither is a general arbitrary-frame replacement without additional concrete evidence.

Evidence inspected: prior temporary benchmark source and current public SDK CoreGraphics CGEvent.h/CGEventTypes.h. These SDK declarations establish creation/posting interfaces, not runtime resizing behavior. No runtime event, build, global setting or product mutation was performed for this review plan.
