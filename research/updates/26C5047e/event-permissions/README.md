# Per-target event permissions: enablement and enforcement

Question: do the new permission flags actually enable usable event infrastructure, and do they offer OmniWM a new capability?

Context: macOS **27.3, build 26C5047e**, Mac16,9, SIP enabled; source is the **arm64e** captured SkyLight image. Read-only live helpers were compiled as **arm64** with the installed Apple clang, on 2026-11-17. [Context and identities](evidence/context.json). This continues the [initial comparison](../README.md), rather than reinterpreting old notes as current tests.

## Confirmed live results

The helper calling the same two-string feature function observed in the captured code returned:

| Domain / feature | Result |
|---|---|
| TCC / AX_PER_APP_PERMISSIONS | true |
| WindowServer / PerTargetTCCSupport | true |
| WindowServer / DirectTouchEventType | true |
| WindowServer / BackCountry | true |

[Probe source](evidence/feature-probe.c), lines 10–15; [actual output](evidence/feature-probe.jsonl), lines 1–4. The system's [TCC](evidence/TCC-feature-defaults.json) and [WindowServer](evidence/WindowServer-feature-defaults.json) feature-domain plists record the corresponding entries as FeatureComplete. That label alone would not establish enablement; the helper returns do.

A second helper checked the source-matched loaded SkyLight UUID **771994D5-83C2-392A-BDD4-5792CDD1E50B**, then invoked `WSIsPerTargetTCCSupportAvailable` at the verified source-relative offset **0x3d258**. It returned **true**: [source](evidence/ws-availability-probe.c), lines 20–31; [source input identity](evidence/ws-probe-input.json); [result](evidence/ws-availability-probe.json), line 1. This closes the availability-wrapper question for the helper process as well as the raw feature flag. It does not read WindowServer's process-local cached state. Calling an internal function by a UUID-bound offset is an investigation technique, not a shipping integration proposal.

No permission prompts, TCC grant modifications, feature overrides, event posting, global event taps or control of existing applications were performed by these helpers. Accessibility's separate trusted/untrusted helper comparisons are in the [Accessibility continuation](../accessibility/README.md).

## What enforcement does

A bounded direct-branch scan found eight callers of the two relevant functions, retained with exact instruction locations in the [caller ledger](evidence/direct-callers.json). This covers direct branches in this captured image; indirect/cross-image calls are outside that scan. The twelve selected function intervals were exported through Ghidra12.2; [selection](evidence/selected-all.tsv), [complete source-boundary check](evidence/boundary-check.json), and [Ghidra output index](evidence/exact/index.tsv). All twelve intervals decoded without missing instructions. The source input is the same verified SkyLight image listed in the initial [input identity ledger](../evidence/ghidra/input-identities.json).

The relevant policy is explicit:

- `WSAuditTokenGetPostEventsPermissionLevel` returns **2** for an existing broad posting right. Without it, it checks the per-target TCC right when the TCC feature is enabled. A successful per-target-right check returns **1** when WindowServer's wrapper is enabled and **2** when that wrapper is disabled, retaining a legacy broader-processing fallback. Missing capability or failure to establish a qualifying right returns **0**. [Assembly](evidence/exact/post-permission-level.asm), lines 15–46.
- `WSAuditTokenGetMonitorEventsPermissionLevel` similarly distinguishes the existing broad monitoring entitlement/right from the per-target listening right, including the same level2 fallback when the WindowServer wrapper is disabled. [Assembly](evidence/exact/monitor-permission-level.asm), lines 1–76.
- `WSAuditTokenCanPostEventsToTargetToken` immediately accepts level2, rejects levels other than1, and makes a target-specific audit-token check for level1. [Assembly](evidence/exact/can-post-target.asm), lines 16–42.
- `WSAuditTokenCanMonitorEventsForTargetToken` has the corresponding level2/level1/deny structure. [Assembly](evidence/exact/can-monitor-target.asm), lines 14–39.
- `SLAccessControlAuditTokenCheckForTarget` resolves `tcc_indirect_object_create_with_target_app_audit_token` and `tcc_authorization_check_audit_token_with_indirect_object`, builds the target object, performs the request, and accepts the returned numeric statuses2 or8. Missing required functions or failed object construction cannot produce approval through this path. [Assembly](evidence/exact/audit-target-check.asm), lines 25–60 and 73 onward; [pseudocode](evidence/exact/audit-target-check.c), lines 21–64, identifies the dynamically looked-up names. Numeric status names are not invented.

The per-target interaction classifier participates in actual event admission/delivery and event-tap paths, rather than being an unused declaration. The [quarantine admission assembly](evidence/exact/quarantine-admission.asm), lines 13–29, calls it and a quarantine check, then logs/rejects a failure. [Delivery assembly](evidence/exact/quarantine-delivery.asm) calls `WSAuditTokenCanPostEventsToTargetToken`; the [direct-caller ledger](evidence/direct-callers.json) also records decoder and event-tap callers. This establishes a reachable filtering mechanism, not successful event delivery to any particular app.

## OmniWM assessment

This is **selective authorization and enforcement**, not a new faster event transport or a way around Accessibility/Input Monitoring permission. Existing full grants take the broad-approval path; with the observed enabled flags, partial rights are checked against a target. The disabled-WindowServer-wrapper fallback is recorded above, rather than represented as a denial. A caller cannot gain access merely by naming a different target or calling the permission helper.

The useful OmniWM work is therefore permission diagnosis and choosing the appropriate authorization scope, as detailed in the Accessibility continuation. These internal SkyLight functions do not need to be called from OmniWM. The existing runtime already uses input taps and monitors; new filtering could matter to a partially authorized process, but no current OmniWM input failure or latency change was reproduced. Whole-desktop control should not be inferred from a successful check for one target.

Limits: these helpers do not test a user-created partial-grant matrix, WindowServer's internal live cache, synthetic event delivery, or performance. Source-bounded assembly is authoritative for the reported control flow. Ghidra's generated C can still follow an unresolved terminal call into a neighboring function even after source-body boundaries are set; unrelated trailing C and recovered signatures are not treated as source contracts. [Original](evidence/ghidra.log) and [source-bound reprocessing logs](evidence/exact-ghidra.log) retain warnings. No OmniWM source or runtime state was changed.
