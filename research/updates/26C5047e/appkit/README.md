# AppKit additions: practical behavior and OmniWM applicability

Question: can the new touch, display-touch, idle-detection and document-alert machinery actually be used, what does it do, and does it help OmniWM?

Context: macOS **27.3 build 26C5047e**, captured **arm64e** AppKit image; live helper executables **arm64**, SIP enabled, Xcode 27.0 / clang 21.0.0. The exact live identity is [recorded here](evidence/live-context.txt), lines 1–11. This is a continuation of the [update comparison](../README.md), not a new capture. Source/copy SHA-256 matches the snapshot inventory: [identity](evidence/identity.json). Original captures and OmniWM source were not edited. Probes created and closed only their own offscreen helper window/popover, without activating over the user's app, granting permissions, injecting global events or operating other applications.

## Assessment

| Mechanism | Confirmed function | Can OmniWM use it? | Practical value now |
|---|---|---|---|
| `_NSPassiveTouchDownGestureRecognizer` | Observe direct screen touch-down in a local AppKit window without claiming other recognizers' gestures; notify an activity handler | It exists and is installed by the working alert controller. Ordinary ObjC `initWithTarget:action:` deliberately traps; the valid constructor is internal Swift machinery | Does not supply global trackpad swipes or foreign-window resize access. Both installed displays report no touch support |
| `WindowGestureInstaller` | Install provider-created recognizers on a set of local windows' border views; remove them as windows change or installer invalidates | Internal Swift provider-closure object, no ObjC constructor methods | Convenience plumbing for local UI, no new WM operation |
| `NSCGSDisplay.supportsTouch` | Return cached display-description Boolean `DisplaySupportsTouch` | Ordinary helper can construct with `initWithDisplayID:flipOffset:` and read it | Capability information only. Both actual screens return false; reading it enables nothing |
| `_NSIdleUserDetectionInteraction` | Track local activity for the attached view's window and additional windows using an event monitor, timer and passive touch recognizers; notify a state handler | Working creation path exists through the new alert controller; independent ObjC `init` traps and custom initialization requires unexported Swift ABI | Useful local UI policy; no system-wide idle/gesture/window-management service. OmniWM already has public event-monitor based panel dismissal |
| `NSDocumentNonModalAlertPopoverController` | Show an `NSError` in a nonmodal anchored popover, wire local activity monitoring and delayed dismissal | **Yes, observed working in an ordinary SIP-enabled helper** via its designated ObjC initializer and `showError:...` selector | Could present errors in OmniWM's own interface, but creates private UI machinery rather than improving tiling, AX or frame latency; public NSPopover already covers own-interface presentation |

None of these classes appears in the installed AppKit 27.0 SDK's Headers or Modules: [bounded SDK search](evidence/sdk-api-search.json). That is absence from this SDK surface, not proof about every future SDK or an exact introduction date. Internal class spelling, unavailable ordinary initializers and hidden Swift construction make them private implementation dependencies; successful runtime use does not make them public APIs. No SIP-disable requirement was found or inferred.

## Direct touch is distinct from trackpad input

The real creation helper at `0x18b27474c` sets `setAllowedTouchTypes:` to **1**: [Ghidra assembly](evidence/followup/g029.asm), lines 43–48, and [resolved selector stub](evidence/resolved-followup-stubs.txt), lines 79–81. The preserved [SDK excerpt](evidence/sdk-context.json), `NSTouch.h` source lines 29–38, defines mask 1 as direct finger-on-screen touches and mask 2 as indirect touches. Therefore the configured recognizer is **not a new ordinary trackpad swipe source**.

A real recognizer created by the alert appeared on the fixture window's `_borderView`, with `allowedTouchTypes=1`: [live output](evidence/probe-idle-key-context.txt), lines 14–18. Its name is `_NSPassiveTouchDownGestureRecognizer`.

The recognizer's methods `canPreventGestureRecognizer:` and `canBePreventedByGestureRecognizer:` return false; both failure-dependency acceptance methods also return false, while `_shouldRecognizeDespiteExclusiveView` and `acceptsFirstTouch:event:` return true. Exact two-instruction bodies: [prevent](evidence/out/f037.asm), [be-prevented](evidence/out/f038.asm), [failure requirement](evidence/out/f041.asm), [failure dependent](evidence/out/f042.asm), [exclusive-view](evidence/out/f043.asm), [first-touch](evidence/out/f044.asm), lines 1–2 of each.

`touchesBeganWithEvent:` calls super, checks recognizer state, passes 5 to `setState:` when appropriate, then calls its stored handler. [Bounded assembly](evidence/out/f033.asm), lines 1 onward; state/setState selector resolution is [retained](evidence/stub-check.txt), lines 13–18. This intentionally observes activity without becoming a normal successful drag recognizer. A direct method call on the installed own recognizer with a fixture event reached the activity handler and changed idle from 1 to 0: [controlled callback output](evidence/probe-touch-callback.txt), lines 19–23. The final getter returned state 0 after cleanup, so the intermediate setState(5) is not represented as the final runtime state.

That callback exercise **was not a physical touchscreen delivery test**. The host has no observed touch-capable display. No claim is made that these APIs can manufacture direct-touch hardware input or process global trackpad input.

`WindowGestureInstaller` holds windows-provider and recognizer-provider closures, a tracked installation collection and an invalidated bit (live metadata [runtime-methods.txt](evidence/runtime-methods.txt), matching `AppKit.WindowGestureInstaller`). Its install body obtains each NSWindow's `_borderView` and calls `addGestureRecognizer:`: [assembly](evidence/followup/g045.asm), lines 130–154; corresponding selectors [resolved from the live shared cache](evidence/resolved-followup-stubs.txt), lines 4–6 and 25–27. Invalidation removes tracked recognizers through `removeGestureRecognizer:` and clears state: [invalidation assembly](evidence/followup/g046.asm) and [selector evidence](evidence/resolved-followup-stubs.txt), lines 70–75. This works on in-process NSWindow/NSView objects, not another application's windows.

## What supportsTouch reports

`-[NSCGSDisplay supportsTouch]` is a three-instruction getter of object byte offset 9: [assembly](evidence/out/f003.asm), lines 1–3.

The initializer reads an object from its display-description dictionary using the constant at `0x1e28f2958`, checks its type, obtains `boolValue`, and stores it at offset 9: [initializer assembly](evidence/out/f000.asm), lines 472–498. The own-process helper read that CFString constant as **DisplaySupportsTouch**, constructed the display objects through the actual initializer and queried the getter. On this Mac:

- Display 4, **VG27A**: `supportsTouch=0`.
- Display 5, **INSIGNIA-TV**: `supportsTouch=0`.

[Live results](evidence/probe-window-facts.txt), lines 1–3; [probe source](evidence/probe-window-facts.m). No setter, permission bypass or capability enabling was involved. This may be useful as future UI input-capability metadata, but it offers no new tiling/resize operation on these displays.

## Idle detection and the document-error consumer

The idle interaction is attached through private NSView `_addInteraction:` and detached through `_removeInteraction:`; the non-underscored selectors do not exist in the helper. [Resolved selectors](evidence/resolved-followup-stubs.txt), lines 1–3 and 13–15; [live selector results](evidence/probe-idle-key-context.txt), lines 23–25.

Its attached lifecycle installs a **local** `NSEvent` monitor and a main-runloop timer, then constructs the window gesture installer: [setup assembly](evidence/out/f021.asm), lines 1 onward. Selector resolution confirms `addLocalMonitorForEventsMatchingMask:handler:`, `addTimer:forMode:` and `mainRunLoop`: [resolved-stubs.txt](evidence/resolved-stubs.txt), matching target records. Incoming events are checked against the attached view's window or explicitly stored additional windows before the activity state is updated: [callback](evidence/out/f051.asm) and [window predicate](evidence/out/f019.asm), complete source intervals. Detach/window removal invalidates timer, removes the monitor and invalidates gesture installation: [teardown](evidence/out/f022.asm) and [window-change handler](evidence/followup/g030.asm).

The document-alert setup creates it with **5.0 seconds**, event mask **0x0bc014ca**, a state-change closure at `0x18b6073e4`, and a document-window provider. [Alert setup assembly](evidence/alert/h011.asm), lines 69–105, and [live fields](evidence/probe-idle-key-context.txt), lines 9–13. Generalizing this into a global idle API would be incorrect.

The state callback does **nothing for idle=true**. For a transition to active/non-idle, it schedules a runloop timer for approximately 5 seconds later. [Callback branch](evidence/alert/h015.asm), lines 1–3; [callback pseudocode](evidence/alert/h015.c), state test and `dVar8 + 5.0`. When the delayed callback runs, it checks that the same popover is still current. If the supplied document window is key and the popover is still shown, it calls `close`; otherwise it recreates the idle detection context. [Delayed body](evidence/alert/h016.asm), entire source interval; `isKeyWindow`, `isShown` and `close` selector records are in [resolved-followup-stubs.txt](evidence/resolved-followup-stubs.txt).

This resolves an earlier ambiguity: **the feature is not simply “hide after five seconds of inactivity.”** In this consumer, local activity following idle initiates delayed dismissal, with a document-key-window check. The code avoids treating the document error as a system-wide timeout or external-window action.

## Live creation and use, with limits

The actual valid creation/use sequence, all on the helper's main thread, was:

1. Resolve `NSDocumentNonModalAlertPopoverController` with `NSClassFromString`.
2. Allocate and call `initWithAnchorView:documentWindowProvider:`, supplying an own NSView and a block returning its own NSWindow.
3. Optionally install `didShowHandler` and `didCloseHandler` blocks.
4. Call `showError:relativeToRect:ofView:preferredEdge:ignoringRecentEvents:` with an NSError and an anchor rect in that view.
5. Keep controller/window/view alive for the presentation, then close and release own UI.

The exact ABI casts for this Objective-C surface are preserved in [fixture source](evidence/probe-window-facts.m). The default `init` for the alert and idle detector, and `initWithTarget:action:` for the passive recognizer, are unavailable Swift initializers that deliberately trap: [alert init](evidence/out/f061.asm), [idle init](evidence/out/f029.asm), [recognizer init](evidence/out/f045.asm). Those defaults were inspected, not deliberately executed. Their traps do not negate the working designated alert creation path.

Results:

- Merely constructing the controller does not immediately create its popover or idle detector. The subsequent `showError:...` call did create them and invoke `didShowHandler`: [output](evidence/probe-idle-key-context.txt), lines 4–13.
- With no local activity, the alert stayed open for the full 8-second observation deadline: [idle-only run](evidence/probe-with-popover.txt), result line. Deadline expiration is recorded as no-close, not successful completion.
- A synthetic dragged NSEvent delivered **only through this helper's NSApplication** changed the real detector from idle=1 to idle=0: [ordinary-background own-window run](evidence/probe-idle-event.txt), `IDLE_AFTER_OWN_EVENT`. Because that helper window was not actually key, the popover remained open through the 8-second deadline. No existing foreground app was activated/deactivated.
- To test the positive key-context branch without activating the helper over the user's application, a **fixture-only NSWindow subclass overrides `isKeyWindow` to return YES**. With the same local event, the real popover closed and invoked `didCloseHandler` after 5.565 seconds: [key-context result](evidence/probe-idle-key-context.txt), lines 19–22. The actual foreground/key-window transition was not tested. This is a branch/control test, not a latency benchmark.
- The installed passive recognizer's direct method callback was also exercised with an owned event, yielding idle=0 and a delayed close. This tests the handler path, not physical direct-touch delivery: [callback run](evidence/probe-touch-callback.txt).

No ordinary code-signing entitlement or disabled SIP was needed to create/display these in-process objects in this helper. That result does not establish supported public API status, future ABI stability or foreign-window access.

## OmniWM implications

The new mechanism presents errors in **the caller's own AppKit UI**. It does not expose foreign-window movement, resizing, focus control or workspace switching. It therefore does not replace OmniWM's AX/SkyLight platform boundary or remove its cost.

OmniWM already has `PanelDismissalMonitor` using local and global NSEvent monitors, explicit window exemptions, Escape handling and screen-change handling: [current source](../../../../../OmniWM/OmniWM/Sources/OmniWM/UI/Shared/NonactivatingPanel.swift), lines 18–85; `ShellPopout` uses it at its presentation lifecycle. This new AppKit local idle helper would not replace the global/outside-click portions and would add private Swift/view-interaction dependencies. For a concrete future own-UI error popover, the tested private controller could be used with the recipe above, but public NSPopover plus an explicit small dismissal policy provides the same relevant integration boundary without this private constructor/lifecycle dependency. No new behavior requirement has been established that justifies changing OmniWM now.

The fixture's actual popover window was `NSKVONotifying__NSPopoverWindow`, level 0, style mask 0. Its direct own NSAccessibility methods returned role **AXPopover**, subrole nil; close button nonnil, miniaturize/zoom buttons nil: [window-facts output](evidence/probe-window-facts.txt), `POPOVER_WINDOW` line. These are own in-process accessibility method values, not remote AX-server revalidation. Current OmniWM [WindowEligibilityPolicy](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Rules/WindowEligibilityPolicy.swift), lines 94–108 and 140–147, requires role/subrole evidence and the AXWindow role for normal automatic-root admission. This fixture does not match that automatic standard-window route. No actual OmniWM admission regression was reproduced or asserted.

## Evidence quality and bounded remaining limits

Ghidra 12.2 / OpenJDK 25 used scratch copies. The first import exhausted its heap while Ghidra tried traversing the installed shared cache for dependencies; [failure log](evidence/ghidra.log) is preserved. The successful import disabled dependency traversal and reexports (`-loader-libraryLoadDepth 0 -loader-loadLibraries false -loader-linkExistingProjectLibraries false -loader-reexport false`) with 4 GiB heap and `-noanalysis`, then explicitly decoded selected source intervals. [Successful import log](evidence/ghidra-local.log); [follow-up](evidence/ghidra-followup.log); [alert extraction](evidence/ghidra-alert.log).

All **162 exported intervals** (some overlapping by deliberate repeated selection) exactly cover their recorded symbol/LC_FUNCTION_STARTS intervals with zero undecoded instructions: [boundary check](evidence/boundaries.json). Selection tables are [initial](evidence/selection.json), [helper follow-up](evidence/followup.json) and [alert helpers](evidence/alert.json). These are not 162 independently validated behavioral claims. Decompiled C has explicit bad-flow, Swift ABI, shared-tail and omitted-external-memory warnings; source-bounded assembly plus live controlled results support the conclusions.

Read-only stub decoding in the helper uses its own AppKit shared-cache slide, reads the stub instructions and selector strings with `mach_vm_read_overwrite`, and does not invoke the selected stub: [decoder](evidence/stubs.m), [initial selectors](evidence/resolved-stubs.txt) and [follow-up selectors](evidence/resolved-followup-stubs.txt). This resolved Objective-C calls that are outside the extracted AppKit image.

Practical limits are explicit: no touch-capable display was present, so real direct-touch delivery remains untested; no actual foreground-app/key-window activation was requested or performed; the tested private creation path is the alert controller's designated ObjC surface, not a fabricated public Swift initializer. Those limits do not leave the current OmniWM assessment open: these are usable **own-interface** helpers, with no identified benefit to its global tiling/input path on this hardware.
