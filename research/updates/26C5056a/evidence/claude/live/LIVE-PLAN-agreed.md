# Speed question and live-check plan (2026-12-03, revision 2)

## User's words, verbatim

> What is the purpose of this, does TCC use some faster channel than AX API for better responsivneess and latency? [pasted: the "main change" bullets] What about this does it make stuff faster than AX API? There's also a new "unlimited" permission level, and the Accessibility server briefly remembers recent "not allowed" answers. After this I want you to check live whether OmniWM's synthetic clicks actually trigger the new activity indicator

## Part 1: answer, with SOL's round-014 positions adopted

1. **Purpose (SOL agrees).** SkyLight can report eligible posted input to TCC for privacy transparency: poster X used post-event access on recipient Y, as `kTCCServicePostEvent`. The specific on-screen result is unverified.
2. **TCC is not a control channel (SOL's amendment adopted).** The notification happens during routing, including from quarantine admission, so delivery need not have completed. CoreGraphics input still goes through WindowServer. The static evidence establishes neither a TCC control channel nor any latency comparison with AX.
3. **Added work (SOL agrees; "marginally" dropped).** The eligible path adds token and tag writes, a permission-level lookup and a notification call. Net latency and its magnitude are unmeasured.
4. **Level 4 (SOL agrees).** `audit_token_is_unlimited` accepts a token whose pid is 0 or WindowServer's own pid; the pidversion result is unused. It is not a grant an app can hold. An ordinary process is level 2 if it holds the broad posting right. A Boolean preflight alone does not establish that level.
5. **Accessibility negative cache (SOL's amendment adopted).** A cache hit can skip a repeated broad authorization check that previously returned zero, and the per-target authorization still follows. A broadly authorized OmniWM cannot benefit from a hit, and the new lookup can precede its broad check. Latency is unmeasured.
6. **Bottom line (SOL agrees, narrowed in round 016).** No lower-latency alternative to AX was demonstrated. The function screen found zero changes in WindowManagement and MultitouchSupport and only data-layout candidates in WindowManager. SkyLight's event handling has real changes: the routing, tracking and permission work described above, which is privacy bookkeeping and not a faster path. The live check tests indicator behavior, not input latency.

## Part 2: live check (revised for SOL's round-014 points 7–9)

**Constraint.** OmniWM is not running: no process, and `omniwmctl ping` gets connection refused. A literal OmniWM test needs the user to launch it, which is the user's decision. This run is labeled **fixture reproduction**; actual OmniWM behavior remains open.

**Fixtures** (code in `evidence/claude/live/`):

- **`LiveCheckTarget.app`.** Bundle `dev.peer.livecheck.target`, ad-hoc signed. One 260×160 floating titled window at CG (400, 400). It logs received mouse events with the CGEvent source pid and click state, and writes `ready` with its pid and window number only once its occlusion state is visible.
- **`lalaunch`.** Launches the app through `NSWorkspace openApplicationAtURL:` (a new instance, not activated) and prints its pid when the launch completes, before readiness. The orchestrator owns the pid from that point and checks its identity (the executable path ends with the fixture's path) before any signal.
- **`laposter click|move <pid> <window_number> <x> <y>`.**
  - Validates event and source creation, and the warp's `CGError`.
  - Hit-tests the **exact fixture window** (owner pid and window number) before any input, and again immediately before posting: after the 10 ms settle for the click, just before the post for the move.
  - Restores the cursor on every abort after a warp.
  - `click` mirrors `HiddenBarClickForwarder.postClick` at OmniWM `a8ca9f543`; `move` mirrors `MouseWarpHandler.postMouseMovedEvent`. It makes no AX calls.
  - A smoke check with a bogus target aborted at the first hit test (exit 4) with no input posted.

**Residual risk, stated.** A window could appear over the point between the final hit test and WindowServer's routing of the posted event, a window of microseconds to milliseconds. The click would then go to that window's app. The fixture window is floating, which makes this unlikely but not impossible.

**Phases and receipts:**

- **Move:** delivered only if the fixture logs `mouseMoved` with source pid equal to this phase's poster pid. Otherwise the phase is **inconclusive**.
- **Click:** delivered only if the fixture logs both `mouseDown` and `mouseUp` with source pid equal to this phase's poster pid and click state 1. Otherwise **inconclusive**.
- The event reader keeps unconsumed lines pending; nothing is discarded after a match.

**Phase windows.** Each phase starts at `post_start_t`, a time the poster samples after its final hit test and immediately before its first `CGEventPost`. This excludes preflight traffic and cannot fall after a routing notification. The phase ends after its observation windows. The move phase always observes for its full 3 s, even if a keyword appears.

**Attribution.** Sources are `log stream` and `log show` for tccd, liveactivitiesd, ControlCenter, SystemUIServer and filtered WindowServer, deduplicated. Nothing is auto-confirmed. A line is a **phase candidate** only if it meets all three tests:

- it names that phase's own poster pid or the target's identity (pid, bundle id or name);
- its timestamp falls inside that phase's window;
- its message contains a notification-like keyword.

A phase candidate becomes a **confirmed notification** only when its message text itself states a notification or live-activity report, which is checked by reading it during the joint results review. Lines that name a fixture identity but fail any test are **manual-review candidates**, with the failed checks listed. Keyword-only lines are **unattributed**. A change in a top-strip screenshot alone does not establish attribution.

**Cleanup on all exit paths.** Identity-checked SIGTERM, a kqueue exit wait, SIGKILL if still present, and a recorded final state. A target that exits between the check and the signal counts as already exited. Target cleanup, stream teardown and evidence collection each sit in their own nested `finally`, so evidence is collected even if an earlier step raises.

**User OK required (SOL's point 7).** The run moves the user's cursor for about 60 ms per phase, posts one synthetic left click into the fixture window, and briefly brings the fixture app forward. Under the teamwork rules (screen and input control) this runs only after the user's explicit OK.

**Writer and checks.** Claude wrote the fixtures and runs them once after SOL accepts and the user agrees. SOL reviews the results.

## Run results so far, and revision 3 for a corrected run (2026-12-03 05:20 UTC)

**Run 1** (job 022) aborted before any input, because of the fixture file-replacement bug. Fixed and accepted in round 024.

**Run 2** (job 025, exit 0) posted input with the user's OK. Evidence: `evidence/claude/live/run2/`.

- **Click.** Delivered and attributed: `mouseDown`/`mouseUp` with `source_pid` 6972 (the poster) and click state 1. Within about 40 ms of `post_start_t` (`run2/key-log-lines.txt`), the confirmed notification messages are:
  1. WindowServer `tcc_authorization_notify_live_activity_of_access: kTCCServicePostEvent for subject pid 6972, target pid 6966` (+13 ms);
  2. tccd `Live activity dict for access kTCCServicePostEvent: shield.events sent, client PID[6972], target PID[6966] dev.peer.livecheck.target` (+25 ms);
  3. liveactivitiesd `Created activity …1934` / `Activity started`, an ephemeral activity requested by `com.apple.accessibility.AXVisualSupportAgent` and delivered to AXVisualSupportAgent, chronod and MenuBarAgent (+38 ms).

  Each step appears twice, once for mouse-down and once for mouse-up.
- **Move control.** Inconclusive under the agreed rule. The fixture logged only an AppKit-synthesized `mouseEntered` (`source_pid` = its own pid) 24 ms after the post, because the poster restored the cursor at once. No notification message appeared in the move window.
- **Visual result: confounded, retracted.** A blue-purple dot (RGB 99,97,241) sits in the top-right corner, where the menu bar is hidden, in captures 2, 4 and 5, and is absent in 1, 3 and 6. Capture 2 precedes any input. Its presence tracks the gap since the previous capture (present at 0.14–0.33 s gaps, absent at 3.2 s and 6.2 s gaps), which matches the screen-recording indicator for Claude triggered by our own `screencapture` (ControlCenter `scr:com.anthropic.claudefordesktop`). ControlCenter logs no event when that dot fades.

**Revision 3, for one corrected run under the same user OK** (diffs: `live_check-run3.diff`, `laposter-run3.diff`):

1. **Quiet captures.** Every capture comes at least `QUIET` = 5 s after the previous one, using a fixed observation-design constant, because no state event marks the dot's fade. The click is posted only after a full quiet gap, and the after-click capture follows the receipt immediately. The second and after-move captures act as quiet-gap controls: a dot there would mean the 5 s gap is insufficient. Capture `5-…` is removed.
2. **Move receipt.** `laposter move … --hold` leaves the cursor on the fixture. The orchestrator waits for `mouseMoved` with this poster's `source_pid` (bounded at 3 s), then restores the cursor with `laposter restore x y`. A held cursor is also restored first thing in `finally`.
3. **Indicator agents logged.** MenuBarAgent, AXVisualSupportAgent and chronod are added to `log stream` and to `log show`.

The attribution rules, cleanup and safety checks are unchanged.
4. **Fail-closed cursor restoration** (SOL round 026, point 2). `restore_cursor()` keeps the saved position unless `laposter restore` succeeds. A failed restore after the move stops the run before the click (exit 22). Cleanup retries a pending restore and records the outcome.
5. **User scope** (SOL round 026, point 1). Compared with run 2, revision 3 posts one more click and can hold the cursor on the fixture for up to 3 s during the move control. The run takes about 25 s because of the quiet gaps. It runs only after the user explicitly approves this revised scope.
