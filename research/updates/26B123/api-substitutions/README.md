# SIP-enabled private API substitution assessment, build26B123

The strongest still-unused candidate is a private ScreenCaptureKit single-window lookup for an eligible uncached drag preview. Current OmniWM still calls public SCShareableContent.excludingDesktopWindows(true,onScreenWindowsOnly:false) at PreviewCaptureCoordinator.swift:69 and caches/coalesces the full result. DragGhostController.captureWindowImage reaches it at107; ResizeOverlayController shares that capture helper at51. This affects asynchronous preview discovery, not native foreign-window resize speed or every animation frame.

## Candidate and evidence

Private +[SCShareableContent fetchWindowForWindowID:withCompletionHandler:] can return one SCWindow by ID. Public bulk discovery is documented by Apple: https://developer.apple.com/documentation/screencapturekit/scshareablecontent/getexcludingdesktopwindows(_:onscreenwindowsonly:completionhandler:). Its exact public ObjC declaration is retained in evidence/public-header-excerpt.txt.

A prior controlled test on macOS27.2 build26B118, Mac16,9, SIP enabled and existing Screen Recording permission measured100 rotated warmed iterations. Full discovery median13.391ms; private own-window lookup7.790ms, paired median saving5.648ms, faster100/100. Foreign-window lookup also succeeded100/100, median7.781ms and paired saving5.582ms. Three warmup iterations were discarded in that original protocol. These are warmed API lookup measurements applied to a potential OmniWM cache miss, not measured first-ever process startup or first-visible-preview latency.

The ordinary capture from the fetched owned SCWindow produced pixel-identical images20/20 against the enumerated owned-window fixture using the drag-ghost configuration. Foreign metadata matched, but the pixel comparison was not a foreign-app image benchmark. No new capture or permission request was performed in this assessment.

Current metadata-only inspection confirms the private class method exists on27.2 build26B123 with SIP enabled, encoding v28@0:8I16@?20. It loaded ScreenCaptureKit in a disposable Python process and used public ObjC runtime metadata functions; it never invoked the private method. Thus current presence/encoding is established, but current performance, callback behavior and permission success have not been remeasured. A bounded static cache parse initially resolved only the class; that incomplete attempt is not the method-presence proof.

## Limits and priority

Prior26B118 probes found the private lookup only returned ordered-in windows on the current Space. An ordered-out window remained available to full enumeration but the private lookup returned-3812. Keep public bulk discovery for Overview, hidden/other-Space cases and unavailable lookup results; preserve existing windowsByToken caching and discoveryTask coalescing. Do not replace a bulk request with one private fetch per window.

Batch measurements used1,4,8,16 requests and found serialized roughly7.5ms-per-fetch cost; exact two-window crossover was inferred rather than measured. The headline saving is about5–6ms in discovering one eligible uncached preview window. Adding separate discovery/capture medians does not establish a measured32→26ms end-to-end or presentation result.

Other useful private paths are already in current code: SLSGetWindowBounds for fast geometry, SLSCopyWindowProperty for title lookup, private exact-window SLPS front/key operations, side-connection SLSWindowQueryWindows for drag identity, and same-size SkyLight placement of owned tab rails. Historical26B118 A/B reduced five-drag handler work61.3→43.8ms and eliminated sampled main-connection waits; those changes are already integrated. Existing public AX readback verifies accepted native geometry and should not be replaced merely with compositor geometry.

No new AX/focus replacement was proven. A private movement path is already used for parking/owned surfaces, but ordinary client AXPosition has native/AX echo and final-settlement contracts. The old live border replacement through SkyLight regressed after mixed AppKit size changes triggered display synchronization. Private AX observer registration discards result codes required by current installer ownership/rollback; it is not an equivalent automatic substitution. The public screenshot-selection inventory retains behavior that the prior private query missed. New synthetic native input resizing is measured slower than AX on26B123; see ../synthetic-resize/README.md.

Priority: remeasure single-window preview lookup on26B123, then consider the narrow single-preview change if the saving and coverage hold. There is no product implementation or claimed current-build speedup in this assessment. Swift6.5-dev remains pinned; no Swift compiler or manager process was launched. Independent current-source and raw-result checks confirmed the cache-miss reachability and historical arithmetic and narrowed the pixel/batch/end-to-end claims.

Evidence: evidence/26B118-result-warm.json and evidence/26B118-interleaved-raw.tsv retain old actual test results; evidence/26B118-ledger-excerpts.txt retains exact SIP/build context. evidence/26B123-metadata-only.json is current presence-only evidence. Current source snapshots and hashes are separate. The earlier primary evidence remains unchanged in SharedMemory; these selected copies have identical bytes.
