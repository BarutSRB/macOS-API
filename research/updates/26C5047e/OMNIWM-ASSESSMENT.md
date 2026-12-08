# Practical OmniWM assessment of the 26C5047e additions

Question: what do the new Accessibility, desktop-click and AppKit mechanisms actually do; can OmniWM use them, how, and with what benefit or risk?

Context: **macOS 27.3 build 26C5047e**, Mac16,9, SIP enabled, investigated 2026-11-17. Static analysis uses the archived **arm64e** images; new own-process probes use **arm64** helpers. This is the continuation of the [initial update report](README.md). The conclusions below incorporate actual feature/capability checks, source-bounded Ghidra extraction, isolated trusted/untrusted helper identities, own AppKit fixtures and entitlement eligibility tests. No OmniWM runtime, source, permissions or settings were changed.

OmniWM source context is local main **2c52f49f1094bb8c6ff5db67c4ba8d8b25b9d4ed**. GitHub main **9ef50139e823b148a370ec99791bf8d9d59494ae** was two commits ahead at preflight, entirely in CI/development tooling and contributor documentation; its runtime source matches the inspected checkout. New PR1261 and changed launcher-test discussion were observed and are outside this API investigation. No PR integration, remote mutation or publication was performed.

## Decision

**The practical improvement available now is better permission handling and diagnosis. None of these investigated mechanisms supplies a new faster window-moving/resizing/focus path.** The new desktop command is an entitlement-gated report to Apple's manager. The AppKit pieces implement direct-touch and document-alert behavior inside an application's own interface, not a replacement for OmniWM's window-management pipeline.

| Mechanism | Verified result | OmniWM decision |
|---|---|---|
| Per-target Accessibility query | Enabled and callable with SIP on; target/string/array/`*` behavior recovered and exercised in full-trust/no-trust contexts | Useful optional diagnostic and readiness distinction |
| General Accessibility trust | Can accept any-target access when fine-grained capability is available | Do not interpret the general Boolean as proof of access to every app |
| Desktop click position/touch command | Client→server report, remote entitlement gate; ad-hoc self-grant fails before main | No ordinary-client integration established; no new mouse-coordinate capability |
| Passive touch recognizer | Real construction path uses direct-touch mask1; both installed displays report no touch | Does not improve current trackpad workspace swipes |
| Display `supportsTouch` | Working metadata getter; both connected displays return false | Capability description only, not new input hardware or a window-control operation |
| Idle interaction | App-local event monitor, direct-touch recognizers, timer and state callback; exercised through the real alert controller | Can power own-view behavior, but not a global desktop-idle or window-management feed |
| Document nonmodal alert controller | Designated initializer and error-popover path work in an ordinary helper | Usable for document error UI, with no present OmniWM document-workflow need |

## 1. Accessibility: a concrete usable contract

The [Accessibility report](accessibility/README.md) resolves the earlier enablement and option-contract gaps. Both the TCC feature and the actual fine-grained-query capability return true. A helper inheriting an already trusted execution identity returns true for general, specific-target and broad checks; a separate newly signed app with no grant returns false. Neither requested prompts or changed grants. Separate event preflights likewise returned true/true versus false/false. A partial-grant user configuration was not created, so the mixed-grant conclusion comes from the actual source branches rather than an invented live result.

The usable interface is the existing `AXIsProcessTrustedWithOptions`, with dynamically resolved new constants:

- `kAXTrustedCheckOptionTargetBundleIdentifier` selects a nonempty bundle-ID string or array.
- `kAXTrustedCheckTargetAllApplications` resolves to `*` and selects the broad/all-applications branch.
- Set `kAXTrustedCheckOptionPrompt` to false for diagnosis.

The public function is documented in the installed SDK; these new constants are not declared in that SDK, so their public status is not established. This is a tested, version-sensitive runtime option contract, not a claimed new public SDK API. Do not ship source-relative offsets used by the research helpers.

A specific-target query answers permission only. It does not prove that an app exists, exposes a window, implements a particular AX attribute, or accepts a frame write. Global authorization short-circuits success. Otherwise explicit-target arrays AND their decisions. Empty/malformed top-level targets can fall back to general trust, so validation matters. Server callbacks and access-registration exports neither confer foreign permissions nor need to be used for client-side diagnosis.

For OmniWM, the relevant distinction is **some-app access versus all-app access**. Its existing permission monitor feeds launch readiness and the service lifecycle. Under partial grants that general Boolean can be true while another app is not authorized. This is a confirmed semantic compatibility/diagnostic gap for that state, not a reproduced defect in the running OmniWM or a reason to reject all partially authorized startup.

A sensible integration would query a real target after an admission/AX permission failure or when permission state changes, and separately show whether broad authorization is available. It could explain “Accessibility is enabled, but access to this app is missing.” Keep actual AX operation results authoritative. There is no reason to put a target query in each frame, gesture update or geometry write. No benchmark or responsiveness improvement is claimed.

The related [SkyLight enforcement report](event-permissions/README.md) confirms both raw flags and the actual own-process availability wrapper are enabled. Existing broad input rights take the broad path; partial rights take target-specific checks with the observed flags. The disabled-wrapper legacy fallback is recorded explicitly. These paths filter posting/monitoring; they do not provide a faster event transport or bypass.

## 2. Desktop interactions: reporting to Apple, not observing for OmniWM

The [desktop report](desktop/README.md) follows AppKit→WindowManagement→the actual WindowManager executable. The new method sends a window ID, optional location and touch-origin value to the server. The server converts it into the Finder-desktop-click event used by Apple's component system. The current captured AppKit caller still uses the old one-argument form; the richer new form is not evidence that ordinary mouse behavior changed everywhere. A native desktop-overlay acceptance helper uses the supplied position and a touch-specific edge inset for hit testing. That is a concrete use of the extra fields, although no visible Show Desktop transition was performed.

The receiver obtains the caller's remote audit token and checks `com.apple.private.windowmanager.desktopwindowowner`. OmniWM does not carry that entitlement. Crucially, this was not assumed to be ungrantable merely because it is named private: an otherwise identical own helper was compared with baseline, empty-entitlements re-signing and entitlement-bearing ad-hoc signing. The first two execute; the entitlement-bearing helper is killed before main, and AMFI explicitly reports restricted entitlements. This establishes failure of that simple SIP-on self-grant route. It does not establish every possible developer/provisioning route or that disabling SIP would suffice.

No desktop message was sent, because that would exercise system-desktop state rather than provide a harmless observation subscription. OmniWM already receives mouse coordinates through its existing input path. This command adds no demonstrated capability for its current desktop-click handling and is not an appropriate replacement for that path.

## 3. AppKit: what the pieces are for

The [AppKit report](appkit/README.md) separates the components through real implementation and own-fixture observations:

- The passive recognizer observes **direct screen touch**, not ordinary indirect trackpad contact. Its real initializer configures mask1; the installed recognizers appear on the owning windows' border views. Calling its touch callback in a fixture tests the callback mechanism, not physical hardware delivery. It cannot improve OmniWM's existing trackpad input by merely being installed.
- `NSCGSDisplay.supportsTouch` reads cached display-description capability metadata. Both connected displays report false on this Mac, despite the software feature flags being enabled. Software availability and hardware input capability are different facts.
- The idle interaction watches events associated with its own app views/windows, attaches the direct-touch recognizers, maintains a main-runloop timer and reports state transitions. It is not a system-wide “user is idle” subscription.
- The document-alert controller is a real consumer of that interaction. Its designated initializer and `showError` path create an actual nonmodal error popover. Own local activity produces a non-idle transition; the controller's subsequent close behavior depends on the supplied document window's key state. The test that forces the key-window predicate is explicitly a controlled fixture branch exercise, not proof of foreground activation or physical input.

Default Objective-C initializers which trap do not by themselves prove these components unusable: the real designated alert initializer was used successfully. Conversely, successful instantiation does not make every private Swift constructor or data layout a stable API contract.

For OmniWM these are possible building blocks for its own app interface, not new facilities for controlling other apps' windows. It has no demonstrated need for this document-specific alert controller, and adding the private interaction machinery does not eliminate its existing input/state owners or establish a latency gain. The fixture popover's local accessibility role is AXPopover, with no subrole; that does not match the ordinary automatic AXWindow/standard-window route in the inspected eligibility policy. No remote-AX/OmniWM admission regression was reproduced.

## Coverage and limits

Answered: the feature/capability state on this build; target/global option semantics and safe calls; permission-server boundaries; the desktop command's producer/transport/receiver/entitlement gate and signing eligibility; AppKit construction, consumers, state transitions, hardware distinction and current OmniWM applicability. The three topic reports link exact functions, source intervals, UUIDs/hashes, scripts, probes and results.

Unexercised user-controlled or unavailable cases remain explicit: changing a user's grants to create a mixed permission matrix, all approved provisioning/signing routes, physical direct-touch delivery without hardware, existing-app foreground interactions, and changes to the running OmniWM. Those are not represented as passed tests. The tested usable contracts and the practical decisions above do not depend on pretending those scenarios occurred.

No production implementation was made. No build/performance audit of OmniWM is implied. Strict archive verification again reports 5,237 preserved historical metadata errors (5,209 timestamps, 28 modes), with zero integrity errors in both 26C5035r/26C5047e snapshots and zero unreadable/placeholders. [Continuation verification](evidence/continuation-verification.json) and [full compressed output](evidence/continuation-verify.log.gz) retain the result. Current indexing is refreshed after the new reports and evidence settle.
