# Live check: synthetic clicks and the activity indicator on 26C5056a

Question, in the user's words: whether TCC "use[s] some faster channel than AX API for better responsivneess and latency", whether the new "unlimited" level or the Accessibility negative cache makes anything faster, and "check live whether OmniWM's synthetic clicks actually trigger the new activity indicator".

Context: **macOS 27.3 build 26C5056a**, Mac16,9, SIP enabled. Host arm64; the captured cache is arm64e. The live runs took place on 2026-12-03 between 05:10 and 05:29 UTC. The live shared cache's SkyLight UUID `F01F83FD-9516-37D9-8319-AFE4BE8AAECA` equals the archived 26C5056a image ([stub resolution](evidence/claude/live/stubres-output.txt), line 1). OmniWM was **not running** (no process, and `omniwmctl ping` was refused) after the update reboot. This is therefore a **fixture reproduction of OmniWM's click sequence, not a test of OmniWM itself**. The user explicitly approved each run that posted input. Claude and SOL agreed the procedure and code before each run ([agreed plan](evidence/claude/live/LIVE-PLAN-agreed.md)). Background is in the [update report](README.md).

## Answers

1. **No faster path than AX.** The posted-input change is privacy reporting. During routing, WindowServer can tell TCC that a poster used `kTCCServicePostEvent` access on a recipient, including from quarantine admission, so delivery need not have completed. TCC carries no input or window commands. The eligible path adds token and tag writes, a level lookup and a notification call; its magnitude was not measured. The [agreed plan](evidence/claude/live/LIVE-PLAN-agreed.md), Part 1, holds SOL's position on each point.
2. **"Unlimited" (level 4) is not a grant.** `audit_token_is_unlimited` calls `audit_token_to_pid`, `audit_token_to_pidversion` (result unused) and `getpid`. It returns true when the token's pid is 0 or equals the caller's own pid, which in WindowServer is WindowServer itself. See [assembly](evidence/claude/live/new-audit_token_is_unlimited.asm), lines 17–26, and [resolved stubs](evidence/claude/live/stubres-output.txt), lines 5, 9 and 13. An ordinary app with a broad posting right is level 2; a Boolean preflight alone does not establish the level.
3. **The Accessibility negative cache cannot help a broadly authorized OmniWM.** A hit skips only a repeated broad check that previously returned zero, and the new lookup can run before OmniWM's own broad check ([SOL's HIServices report](evidence/sol/hiservices-permissions.md), conclusion 3). Not measured.
4. **Live result.** A level-2 process posting OmniWM's exact `HiddenBarClickForwarder` click sequence into another app triggered the whole reporting chain. Within about 30 ms:
   - WindowServer called TCC;
   - TCC sent a "shield.events" live activity;
   - Accessibility's visual-support agent registered the poster as a display-in-use agent with activity `sendingEvents`, marked it **shown**, and started an `XVSDisplayInUseLiveActivityAttributes` Live Activity delivered to the menu-bar agent.

   During the run MenuBarAgent reported `autoHide` mode, and no indicator pixels appeared in captures of the top 160 points. **The visible indicator was not observed, and the run does not isolate why.** No notification was attributed to the negative-control mouse move, but the fixture's receipt for it was missing, so that control is inconclusive.

## Method

The fixtures are in `evidence/claude/live/`:

- **`LiveCheckTarget.app`** ([source](evidence/claude/live/LiveCheckTarget.m)), bundle `dev.peer.livecheck.target`, ad-hoc signed. It is launched through `NSWorkspace` by [`lalaunch`](evidence/claude/live/lalaunch.m), so it is its own responsible process. It shows one floating window and logs received mouse events with the CGEvent source pid.
- **[`laposter`](evidence/claude/live/laposter.m)** is run from a shell whose non-prompting preflight reports Accessibility, post-event, listen-event and screen-capture access ([output](evidence/claude/live/preflight-output.txt)).
  - `click` mirrors OmniWM `HiddenBarClickForwarder.postClick` at `a8ca9f543`: `.hidSystemState` source, left down/up, click state 1, warp, 10 ms, post to the HID tap, 50 ms, restore.
  - `move` mirrors `MouseWarpHandler.postMouseMovedEvent`.
  - It posts only when the exact fixture window (owner pid and window number) is front-most under the point, checking before any input and again immediately before posting.
  - It makes one non-prompting AX trust query about itself (`AXIsProcessTrustedWithOptions`, prompt false) and no AX calls to the recipient.
- **[`live_check.py`](evidence/claude/live/live_check.py)** waits on kqueue file and process events. Fixed windows only bound failures, observe absence or space captures.
  - It logs tccd, liveactivitiesd, ControlCenter, SystemUIServer, MenuBarAgent, AXVisualSupportAgent and chronod, plus filtered WindowServer.
  - A phase starts at the poster's `post_start_t`, sampled immediately before its first `CGEventPost`.
  - Log lines count only if they name that phase's poster or target, fall inside that phase and state a notification in their own text.
  - Every exit path cleans up and restores the cursor.

## Runs

**Run 1** stopped before any input. The fixture had replaced its log file, so readiness was missed. The recipient was terminated and evidence collected ([record](evidence/claude/live/run1-abort/orchestrator.jsonl)). [Fix](evidence/claude/live/LiveCheckTarget-run1-fix.diff).

**Run 2** ([records](evidence/claude/live/run2/)):

- The click was delivered and attributed: `mouseDown`/`mouseUp` with source pid 6972 and click state 1 ([fixture log](evidence/claude/live/run2/target.jsonl), lines 4–5).
- The notification chain fired ([key lines](evidence/claude/live/run2/key-log-lines.txt)):
  - WindowServer `tcc_authorization_notify_live_activity_of_access: kTCCServicePostEvent for subject pid 6972, target pid 6966` (lines 44, 46);
  - tccd `Live activity dict … shield.events sent, client PID[6972], target PID[6966] dev.peer.livecheck.target` (lines 48–49);
  - liveactivitiesd, requester `com.apple.accessibility.AXVisualSupportAgent`, creating an ephemeral activity and delivering it to AXVisualSupportAgent, chronod and MenuBarAgent (lines 50–56).
- The move was inconclusive: no fixture receipt from that poster.
- **The visual reading is retracted.** A blue-purple corner dot (RGB 99,97,241) appears in the run's captures 2, 4 and 5, and capture 2 precedes any input ([crops](evidence/claude/live/run2/)). Its presence tracks the gap since the previous capture, which matches our own `screencapture` triggering ControlCenter's `scr:com.anthropic.claudefordesktop` attribution (lines 5–34).

**Run 3** ([records](evidence/claude/live/run3/)). Revision 3 spaced captures at least 5 s apart, held the cursor during the move control, and logged the indicator agents. The user approved this revised scope.

- **Capture gaps:** 5.00, 6.18, 5.18 and 5.00 s ([orchestrator](evidence/claude/live/run3/orchestrator.jsonl), lines 2, 5, 10, 13, 16). No capture shows a coloured pixel in the indicator corner, including the quiet-gap controls 2 and 3 ([crops](evidence/claude/live/run3/)).
- **Click:** delivered from poster 7419 to fixture 7411 ([fixture log](evidence/claude/live/run3/target.jsonl), lines 4–5).
- **Chain** ([key lines](evidence/claude/live/run3/key-log-lines.txt)):
  - WindowServer notification (line 46);
  - tccd "shield.events sent" (line 50);
  - MenuBarAgent `space 1: mode=autoHide` (line 52);
  - AXVisualSupportAgent `event=diu … result=added`, `accepted`, `shown client=7419… activity=sendingEvents` and `Showing the Live Activity (reason: live)` (lines 54–58);
  - `Requesting an activity: … XVSDisplayInUseLiveActivityAttributes` (line 61);
  - liveactivitiesd `Delivering activity changes for com.apple.MenuBarAgent` (line 70).

  Each step repeats for the mouse-up. No end of the activity appears in the retained stream or log extracts. A later `log show --info --debug` query did not return these agent lines.
- **Move:** the fixture logged only its own `mouseEntered` (its own pid; [fixture log](evidence/claude/live/run3/target.jsonl), line 2) and no `mouseMoved` from the move poster. The receipt is missing, so the control stays inconclusive; why it is missing was not established. No notification-chain message names the move poster.

## OmniWM implications (hypotheses, not tested with OmniWM)

- **Clicks.** OmniWM's synthetic left clicks from hidden-bar forwarding and the notification clock use the same posting sequence as the fixture. With a broad posting grant they would be expected to start the same display-in-use `sendingEvents` reporting for OmniWM when they land in another app. Whether, and where, that renders visibly was not established. In this run the captures showed nothing while MenuBarAgent reported `autoHide`.
- **Other posts.** These are static eligibility claims for the inspected routing path, not tested ([update report](README.md), "Report on routing"). Cursor-warp moves and media keys (system-defined subtype 8) are ineligible for the report. Key events are eligible only where WindowServer's BackCountry flag is available.
- **Window operations.** Window geometry through the AX API is a separate path. The previous build's notes cover AX-driven display-in-use reporting; it was not exercised here.
- **Cost.** Per-event cost was not measured.

## Limits

- OmniWM itself and its exact TCC identity were not tested.
- The fixture poster's level was inferred from its broad preflight and its pid, and corroborated by the observed level-2 behavior (stamp, report, `sendingEvents`).
- The visible indicator was not observed. MenuBarAgent reported `autoHide` and the captures covered only the top strip, but the run does not isolate the cause, or establish that revealing the menu bar would show the activity.
- The activity's lifetime and any rate limiting are unknown.
- No latency was measured.
- The original evidence, snapshots and accepted update report are unchanged, apart from a pointer added to the report.
