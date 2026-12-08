# Deeper native ownership and resize investigation

Question: on macOS **27.2 build 26B5112a, arm64e**, can the new WindowManagement constraint model, AppKit resize anchors, or related options give OmniWM an external minimum-size override or a faster frame-write route?

The new constraint object records and transports three sizes. The tested publication path changes that object without changing a normal window's ordinary AX/native size limits. An ordinary client can retrieve stages, but this investigation did not establish access to another app's populated constraint model. No newly exposed bypass or faster external resize operation was established.

## Source and tool identity

Ghidra **12.1.4** performed all native disassembly/decompilation. WindowManagement used REA native provider Ghidra; AppKit used configured Ghidra headless with selected symbol intervals and external dependency loading disabled. Ghidra pseudocode is recovered output, not original source.

- WindowManagement: UUID `390CF083-4407-30D9-AA15-DF64BA368482`, SHA-256 `73a895eeaf2857caec40331d339a22efd7b1282e6cd265245d4cb60326335f83`, image base `0x18ee2d000`. Reused [immutable working copy](../../omniwm-opportunities/ghidra/inputs/WindowManagement).
- AppKit: UUID `3206139E-A0E3-3E2A-AD3F-C432C0554FD5`, SHA-256 `30e9f1439992185225c46d7c335786087ff3ec66d592cbff33fc7f8417a8ef92`, image base `0x18a3c2000`. Reused [working copy](../../omniwm-opportunities/ghidra/inputs/AppKit) and [isolated saved Ghidra project](../../omniwm-opportunities/ghidra/projects/AppKitFocusedIsolated.gpr).
- Gestures: mapped UUID `E690DF06-F328-3E64-805D-A04E861675BE`. Four selected 12-byte leaves were captured from an own-process loaded image; hashes in [option evidence](gestures-option-evidence.json) cover those bytes, **not the entire framework**. Four separate [saved projects](projects/) retain those bounded analyses.

[Final REA status](final-session-status.json) confirms the target is closed. All headless jobs exited successfully. SIP was enabled during these current tests; no protection settings were changed.

## Constraint ownership and publication

1. `_WMWindowConstraints.initWithMinSize:maxSize:preferredSize:` at `0x18ee378a8` stores the six incoming doubles; getters load the pairs at offsets `+0x08/+0x18/+0x28`. It performs no geometric clamp or content-to-frame conversion. Evidence `ev_80b321e1dc6c7d0b3d75897e88a2d1c098bbd4f37621c9e714c21cac3c63cfb4`; [instructions](windowmanagement-dossiers/18ee378a8.assembly.txt).
2. AppKit `_setTileMinSize:tileMaxSize:tilePreferredSize:` at `0x18a5313c4` passes the same six values to `SLSPackagesSetWindowConstraints`, then compares them with its own auxiliary `_wmWindow.windowConstraints`, constructs the new value object when different, and calls `setWindowConstraints:`. It does not resize the frame or rewrite public min/max properties. Evidence `gs_ca84fee8eef6c44264cae8a193f9aabf18b257c7f4b1f6e70ff596d07eecfe9b`; [instructions](appkit-producer-dossiers/18a5313c4.assembly.txt), [resolved shared-cache calls](producer-resolved-extra.json).
3. `_WMWindow.setWindowConstraints:` at `0x18ee386b0` compares equality and runs an update block. Its block copies/replaces the model object and marks property bit `0x100000000` dirty. Pending local/server property masks are drained into delegate callbacks after the update bracket. Snapshot construction/coding includes the constraint value when the corresponding valid-properties bit is set. Evidence `ev_54c1830b133a2c7f7d4db6a0ae38568271214432b418c4360dbb79847bbe7f90` and `ev_9687e3962863fe3ba6669f1fc1be65321d82e3bc71007d8955b2968883bc7550`; [full method index](WINDOWMANAGEMENT-EVIDENCE.md).
4. AppKit's window-model delegate at `0x18ad85954` builds an `actionForUpdatingWindow:updatedProperties:fences:` inside `performTransactionUsingBlock:` and adds the action. This establishes publication/transport, without establishing an ordinary third-party consumer's entitlement or geometry authority. [Instructions](appkit-deep-dossiers/18ad85954.assembly.txt), [block](appkit-deep-dossiers/18ad859c8.assembly.txt), [resolved calls](AppKit-deep-resolved-calls.json).

The producer is in an NSFullScreen category, but **does not require the window to be currently fullscreen**. The earlier static note's implication of fullscreen-only object existence is too broad. A real normal NSWindow had a populated model in the subsequent live fixture.

Its default values are already frame bounds upstream: `minFullScreenContentSize` at `0x18a5311b8` defaults through `_getConstrainedWindowMinSize:maxSize:`, raises the result against the border view's `minFrameSize` when supported, and rounds upward; `maxFullScreenContentSize` defaults through the same constrained-size helper. Explicit fullscreen property values use separate associated storage. `_tilePreferredSize` falls back to the current frame size outside fullscreen. [Default getter instructions](appkit-bound-source-dossiers/18a5311b8.assembly.txt), [max getter](appkit-bound-source-dossiers/18a531350.assembly.txt), [preferred getter](appkit-bound-source-dossiers/18b1570d8.assembly.txt), [selector resolution](AppKit-bound-source-resolved-calls.json). No additional content/frame conversion occurs inside the new value constructor or direct producer.

The root's [normal-window publication log](../resize/target-tiling-session.jsonl) independently records default model sizes `600×432 / 1000×832 / 800×600`. Publishing `100×100 / 200×200 / 150×150` changed the model, while public content minimum and native frame stayed unchanged. A subsequent foreign AX request for `400×300` still produced `600×432` and content `600×400`, even exceeding the newly published maximum. [Foreign AX result](../resize/ax-after-tiling-constraints.json). These observations establish that this metadata publication does not override ordinary native AX constraints in that fixture.

## Admission and foreign readout

`WMClientWindowManager.init` at `0x18ee2e72c` creates a serial queue. `stages` at `0x18ee2f9e0` expects the main thread, synchronously enters that queue, lazily creates the BSService connection, and calls the remote `retrieveStagesWithReply:`. `_connection` and `_serverProxy` assert queue ownership; they are unsafe to call arbitrarily on main. Endpoint construction identifies the appropriate user/service and wires client/server interfaces. This client-side trace is not proof of server permission for arbitrary window identifiers. [42-record REA bundle](windowmanagement-admission-evidence.json), [queue/endpoint selector and target resolution](windowmanagement-admission-resolved-calls.json).

The independent [ordinary-client experiment](../windowmanagement/README.md) successfully obtained two WMStage objects and stageFrames. It did not obtain foreign constraint values; the returned stage geometries were zero despite real screens. Fresh local model/snapshot objects supplied with a foreign identifier had nil constraints. `_WMWindow.initWithWindowIdentifier:` inserts a local object into a process-global weak map; the traced constructor does not fetch remote state. Evidence `ev_09ecc9ec5c042491a4712cd3106da93f2ce480eb0918528751e8530775677d6e`.

Hold/release tear-off tab methods enqueue client delegate callbacks for that drag lifecycle; no arbitrary foreign resize authority is shown. They were not activated. The server consumer's admission/enforcement logic remains outside this bounded investigation.

## Native tiled resize and anchors

The existing AX helper's special branch is gated by `_inFullScreen` and the receiver's `_fullScreenContentController`. It calls `performTileResizeToFit:acceptIncorrectSize:` with YES. That method already exists in the 26B5101f capture; it is not first observed in this update.

At `0x18b073054`, the acceptance flag skips requested-versus-computed-size mismatch handling. The successful path reshapes using the computed tile/content rectangles, updates native space spacers and related tiles, and does not promise the requested below-minimum dimensions. [Method instructions](appkit-fullscreen-dossiers/18b072e04.assembly.txt), [resolved space/tile calls](AppKit-fullscreen-resolved-calls.json), evidence `gs_67c0b3f04cfc96e9ddfff08b6cc0f1a5ed19ab33ff274b6f974b47be3495467c`. No fullscreen transition or native tiling mutation was tested.

`_doUpdateTilingConstraintsImmediately` can also invoke `space.updateTileShapeAndReshapeContents` when an overlay is showing, so it is broader than pure publication. The live fixture used the directly traced producer instead. Own-window anchor-content and size-only flag round trips are recorded in [other-candidate tests](../other-candidates/README.md); they do not expose an external frame mutation path. No measured new API speedup follows from them.

## Pure gesture option leaves

All four getters are exactly `mov w9,#constant; str x9,[x8]; ret`. They write a raw option value through a Swift indirect result pointer; assuming a C integer return would be wrong. The getters were **not invoked**.

| Getter | Unslid address | Stored raw value |
| --- | --- | --- |
| PanComponentV2.Options.ignoreFailedPoints | `0x1966e6144` | 2 |
| EdgePanComponent.Options.disableBackProjection | `0x1966e0990` | 2 |
| ScrollPanComponent.Options.preferNonAcceleratedScrollingDelta | `0x1966ede7c` | 4 |
| GestureRelationOptions.requiresCommonEvents | `0x196867624` | 1 |

[Capture identity/source](gesture-code-capture.json), [raw capture helper](CaptureGestureCode.m), [Ghidra instructions/pseudocode/evidence IDs](gestures-option-evidence.json), [raw dossiers](gesture-dossiers/). The runtime addresses supplied by the earlier lookup included cache slide `0x13d3c000`; the table subtracts it. These are static bit assignments, not tested gesture semantics or latency improvements.

## Coverage and limits

[AppKit evidence index](APPKIT-EVIDENCE.md) links 16 new selected method dossiers; [WindowManagement index](WINDOWMANAGEMENT-EVIDENCE.md) links 36 analyzed functions within the 42-record bundle. Prior anchor/clamp studies are retained in [earlier evidence](../../omniwm-opportunities/ghidra/FINDINGS.md). Shared-cache selector/trampoline resolution uses [a compiled own-process helper](ResolveCacheAddresses.m); it reads local mappings and never attaches to another process. Runtime method encodings for safe own-model inspection are saved in [model-getter-encodings.txt](model-getter-encodings.txt).

AppKit method boundaries are next distinct text symbols, can omit shared tails, and sometimes produce PAC/bad-instruction decompiler warnings. Exact assembly, UUID/hash identity and separately resolved calls carry the conclusions; inferred C signatures do not. No complete WindowManager server audit, fullscreen behavior test, gesture activation, or real-app performance improvement is claimed. Raw snapshots and OmniWM code were not edited.

