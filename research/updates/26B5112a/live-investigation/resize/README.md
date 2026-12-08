# Controlled native resizing on 26B5112a

Tested 2026-10-14: macOS 27.2 build **26B5112a**, SIP **enabled**. The target and controller are separate newly compiled arm64 processes. The retained system-cache evidence is arm64e. Ordinary AX trust returned true. No protections, settings, user windows, or OmniWM source were changed.

**Result:** normal foreign AX size requests clamp to the target's real minimum/maximum. The new tiling-constraint metadata can be changed independently without changing that ordinary AX enforcement. Existing in-process native setters can resize this controlled NSWindow below its declared minimum and execute drawing at the smaller content bounds.

## Results

| Operation | Request / setup | Actual accepted state |
| --- | --- | --- |
| Foreign `AXSize` setter | Frame 400×300; content minimum 600×400 | Setter returns success; AX and target both report frame 600×432, content/draw bounds 600×400. |
| Foreign `AXSize` above maximum | Frame 1200×900 | Frame 1000×832, content 1000×800. This first run uses the transparent ProbeWindow wrapper. |
| Local `setFrame:display:` | Frame 400×300 | Genuine NSWindow frame 400×300, content and draw bounds 400×268; declared minimum unchanged. |
| Local `setContentSize:` | Content 400×300 | Genuine NSWindow content/draw bounds 400×300, frame 400×332; declared minimum unchanged. |
| Local `accessibilitySetSizeAttribute:` | Frame 400×300 | Frame 600×432, same clamp as foreign AX. |
| Custom app enforcement | ProbeWindow subclass explicitly clamps its own `setFrame:display:` | Local request 400×300 remains 600×432. Application policy can still impose a limit. |
| New model values before intervention | Ordinary nonfullscreen NSWindow | `_WMWindow.windowConstraints` reports min 600×432, max 1000×832, preferred 800×600. |
| Direct own tiling publication | `_setTileMinSize:tileMaxSize:tilePreferredSize:` with 100×100 / 200×200 / 150×150 | New constraint object reports those exact values. Native content minimum, frame, and draw bounds stay unchanged. |
| Foreign AX after that publication | Frame 400×300 | Still 600×432, even though the new metadata says max 200×200. Full-screen state remains false. |

The new values are observed model state, not synthetic values merely constructed in a detached object. The fixture obtains its actual `NSWindow._aux` receiver, checks the object-typed `_wmWindow` ivar, and calls the actual constraints getters. Runtime type encodings are checked for this publication/readout path. Ghidra independently traced the producer and its own-window SLS publication. See [the deeper Ghidra evidence](../ghidra/).

The AppKit producer starts from full-screen tiling size helpers. Their defaults can mirror ordinary frame limits, which explains the metadata on this nonfullscreen window. It is inaccurate to claim the object exists only in full screen. These values nevertheless have separate authority from ordinary AX minimum enforcement, demonstrated by the deliberately contradictory limits above.

`AXMinSize` and `AXMaxSize` returned `kAXErrorAttributeUnsupported` (−25205) on this target despite its real limits. This is a concrete missing-metadata scenario; the WindowManagement client investigation did not establish an external read route to these new values. [Client access results](../windowmanagement/README.md).

The local `setContentSize:` observation is narrower than the general minimum-enforcement wording in Apple's documentation. The genuine NSWindow control repeats the result, so it is retained as build-specific empirical behavior. It does not establish behavior for Auto Layout-heavy apps, Chromium, other toolkits, or custom resize overrides. No injection or app-specific product integration was attempted.

## Timing and evidence limits

Eighty accepted foreign AX size writes alternated 700×500 and 701×501. Every setter and subsequent getter succeeded, and every observed size matched its request. The genuine NSWindow run measured median **0.285 ms**, p95 **1.356 ms**, maximum **3.484 ms** for the setter call. A fresh end-to-end reproduction measured median **0.282 ms**, p95 **2.314 ms**, maximum **4.362 ms**. All samples, including warmup/tail effects, are retained.

These are responsive fixture size-setter timings, excluding the following readback. They are not full position-plus-size operations, browser timings, new-API speedups, display presentation latency, or frame-rate measurements. The draw callback records execution and native content bounds; an explicit display pass in state collection establishes app-side drawing, not pixels reaching the screen. Accepted resize notifications can outnumber drawings because the app coalesces display work.

No code changes to OmniWM's AX workers, frame ledger, size learning, or animation were justified by these measurements.

## Reproduce and audit

Run only when controlled live testing is requested:

```sh
python3 rerun.py --output /absolute/path/to/a-new-results-directory
```

[rerun.py](rerun.py) compiles these sources, starts a new target, verifies its PID through actual IPC completion, runs foreign and local tests, saves all results, and closes only its own target. It refuses an existing output directory. Result deadlines bound external operations; no sleep establishes readiness or success.

- [ResizeTarget.m](ResizeTarget.m), [AXResizeProbe.m](AXResizeProbe.m): current fixture/controller. Anchor calls and the local accessibility call use previously established current-build ABIs with narrower guards than the publication path; not every private call performs a full runtime encoding comparison.
- [target-native-session.jsonl](target-native-session.jsonl), [ax-native-below-minimum.json](ax-native-below-minimum.json), [ax-native-accepted-benchmark.json](ax-native-accepted-benchmark.json), [native-benchmark-summary.json](native-benchmark-summary.json), [native-provenance.json](native-provenance.json): genuine NSWindow control, produced by preserved [v2 source](ResizeTarget-v2.m) / binary.
- [target-tiling-session.jsonl](target-tiling-session.jsonl), [ax-after-tiling-constraints.json](ax-after-tiling-constraints.json), [tiling-provenance.json](tiling-provenance.json): exact new-object publication versus ordinary AX clamp.
- [target-session.jsonl](target-session.jsonl), [v1 source](ResizeTarget-v1.m), [v1-provenance.json](v1-provenance.json): initial transparent wrapper, above-maximum case, custom enforcement, and own-anchor geometry cases. Wrapper and genuine NSWindow results agree where compared.
- [Fresh reproduction](reproduction-01/conclusions.json), [raw native events](reproduction-01/native/target.jsonl), [build results](reproduction-01/build.json), [provenance](reproduction-01/provenance.json): complete automated replay passed; target exit 0.

An independent source/result review checked actual native bounds, fixture identity, private-call contracts, timing statistics, and source/binary hashes. No confirmed defect in these recorded conclusions was found. All root-owned targets exited through explicit quit commands; no running window manager or user app was stopped.
