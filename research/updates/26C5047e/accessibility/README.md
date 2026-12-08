# Accessibility permissions: usability and OmniWM assessment

Question: are the new per-target permission checks active, callable with SIP enabled, and useful to OmniWM?

**Context:** macOS 27.3 build **26C5047e**, arm64e captured HIServices; live helpers compiled for arm64. [Host and compiler identity](evidence/host-context.txt), lines 1–12. Static input is [captured HIServices](../../../../snapshots/27.3-26C5047e-arm64e/Binaries/HIServices), with manifest/hash provenance in the parent investigation. The loaded framework and captured file both have UUID **91D2B96A-7BC0-3CC8-8FD7-5E42C53E5B62**: [source UUID](evidence/source-uuid.txt), line 1; [live identity/checks](evidence/internal-readonly.json). The selected functions are source-bounded Ghidra 12.2 exports; [boundary check](evidence/boundary-check.json) verifies all **20** bodies against their LC_FUNCTION_STARTS intervals, with no undecoded instructions. Recovered C can include neighboring flow and is explanatory, not an authoritative signature.

## Decision

**Usable now for optional permission diagnostics on this build, with SIP enabled. It is not a faster window-control mechanism and does not grant access.** The exact target key and wildcard value are exported and working in read-only public-function calls. Both the feature switch and the internal fine-grained-query capability are enabled on this host.

There is a concrete semantic difference relevant to OmniWM: **general trust can mean access to at least one target, while the explicit `*` target asks about broad/all-application authorization**. OmniWM currently stores the general check in a single permission Boolean. That is an insufficient proof that every application can be managed when a user has only selective grants. This is a **confirmed source-level compatibility/diagnostic gap for that permission state**, not a reproduced failure in the running OmniWM. Neither partial grants nor OmniWM's permissions were changed during this investigation.

## What was tested

The [initial command-line helper](evidence/permission-check.m) and [new own bundled fixture](evidence/permission-check-bundled.m), with [Info.plist](evidence/probe-Info.plist), call `AXIsProcessTrustedWithOptions` with **prompt false**. The app fixture is an ad-hoc-signed LSUIElement app which performs its query, writes JSON, and exits itself; it creates no windows. No existing application was launched, stopped, signaled or manipulated. No grant/reset or feature-flag setting command was used.

| Check | Command-line helper execution identity | Separate own app execution identity |
|---|---:|---:|
| `AXIsProcessTrusted()` | true | false |
| Options with prompt false and no target | true | false |
| Finder target (`com.apple.finder`) | true | false |
| TextEdit target (`com.apple.TextEdit`) | true | false |
| Deliberately nonexistent target | true | false |
| `*` wildcard | true | false |
| Array of Finder + TextEdit targets | true | false |
| TCC / AX_PER_APP_PERMISSIONS feature | true | true |
| WindowServer / PerTargetTCCSupport feature | true | true |

[Command-line results](evidence/permission-check.json); [own-app results](evidence/permission-check-bundled.json). The command-line helper inherited an already trusted execution context; these results belong to the helpers, not the running OmniWM. The nonexistent-target result demonstrates that a trust check is not proof that an app exists, is running, exposes AX windows, or accepts a particular operation.

A further read-only run added public event preflights: [inherited-context results](evidence/permission-check-events-inherited.json) report listen/post true/true; [separate own-app results](evidence/permission-check-events-bundled.json) report false/false. These calls do not request access or post input. The second fixture exited quickly enough that `open -W` printed `Unable to block on application (GetProcessPID() returned 18446744073709551016)`; its complete JSON result was nevertheless produced. Readiness is established by that emitted result, not a sleep or the launcher's wait message.

The internal [read-only capability helper](evidence/internal-readonly.m) also returned `internal_feature_enabled=true` and `any_target_query_available=true`. It verifies the loaded UUID before calling two known no-argument Boolean functions at build-specific addresses. **Those address-derived calls are research instrumentation only; do not ship them in OmniWM.** The normal integration below needs no offsets, audit tokens or SIP change. [Probe binary identities](evidence/probe-identities.json) preserve scratch executable hashes.

No mixed grant/deny state was created. Such a test would require changing or obtaining permissions, so the mixed-target result below is established by static control flow rather than a live grant matrix. Exact UI presentation, approval persistence and user-driven grant migration remain outside these read-only tests.

## Exact option contract recovered

The framework's exported CFString constants resolve to:

- `kAXTrustedCheckOptionTargetBundleIdentifier` → `AXTrustedCheckOptionTargetBundleIdentifier`.
- `kAXTrustedCheckTargetAllApplications` → `*`.

Both symbols resolve by `dlsym`, and the values appear in both live JSON records. This uses the existing `AXIsProcessTrustedWithOptions(CFDictionaryRef)` function. Its public declaration and prompt option are present in SDK 27.0: [preserved SDK excerpt](evidence/sdk-public-trust-options.txt), lines 10–30 (original `AXUIElement.h`, lines 54–74). The new target constants are not declared in that installed public SDK. Their public API classification is **unknown here**; treat this as runtime-only SPI/diagnostic integration until API-specific public documentation or a newer SDK establishes otherwise. Framework membership is not public-classification evidence.

The target parser accepts a nonempty string or a nonempty array. It normalizes/deduplicates strings, records malformed array elements, and recognizes `*` as an all-applications sentinel. [Parser assembly](evidence/ghidra/AXTrustedCheckCopyTargetBundleIdentifiers.asm), lines 10–32, 47–56, 69–111, 112–133. An empty string, empty array, missing option or unsupported top-level type produces no target list; **the caller then falls back to general trust**, so malformed input cannot be used to prove a specific target's permission. Presence of `*` in an array selects the all-applications branch.

The existing [trusted-options assembly](../evidence/ghidra/out/26C5047e-HIServices/trusted-options.asm), lines 22–32, checks the feature and parses the option. [Companion C](../evidence/ghidra/out/26C5047e-HIServices/trusted-options.c), lines 139–190 and 421 onward, makes the major branches readable; body intervals are checked in the parent report.

| Request | Recovered rule |
|---|---|
| No valid target option | Run general `_isProcessTrusted` |
| `*` | Check broad/global control-computer authorization for the responsible process |
| One explicit target | Global authorization short-circuits true; otherwise query that target's per-target decision |
| Multiple explicit targets | Global authorization short-circuits true; otherwise AND all target decisions, with malformed array-member state also preventing success |
| Mixed allowed + denied explicit targets | False on the target branch; no live selective grants were created |
| `kAXTrustedCheckOptionPrompt=false` | The prompt-decision helper returns zero; no explicit prompt is requested |

The explicit-target branch only considers internal per-target decision values 1 and 2 trusted, from the previously [exported four-instruction helper](../evidence/ghidra/out/26C5047e-HIServices/per-target-trusted.asm), lines 1–4. Do not infer stable public enum values from this. The [prompt helper](evidence/ghidra/AXTrustedCheckPromptForTargets.asm), lines 1–7, requires a nonzero prompt argument and an untrusted result to request either prompt class.

## Why the general Boolean matters

`AXIsProcessTrusted` is now a tail branch to `_isProcessTrusted` in the captured code. `_isProcessTrusted` checks the feature switch and whether fine-grained querying is available: [assembly](evidence/ghidra/isProcessTrusted.asm), lines 8–11. It first accepts the broad grant, otherwise obtains/caches an **any-target** result: lines 17–36 and 78–117. The final trust Boolean is simply whether the resulting right is nonzero (lines 116–117).

The capability check requires the TCC library, AccessibilityPerTarget service, fine-grained-status symbol and a reachable TCCD path: [availability callback assembly](evidence/capabilities/AXAnyTargetAccessAvailable_block_invoke.asm), lines 4–17. This capability was independently observed true by the UUID-checked live helper. The any-target callback asks the AccessibilityPerTarget service with a null target: [assembly](evidence/capabilities/AXAnyTargetAccessForSelf_block_invoke.asm), lines 11–23. Thus this is not an all-applications check disguised by its name.

In the current OmniWM checkout `2c52f49f1094bb8c6ff5db67c4ba8d8b25b9d4ed`:

- [AccessibilityPermissionMonitor](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Ax/AccessibilityPermissionMonitor.swift), lines 18–31, uses `AXIsProcessTrusted` for its initial state, notification refresh and poll.
- [ServiceLifecycleManager](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Controller/ServiceLifecycleManager.swift), lines 47–51, 63–77 and 92–97, consumes that Boolean to start/stop services and request permission.
- [LaunchPermissionsWindowController](../../../../../OmniWM/OmniWM/Sources/OmniWM/UI/LaunchPermissionsWindowController.swift), lines 67–72 and 103–107, uses the same general check for its launch-readiness display.
- [AXManager permission request](../../../../../OmniWM/OmniWM/Sources/OmniWM/Core/Ax/AXManager+Applications.swift), lines 54–60, requests the general prompt, without the new target option.

**Practical effect:** the general Boolean remains a useful readiness summary, but can no longer establish all-app access under selective grants. OmniWM could correctly start and manage granted apps while failing to inspect/control another app. We did not reproduce that permission configuration or establish that current OmniWM mishandles an actual denial. It would be incorrect to label this a current proven tiling bug or to refuse all startup merely because broad authorization is absent.

## Server checks and what the other exports do

The ordinary server permission path is real: `_clientAccessDecision` invokes the installed decision callback if one exists; otherwise it checks a legacy authentication callback or, with the feature on, obtains the receiver's own audit token and calls `_accessDecisionForRequester`. [Server decision assembly](evidence/ghidra/clientAccessDecision.asm), lines 17–39, 54–99. The [connection path](evidence/ghidra/isConnectionAllowedAPIAccess.c), lines 305–359, maps the decision to connection approval and retains separate protected/inspection/remote-device entitlement checks. The new target permission does not eliminate those additional checks.

`_AXSetAuditTokenAccessDecisionCallback` only stores a function pointer in a **process-local global**: [three-instruction setter](evidence/ghidra/AXSetAuditTokenAccessDecisionCallback.asm), lines 1–3. Calling it in OmniWM would affect the AX server embedded in OmniWM's own process. It does not install a callback into other applications and cannot authorize OmniWM to control them. No injection or callback replacement was attempted.

`_AXAccessDecisionForRequester` is a server-oriented wrapper taking two audit-token pointers and another context argument, constructing a trace and calling the internal decision routine: [existing assembly](../evidence/ghidra/out/26C5047e-HIServices/access-decision.asm), lines 7–9, 33–42. A stable public prototype was not found. There is no reason to use it for a normal client-side per-app permission query when the options function already covers that need.

`_AXRegisterControlComputerAccessForDestination` first checks the feature and refusal-reporting predicate, then calls the registration/reporting path: [assembly](evidence/ghidra/AXRegisterControlComputerAccessForDestination.asm), lines 1 onward. **Register is not grant**: this records/notifies an attempted control access; it is not a replacement for user consent. That path and the corresponding source-registration export were analyzed but not executed, to avoid initiating a request or notification.

## How OmniWM could use the usable part

An optional diagnostic can dynamically resolve the two CFString exports, validate a real nonempty bundle identifier, and call the public function with:

```objc
NSDictionary *options = @{
    resolvedTargetOptionKey: targetBundleIdentifier,
    (__bridge NSString *)kAXTrustedCheckOptionPrompt: @NO
};
BOOL permitted = AXIsProcessTrustedWithOptions((__bridge CFDictionaryRef)options);
```

Use `resolvedAllApplicationsValue` (`*` on this build) for a separate broad-access check. Resolve/export-check the new constants rather than silently passing a guessed or unavailable key. A true target check means permission only, not successful enumeration, focus, resize or an exception to an app's AX implementation. Actual AX operation errors remain authoritative.

This is most useful on admission failures or in permission diagnostics, and when permission state changes. It does not need to be added to every frame, event or geometry write. The existing general monitor can keep its coarse readiness purpose; a target-aware diagnostic would explain “OmniWM has some Accessibility access, but not to this app.” A concrete partial-grant workflow would justify deciding whether launch UI should distinguish any-app versus all-app readiness. No source change, new polling loop, benchmark or claimed speedup is warranted by these permission checks alone.

Answered: feature/capability enablement; exact symbols and values; target/string/array/wildcard branches; safe read-only use; SIP-on callability; global-versus-target meaning; server callback boundary; current OmniWM consumers. Not established: selective grant creation/migration UI, mixed live grant matrix, actual running OmniWM regression, newer SDK public status, or performance improvement. Those remaining boundaries do not prevent the usable diagnostic recipe above, and are not silently represented as tested.
