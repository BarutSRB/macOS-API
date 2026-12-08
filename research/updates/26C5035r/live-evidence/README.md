# Live-test evidence and interpretation

Context: macOS 27.3 build 26C5035r, 2026-11-04, SIP enabled. The standalone executables are arm64; analyzed system frameworks are arm64e. [Binary identities](sol/binary-identities.json) preserve actual file output and SHA-256 values. Earlier static analysis and snapshot contents remain unchanged.

The main [plain-language result](../LIVE-API-TESTS.md) links the API-specific conclusions. [summary.json](sol/summary.json) derives compact results from raw observations; its raw_evidence_hashes identify those inputs. [MANIFEST.json](MANIFEST.json) hashes retained evidence. The absolute locations recorded by original drivers are historical run inputs; [path-map.json](sol/path-map.json) maps their scratch/source roots into the archive.

## Successful runs

| Run | Recorded observation | Interpretation |
|---|---|---|
| [pilot-02](sol/runs/pilot-02/observations.json) | Runtime selector/type validation, two display queries, centerHUD rectangles, local gain-map layer defaults/property roundtrips, permission/entitlement preflights. | Queries and model properties work with SIP enabled; no rendered effect follows from a property roundtrip. |
| [windows-04](sol/runs/windows-04/results.json) | Owner PID16544/CID861211; controller PID16545/CID622075; window IDs1013/1014. Visible-occlusion notification and CG PID/WID publication precede readiness. | Separate ownership is genuine. Both temporary windows report AXHelpTag and match the inspected OmniWM exclusion path; normal user windows were not targeted. |
| [touch-03](sol/runs/touch-03/observations.json) | Simple 36-byte reply ID30748 to request30648, native status1002, zero NDR, absent entitlement/no query error. | Generic NDR validation remains false. [Separate analysis](sol/probes/touch-reply-analysis.json) links current receiver native writes to entitlement denial. It is not a generic portable MIG decode. |
| [touch-wrapper-01](sol/runs/touch-wrapper-01/observations.json) | Actual exported wrapper called with false/true, both transport statuses0, own private entitlement absent. | A one-way send can succeed while the receiver is gated. No state getter or accepted enablement was observed. |
| [trait-01](sol/runs/trait-01/observations.json) | Runtime metadata request, correctly sized/aligned Swift runtime box, indirect getter initialization and release/destruction. | A real GestureTrait value was constructed/destroyed. No recognizer registration or gesture event was tested. |
| [intersector-01](sol/runs/intersector-01/observations.json) | Empty/filled alpha-mask controls, rectangle intersection, root bounds/count, serialization and deserialization parity. | Newly functional local computation works with SIP on. The empty input retains a forced1×1 seed rectangle; the queried inside region excludes it. CopyRectsForLevel was not tested. |
| [hardware-01](sol/runs/hardware-01/observations.json) | Ordinary-process MGIsDeviceOneOfType returned false for exactly the four identifiers used by QuartzCore's hardware initializer. | This is distinct from the two true SLS display capability queries. WindowServer's cached byte was not read, and hardware activation was not observed. |

Each run's context.json records OS, SIP, compiler, source hashes and argument variants. Its inputs/ directory preserves exact files matching those hashes, including superseded failed sources; build.json, binary.json and execution/JSONL records retain actual commands and returns. Sources in [probes](sol/probes/) are the final versions; use the per-run inputs when reproducing a particular older attempt. No Swift compiler or OmniWM build was invoked.

## Window observations and controls

The window run made12 primary submissions (two properties × false/true/false × owner/foreign), one noncompositing submission before the layer comparison and two final false submissions: **15 total**. Additional responses are retained, not silently excluded. The final false submissions are not verified flag restoration; destruction of both test windows is the concrete cleanup. Owner and controller both exited0 after their quit acknowledgments.

The owner-side width control changed340→364→340. Color-control captures changed then restored the exact baseline normalized-RGBA SHA-256. All12 primary flag captures and all six layer captures share that baseline hash. Source [WindowProbe.m](sol/probes/WindowProbe.m) uses a real drawRect fixture and attaches private layers only after calibration. Screenshots include only the selected test PID/window ID. Sentinel conclusions cover recorded geometry/visibility, not captured pixels.

No getter established the gain-map flag values. The setters/commit provide no acceptance result in the exercised contract. Ordinary screenshots do not measure hardware gain maps or scanout; the owner case is not a positive control for gain-map acceptance. Thus unchanged captured pixels do not establish foreign denial, unchanged server flags, or an absence of every display effect.

## Contracts and static links

- The two window setters use ABI-equivalent void(transaction,uint32windowID,bool) declarations. They are not geometry, window-level or Space-membership setters.
- The new display capability uses bool(CGDirectDisplayID). Validated NSScreen CGRect/Boolean getters provide client geometry without fabricating server display-object pointers.
- The touch wrapper takes one Boolean and preserves a Mach transport status. Its private entitlement is com.apple.private.SkyLight.accessibility.ui. The diagnostic reply port was released by dropping its newly allocated receive right; no entitlement or protection setting was changed.
- The Swift trait is returned indirectly. [TraitProbe.m](sol/probes/TraitProbe.m) uses swift_allocBox and swift_release instead of guessing size or dereferencing authenticated value-witness pointers. The [Swift runtime allocation contract](https://github.com/swiftlang/swift/blob/main/include/swift/Runtime/HeapObject.h) supplies size/alignment and contained-value destruction.
- [Actual trait consumer](sol/live-consumer/REPORT.md), especially Consumer chain, traces matcher/failure-relation construction into WindowManager global configuration. This remains static mechanism evidence; the final arbitration behavior was not executed.
- [Hardware gate](sol/live-consumer/hw-report.md) and [identifier/ABI proof](sol/live-consumer/hw-identifiers.json) distinguish the device whitelist from per-display capability. Its bridge is genuinely variadic: first pointer in x0, three further pointers and null on the Apple arm64 variadic stack.

## Preserved unsuccessful attempts

pilot-01 failed to compile on a Rect typedef collision and an ARC constant-pointer cast. touch-01 failed on deprecated port cleanup before execution. windows-01 stopped before building because OmniWM had started. windows-02 stopped before controller creation because publication had not been established. The visible-occlusion event fixed actual readiness; no sleeps or polling were added. windows-03 then failed the pixel control with identical black captures, before any flag submissions. A real drawing view and delayed private-layer attachment fixed the calibration; those controls passed in windows-04. touch-02's partial diagnostics did not establish a generic reply match; touch-03 preserved the complete observed fields. No failed attempt is counted as successful API behavior.

## Product and report context

The [report assessment](sol/report-opportunities/REPORT.md), [SDK excerpts](sol/report-opportunities/sdk-snippets.txt), and [hashed inputs](sol/report-opportunities/context.json) separate real public API declarations, current OmniWM coverage and unmeasured benefit. The [original supplied report](sol/inputs/deep-research-report.md) is preserved unchanged as a historical claim source. Its opaque citations and September claims are not current-build test evidence.

[GitHub preflight](sol/github-preflight/REPORT.md) records the read-only freshness check. OmniWM remained at clean HEAD42a11f1497b6487f1792b0b3f61a45de59effc7c during this assessment. No source, settings, release, commit or remote action was performed.

Claude's new live-plan request failed at the provider before a technical review. The live phase used one independent Codex source/evidence reviewer and has no Claude agreement. The earlier accepted static reports remain intact and do not become live-test claims by association. Final review and integrity diagnostics live in the [shared task](../../../../../SharedMemory/tasks/20261104-macos-update-api-changes/README.md).
