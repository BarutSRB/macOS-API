# Independent outcome review of final resize probe 04

This is an offline review of the root's completed `probe-04` JSON, frozen v4 driver and retained context. No test, API call, app launch, compiler, benchmark or helper was run by this reviewer. [Exact input hashes and condensed fields](probe-04-outcome-check.json) bind the reviewed scratch inputs; the root retains the complete probe evidence separately.

Context recorded by that run: macOS **27.2 build 26B123**, SIP **enabled**, Objective-C/C fixtures only, controller AX trust **true**. Fixture PID **29102** and controller PID **29103** have distinct SkyLight connections. Target windows **179/180** share fixture PID 29102; window **181** is the unchanged sentinel. This is two-window same-target-process coverage, not a mixed-PID or all-application result.

## Actual outcomes

| Operation | Observed native outcome |
|---|---|
| Foreign public AX size grow | Both accepted native frame sizes **713×527 / 829×613**, content and last-draw bounds **713×495 / 829×581**, matching independent server sizes. Both setter returns are zero; sentinel unchanged. |
| Foreign public AX size shrink | Both accepted native frame sizes **503×337 / 547×379**, content and last-draw bounds **503×305 / 547×347**, matching server sizes. Both setter returns are zero; sentinel unchanged. |
| Owning native setFrame control | Both requested grown native sizes/content/draw bounds applied; sentinel unchanged. |
| Foreign `SLSSetWindowShape` | Both returns **0**, but native frame/content sizes stayed at **620×450 / 640×470** and **620×418 / 640×438**. No equivalent native resize observed before the configured observation deadline. |
| Foreign transaction shape, one commit containing both window records | The SLS bounds query reports requested sizes **713×527 / 829×613**, while CGWindowList and native content geometry remain at baseline. No equivalent native resize observed. Setter/commit contracts are void, so submission is not an acceptance status. |
| Foreign transaction locked bounds, both window records | Submitted; no equivalent native resize observed. No error code was read from the void setter/commit. |
| Foreign list locked bounds, count two | Submitted; no equivalent native resize observed. Current call contract is void; the historical catalog's alleged error return is not used here. |
| Owning direct shape / transaction shape | No equivalent native resize observed; direct shape returns **[0,0]**. Own direct shape transiently changes CGWindowList geometry to **713×527 / 829×613 at (0,0)** in observation 0, returning to baseline in observation 1. Native frame/content/draw stay at baseline throughout. This positive lower-level effect prevents calling the operation a no-op or proven foreign-caller OS denial. |
| External native WindowManagement tiling transaction | Submitted for a real published model identifier, no observed native resize. Submission has no acceptance acknowledgement. |
| Owning native Fill control | Native frame, content and drawing size changed together. The retained control explicitly establishes a size change during Fill, not final animation completion. |

Every private case records `native_resize_applied: false`, `sentinel_unchanged: true`, a configured **2-second observation deadline**, and `deadline_reached_without_native_resize: true`. Each retains two geometry observations; the target resize-event counts do not change between those two observations. This does not establish that no callback occurred at any earlier unobserved instant. Public AX grow/shrink and own native frame/Fill controls report successful native changes, not merely successful submission.

The v4 driver's success predicate checks actual target native frame size, content frame, content bounds and last-draw bounds, plus independent server sizes. It allows observations to converge after the setter acknowledgement; the first grow observation had only one server size updated, and success was reported only once both were reflected. This is the right distinction between a returned setter call and equivalent completed geometry for this bounded fixture.

For all four **foreign** families, CGWindowList bounds stay at baseline in every retained observation. The **own direct-shape** positive lower-level control differs: observation 0 records window 179 at `{X:0,Y:0,Width:713,Height:527}` and window 180 at `{X:0,Y:0,Width:829,Height:613}`; observation 1 returns both to their original server rectangles. Their AppKit native frame, content and last-draw bounds remain at baseline in both observations.

Other lower-level query effects are also explicit: foreign transaction-shape reports the requested dimensions through `SLSGetWindowBounds` in both observations while CGWindowList and native dimensions remain unchanged. Foreign direct shape changes the SLS query origins to `(0,0)` without changing its reported sizes. Some auxiliary `SLSGetOnscreenWindowBounds` statuses/coordinates also change. These observations establish that private shape calls can have lower-level geometry effects. They do not establish equivalent native content reflow or pixels presented on screen. The negative result must stay specific to native content resizing; it is not evidence that every server, presentation, shape, event or property field stayed unchanged.

The run records `completed: true`; both newly owned processes received quit requests and exited **0**. Both retained stderr files are empty. Source hashes, reused binary identities and current context are retained by the root; no product runtime change is implied by these fixture results.

## Alignment with static touch evidence and recommendation

The [14-function static study](REPORT.md) and its [paired comparison](results-complete/comparison.json) remain consistent with these results: selected direct-touch calls configure structural gesture/event regions, bounds paths or properties, and named server consumers retain explicit rights checks. The selected bodies match between 26B118 and 26B123 under the retained comparison; shared external identities remain partly unresolved. None of those static observations establishes an unrestricted batch native content-size endpoint, and no touch input was executed by the probe.

There is no actionable evidence here to replace OmniWM's public AX size path with the tested private families. Keep AX for native foreign-window resizing. The tested direct shape operation is callable with SIP enabled and returns success even for a foreign target, yet it fails the equivalent-native-resize criterion in this fixture; classify that outcome accurately rather than calling it SIP-restricted or OS-denied. Other private submissions likewise establish no proven SIP-disable requirement or proven ability to override foreign ownership rights.

This is a capability decision, not a speed ranking. No candidate demonstrated equivalent native sizing to benchmark, no latency improvement was measured, and neither the two-second negative deadline nor early submission return is a performance result. No additional experiment is required to support keeping the existing implementation within this tested scope.
