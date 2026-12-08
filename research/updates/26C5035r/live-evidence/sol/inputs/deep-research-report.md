# macOS 27 Golden Gate: Technical Opportunity Report for OmniWM

## Executive summary

**Release status matters here.** As of **Saturday, 12 September 2026**, macOS 27 Golden Gate is **not yet generally available**: Apple says the public release begins **14 September 2026**. The current developer document is therefore the **macOS 27 Golden Gate RC Release Notes**, not a post-GA release-note revision. This report treats the RC as the shipping baseline, while flagging private-API conclusions for revalidation against the 14 September build. citeturn19view0turn20search1

The most important conclusion is that **macOS 27 does not appear to give third-party tiling window managers a new public API for manipulating arbitrary application windows, native Spaces, Mission Control, Stage Manager groups, or the WindowServer**. Apple’s macOS 27 developer overview instead concentrates on App Intents, Foundation Models/Core AI, AppKit UI/input modernization, Metal/media and related platform work; the RC notes contain window-management bug fixes rather than a new window-management framework. Consequently, OmniWM’s fundamental architecture remains sound: public Accessibility APIs for external-window manipulation, public display/input APIs where available, and carefully isolated private SkyLight functionality where OmniWM needs capabilities Apple does not expose. This is an inference from Apple’s published macOS 27 material rather than a guarantee that no undocumented API exists. citeturn19view3turn19view4turn24search0

For OmniWM specifically, the highest-return macOS 27 work is **compatibility hardening rather than a rewrite**. Your codebase is already unusually well positioned: it has a single-writer reactive pipeline, AX observers and frame ledgers, private SkyLight wrapped behind resolvers, a display-reconfiguration layer, CGEvent-based input, raw multitouch support, diagnostics, animation infrastructure and macOS-version-sensitive features. OmniWM currently requires Apple Silicon, macOS 26+, Accessibility and Input Monitoring, with Screen Recording optional; macOS 27 itself is now Apple-silicon-only, so OmniWM’s hardware baseline already matches the new OS. fileciteturn14file0L2-L2 fileciteturn15file0L6-L25 citeturn19view2

My top recommendations are:

1. **Ship an explicit macOS-build capability matrix and kill switches for every private API path** before calling the release fully supported. Yabai’s Golden Gate beta experience is direct evidence of why: its private Dock integration required moved offsets and changed signatures during macOS 27 development. OmniWM does not use Yabai’s scripting-addition architecture, but it has the same general risk class because it dynamically resolves private `SLS*` APIs and uses other private frameworks. fileciteturn16file0L2-L2 fileciteturn27file0L2-L8
2. **Harden multi-display topology and animation timing for 5K/120-Hz ultrawides.** macOS 27 explicitly adds higher ultrawide modes such as 5K at 120 Hz and promises persistent display arrangements after reconnect. Apple also fixed an RC issue involving two identical displays. This directly affects OmniWM geometry, monitor identity, reconnect, workspace restoration, animation cadence and border surfaces. citeturn19view2turn20search1
3. **Add App Intents as a first-class command transport** for actions such as focus, move, resize, switch workspace and select layout. macOS 27 substantially expands App Intents with schemas, View Annotations and an App Intents Testing framework. The implementation should feed the same semantic command path as CLI/hotkeys rather than bypassing OmniWM’s single-writer pipeline. citeturn27view5
4. **Modernize OmniWM-owned UI, not the external-window engine, around macOS 27 AppKit:** gesture recognizers, improved keyboard navigation, state restoration and `NSViewCornerConfiguration`. Apple explicitly recommends gesture recognizers over old tracking-loop patterns and provides concentric corner APIs. citeturn19view5turn27view3turn27view4
5. **Build an automated macOS 27 VM regression lab.** New `VZMacGuestProvisioningOptions` can provision a fresh virtual Mac without manually stepping through Setup Assistant, while new DiskImageKit layered sparse images make disposable test machines much cheaper to clone and reset. It will not replace physical multi-display/trackpad testing, but it is highly valuable for AX/TCC/startup/Space smoke testing. citeturn27view0turn27view1turn27view2
6. **Do not invest in eGPU-specific macOS 27 behaviour.** Apple supports macOS 27 only on Apple-silicon Macs, while Apple’s eGPU support documentation requires an Intel Mac with Thunderbolt 3. There is therefore no supported macOS 27/eGPU intersection to optimize. citeturn19view2turn17search0

For distribution, the recommendation is equally strong: **keep the full OmniWM as a Developer-ID-signed, hardened-runtime, notarized, non-sandboxed application.** The current binary uses private APIs, so a full-featured Mac App Store build conflicts with App Review guideline 2.5.1, which permits only public APIs; Mac App Store apps must also be sandboxed. A separate “OmniWM Lite” public-API-only build is possible to investigate, but it would need all SkyLight, private Accessibility, MenuBarClientCore and raw-private-multitouch dependencies removed from the submitted binary and would have a materially smaller feature set. citeturn16view0turn15search0turn14search0turn14search7

## What macOS 27 changes for a window manager

The table separates **changes that materially alter OmniWM’s engineering assumptions** from macOS 27 features that are merely adjacent.

| Area | macOS 27 change / status | Consequence for OmniWM |
|---|---|---|
| **Window management / WindowServer** | Apple’s RC notes list a resolved Window Management bug where a window could be lost when exiting fullscreen through Mission Control. I found no newly documented public API for arbitrary external-window, Spaces, Stage Manager or WindowServer manipulation. citeturn23search0turn24search0turn19view4 | Preserve AX + private-SkyLight architecture. Add a focused regression suite around fullscreen/Mission Control and resynchronization after native-space changes. |
| **Spaces** | No new public Spaces-control API appears in Apple’s macOS 27 developer material. OmniWM currently obtains native topology through dynamically resolved private functions such as `SLSCopyManagedDisplaySpaces` and `SLSGetActiveSpace`. citeturn19view4 fileciteturn27file0L2-L8 | Treat Spaces as a private-capability backend. Never let a failed SkyLight symbol take down the core WM; offer degraded AX-only behaviour where possible. |
| **Displays** | Higher ultrawide resolutions, explicitly including **5K at 120 Hz**, plus OS persistence of display arrangements after reconnect. The RC also contains a fix for problems connecting two identical displays. citeturn19view2turn20search1 | Test high-Hz timing, very-wide logical coordinate spaces, reconnect restoration, duplicate display models and changing scale factors. |
| **Hardware baseline** | macOS 27 supports Apple-silicon Macs only. citeturn19view2 | OmniWM already requires Apple Silicon, so no new architecture port is required; 27-specific binaries can drop any hypothetical Intel compatibility branches. |
| **External GPU** | Apple’s eGPU support requires an Intel Mac, while macOS 27 requires Apple Silicon. citeturn17search0turn19view2 | No macOS 27 eGPU roadmap item is warranted. Test multiple displays driven by integrated Apple-silicon GPUs instead. |
| **Input in OmniWM-owned UI** | Apple recommends AppKit gesture recognizers and dedicated view/control APIs instead of `mouseDown:` tracking loops; macOS 27 also adds modern AppKit behaviours around keyboard navigation/status-item interaction. citeturn19view5turn27view4 | Adopt `NSGestureRecognizer` for Overview, bars, command palette, drag handles and other OmniWM windows. This **does not replace global CGEvent taps**. |
| **Global input** | No macOS 27 public replacement surfaced for a WM’s global CGEvent-tap use case or for global raw trackpad gesture streams. OmniWM currently depends on Input Monitoring for some global input and its raw multitouch path can report `MultitouchSupport` unavailable. fileciteturn25file0L1-L12 fileciteturn22file0L2-L14 | Keep event taps; make private raw multitouch strictly optional and capability-gated. |
| **Accessibility** | macOS 27 adds user-facing VoiceOver/image-description and captioning improvements, but Apple has not announced a replacement for the AXUIElement/AXObserver model used by external window-management utilities. citeturn19view2turn21search7 | No core AX rewrite. Improve accessibility of OmniWM’s own UI and continue aggressively testing AX behavioural regressions. |
| **App Intents / automation** | macOS 27 expands App Intents with entity/intent schemas, View Annotations and an App Intents Testing framework; Siri can invoke app actions through those integrations. citeturn27view5 | High-value new public integration: expose OmniWM commands to Siri/Shortcuts/system automation while routing execution into existing semantic command machinery. |
| **AppKit appearance** | Refined Liquid Glass, updated window shapes and `NSViewCornerConfiguration`/`.containerConcentric` for container-aware corner radii. citeturn19view1turn27view3turn27view4 | Make borders, previews and OmniWM-owned overlays visually adaptive rather than encoding a fixed radius. |
| **Performance** | Apple markets Golden Gate as more responsive but its specific published performance examples concern AirDrop, network browsing and Safari rather than the WindowServer. citeturn19view1 | Do **not** assume AX/window mutations became faster. Benchmark event→layout→AX→observed-frame latency yourself. |
| **Virtualization** | New macOS guest provisioning, DiskImageKit layered images, networking/USB additions and expanded virtualization capabilities. citeturn19view6turn27view0turn27view1 | Major testing opportunity: reproducible disposable macOS 27 regression guests. |
| **Security** | RC notes state that selected system processes enforce stricter TLS requirements in 27.0. Apple continues to require hardened runtime for notarization uploads. citeturn24search1turn14search7 | Use normal `URLSession`/modern TLS for update infrastructure and keep the notarized release pipeline. No reason to weaken hardened runtime for WM functionality. |

There is also a useful signal from other WM users and maintainers. A macOS 27 beta discussion complained that native tiling still does not address complex multi-window desktop workflows, while a contemporary Hacker News discussion praises predictable stack navigation alongside native workspaces. These are anecdotal, but they support continuing to differentiate OmniWM around **persistent layouts, stacks/scrolling workspaces and fast keyboard-driven navigation**, rather than trying to imitate Apple’s basic native tiling. citeturn22search7turn22search18

Yabai’s community has separately run into the visual problem of hard-coded feedback corner radii as Golden Gate changes window geometry; one issue proposes making the radius configurable. Apple’s own solution for *an app’s own views* is better than hard-coding a community-reported numeric radius: use container-concentric AppKit corners where possible and expose an override where OmniWM must draw around somebody else’s window. fileciteturn26file0L2-L10 citeturn27view3turn27view4

## OmniWM enhancement map and implementation design

OmniWM’s existing design is a good fit for incremental adoption. The current architecture sends AX observers, SkyLight events, hotkeys, CGEvent taps, display changes and semantic commands through an intake/reconciliation pipeline with a controlled state-mutation point; the display observer already listens for `NSApplication.didChangeScreenParametersNotification` and debounces topology sampling by 100 ms. fileciteturn14file0L2-L2 fileciteturn20file3L40-L51 fileciteturn21file0L2-L10

```mermaid
flowchart LR
    H["Hotkeys / CGEvent taps"] --> I["EventIntake"]
    G["Global/private multitouch"] --> I
    AI["macOS 27 App Intents"] --> I
    D["Display / Space notifications"] --> I

    I --> W["WorldStore / reconciliation"]
    W --> L["Niri + Dwindle layout engines"]
    L --> P["EffectPlan"]

    P --> AX["Public AX backend\nmove / resize / focus"]
    P --> SL["Private SkyLight backend\nSpaces / low-level events"]
    P --> S["OmniWM surfaces\nborders / overview / bars"]

    C["macOS build capability matrix"] -. gates .-> SL
    C -. gates .-> G
    C -. gates .-> S

    S --> AK["macOS 27 AppKit\ngestures + concentric corners"]
    VM["macOS 27 Virtualization test lab"] -. validates .-> I
    VM -. validates .-> AX
    VM -. validates .-> C
```

The key design principle is **“new transports, same semantics.”** App Intents, a macOS 27 gesture in an OmniWM overlay or an IPC command should all produce the same command/intake representation. None should mutate an `AXUIElement` or workspace model independently.

### Proposed enhancements

| Enhancement | Concrete OmniWM change | Required APIs/frameworks | Feasibility | Complexity | Main risk | Priority |
|---|---|---|---|---|---|---|
| **Per-build private-API capability matrix** | Probe each private feature at launch; map `OSVersion + build` → supported capabilities; disable only failing feature; include results in diagnostics. | `dlopen`/`dlsym`, existing SkyLight resolver, `ProcessInfo.operatingSystemVersion`, AX probes | Very high | M | False-positive capability tests | **P0** |
| **Golden Gate Space/WindowServer compatibility layer** | Gate `SLSCopyManagedDisplaySpaces`, active-space queries and private window-ID conversion individually rather than assuming “SkyLight works.” OmniWM already dynamically resolves SLS functions. fileciteturn27file0L2-L8 | SkyLight private APIs; public AX fallback | High | M | Private API drift | **P0** |
| **5K/120-Hz + reconnect display hardening** | Add topology stabilization, duplicate-display test fixtures, refresh metadata and geometry tests for very-wide/high-Hz monitors. Apple explicitly adds 5K/120-Hz ultrawide support. citeturn19view2 | `NSScreen`, CoreGraphics display APIs; optionally `CGDisplayRegisterReconfigurationCallback` | Very high | M | Transient topology states | **P0** |
| **Fullscreen/Mission Control reconciliation** | On `activeSpaceDidChange`, fullscreen exit and CGS frame bursts, verify window existence/space membership; repair stale identity instead of trusting old topology. Apple fixed a related fullscreen/Mission Control loss bug in RC. citeturn23search0 | `NSWorkspace`, `AXObserver`, existing SkyLight read path | Very high | M | Event ordering/echoes | **P0** |
| **Adaptive border/preview geometry** | Add `border.cornerRadius = automatic | value`; use concentric corners on OmniWM-owned views and avoid assuming one global external-window radius. citeturn27view3turn27view4 | AppKit `NSViewCornerConfiguration`, QuartzCore | Very high | S | Matching third-party window shapes remains approximate | **P0/P1** |
| **Refresh-aware animations** | Drive viewport/border animation from real display cadence/timestamps; stop assuming a 60-Hz presentation interval when connected to a 120-Hz ultrawide. | Core Video/Core Animation/CoreGraphics display metadata | High | M | Cross-display timing and main-thread contention | **P1** |
| **OmniWM App Intents** | Expose focus/move/resize/layout/workspace actions; implement workspace/layout entities; route `perform()` into existing command intake. | AppIntents, App Intents Testing | Very high | M | Privacy if arbitrary window titles become indexed | **P1** |
| **Stage Manager coexistence mode** | Do not attempt private Stage Manager manipulation; add configurable per-display reserved edge/inset and conflict-aware placement, with “Off/Left/Right” initially. | Existing layout geometry, `NSScreen` | High | S–M | No documented Stage Manager control API | **P1** |
| **Modern overlay gestures** | Replace custom tracking loops in OmniWM-owned windows with `NSPanGestureRecognizer`, click/control events, keyboard navigation; keep global gestures separate. citeturn19view5turn27view4 | AppKit | High | S–M | Mixing local/global gesture states | **P1** |
| **Automated Golden Gate VM lab** | Provision test accounts automatically; keep a read-only base OS image with per-run overlays; bootstrap OmniWM and execute smoke suites. citeturn27view0turn27view1turn27view2 | Virtualization, DiskImageKit | Very high | M–L | VM cannot validate physical display/trackpad behaviour | **P1** |
| **Natural-language layout command** | Optional “Arrange windows…” command maps text to a constrained `EffectPlan`, preferably on-device, never executing unconstrained model output. | FoundationModels + existing command catalog | Medium | L | Nondeterminism/privacy | **P2** |
| **Public-API-only / App Store flavour** | Compile out every private API/framework and offer reduced AX-based feature set. | App Sandbox, AppKit, Accessibility, public input APIs | Technically worth prototyping; product trade-off large | L | Lost Spaces/raw-input/Hidden-Bar features; review constraints | **P2** |

Complexity here is **S ≈ 1–3 person-days, M ≈ 4–8, L ≈ 9–20**, including tests but excluding external App Review time.

**Private API hardening should build on your existing work rather than create another abstraction tree.** OmniWM already resolves `SLSCopyManagedDisplaySpaces` dynamically and has private-API health diagnostics. Yabai’s macOS 27 beta experience shows private layouts/signatures can move between OS builds; although its Dock-injection implementation is substantially more invasive than OmniWM’s read-oriented SkyLight topology path, the lesson is still to make private capabilities independently disposable. fileciteturn27file0L2-L8 fileciteturn27file2L23-L30 fileciteturn16file0L2-L2

A suitable shape is:

```swift
struct PlatformCapabilities: Sendable {
    var managedSpaces: Bool
    var activeSpace: Bool
    var privateWindowID: Bool
    var rawMultitouch: Bool
    var hiddenBarConcealment: Bool
}

func probeCapabilities() -> PlatformCapabilities {
    PlatformCapabilities(
        managedSpaces: resolve("SLSCopyManagedDisplaySpaces") != nil
            && smokeTestManagedSpaces(),
        activeSpace: resolve("SLSGetActiveSpace") != nil,
        privateWindowID: smokeTestPrivateAXWindowID(),
        rawMultitouch: smokeTestMultitouchSupport(),
        hiddenBarConcealment: smokeTestMenuBarClient()
    )
}

// Feature code does not infer one capability from another.
guard capabilities.managedSpaces else {
    return .degraded(reason: .nativeSpaceTopologyUnavailable)
}
```

That is stronger than a simple `if #available(macOS 27, *)`: **private APIs should be gated by observed capability, not OS marketing version**.

For display handling, OmniWM’s current observer already uses AppKit’s display-change notification and a 100-ms debounce. Apple documents that notification as being posted when attached display configuration changes; CoreGraphics also offers `CGDisplayRegisterReconfigurationCallback` for local display reconfiguration callbacks. fileciteturn21file0L2-L10 citeturn28search0turn28search1

I would change the current “one debounce, one authoritative sample” model into **stabilized sampling**:

```swift
actor DisplayTopologyStabilizer {
    private var last: DisplaySnapshot?
    private var equalSamples = 0

    func accept(_ snapshot: DisplaySnapshot) -> DisplaySnapshot? {
        guard snapshot.isUsable else { return nil }

        if snapshot == last {
            equalSamples += 1
        } else {
            last = snapshot
            equalSamples = 1
        }

        // Commit only after consecutive identical usable samples.
        return equalSamples >= 2 ? snapshot : nil
    }
}

// didChangeScreenParameters / CGDisplay callback
// -> sample NSScreen + CG display properties
// -> stabilize
// -> post exactly one semantic display event
// -> reconcile layout/workspace assignments
```

Add test fixtures for `5120×2160 @ 120 Hz`, a wide display positioned left of the built-in display with negative global X, mixed Retina/non-Retina logical coordinates, two displays with identical model metadata, sleep/wake, USB-C dock disconnect/reconnect and display-mode changes that do not actually disconnect the screen. macOS 27’s OS-level persistence should reduce some reconnect churn, but OmniWM should still regard the operating system’s final geometry as authoritative rather than assuming the previous physical arrangement survived. citeturn19view2turn20search1

**App Intents** are the best genuinely new public-facing API opportunity. A minimal implementation should be intentionally boring:

```swift
import AppIntents

struct FocusDirectionIntent: AppIntent {
    static let title: LocalizedStringResource = "Focus Window"

    @Parameter(title: "Direction")
    var direction: DirectionEntity

    func perform() async throws -> some IntentResult {
        // Do not call AX here.
        await OmniIntentBridge.shared.submit(
            .focus(direction: direction.value)
        )
        return .result()
    }
}
```

Internally, `OmniIntentBridge.submit()` should create the same semantic event used by CLI/hotkey actions and let the current reducer/controller produce an effect plan. macOS 27’s App Intents Testing framework is especially attractive because Apple says it exercises the real system intent pathways without requiring UI automation. citeturn27view5

There is one privacy trap: Apple says entity schemas can contribute app content to the **Spotlight semantic index**. Therefore, define stable entities such as user-created workspace names, monitor aliases and layout names, but **do not turn every current window title, document name, browser tab or AX label into a discoverable `AppEntity` by default**. citeturn27view5

For OmniWM surfaces, macOS 27 gives you a clean path away from fixed corner assumptions:

```swift
final class OmniOverlayView: NSView {
    override var cornerConfiguration: NSViewCornerConfiguration? {
        .uniformCorners(
            radius: .containerConcentric(8)
        )
    }
}
```

Apple specifically designed `.containerConcentric` so a child view’s curve can adapt to its surrounding container. This is ideal for command-palette cards, workspace previews, status/bar controls and similar **OmniWM-owned** surfaces. It cannot tell you the precise private shape of another process’s window, so external-window borders should retain an `automatic/configurable` fallback instead of pretending a single radius is universal. citeturn27view3turn27view4

For gestures, adopt AppKit’s new direction only where OmniWM owns the event destination:

```swift
let pan = NSPanGestureRecognizer(
    target: self,
    action: #selector(handleWorkspacePreviewPan(_:))
)
overviewView.addGestureRecognizer(pan)
```

Apple explicitly recommends gesture recognizers over manual `mouseDown:` tracking for custom AppKit interactions. This should not be mistaken for a new system-wide gesture API: OmniWM’s global hotkeys/event taps and raw `MultitouchSupport` integration remain separate concerns. citeturn19view5turn27view4 fileciteturn22file0L2-L14

**Stage Manager should be treated as a coexistence problem, not an integration API.** I found no documented macOS 27 Stage Manager control API in Apple’s macOS/AppKit material. A robust implementation is therefore a per-display *reserved-layout inset* rather than trying to create/join/reorder stages through undocumented internals. Community reports have long shown Stage Manager and full-edge tiling competing for the same edge region; the exact dimensions and behaviour should remain user-configurable rather than hard-coded. citeturn19view4turn22search3

For example:

```text
stage_manager_safe_area = "off" | "left" | "right"
stage_manager_reserved_width = "automatic" | 96

usableFrame =
    displayFrame
    - menuBarInsets
    - dockInsets
    - configuredOuterGaps
    - stageManagerReservedInset
```

Finally, macOS 27’s Foundation Models work creates an interesting but nonessential P2 opportunity. OmniWM already weak-links FoundationModels for its issue-reporting subsystem according to the current architecture, and macOS 27 expands the framework to multiple providers and multimodal input. A natural-language layout feature should therefore be implemented as **planning over a closed action schema**, never as AI-generated AX calls. fileciteturn14file0L2-L2 citeturn19view4turn27view5

A model might output:

```text
LayoutPlan(
    actions: [
        .move(app: "com.apple.Safari", target: .rightColumn),
        .move(app: "com.mitchellh.ghostty", target: .leftColumn),
        .focus(app: "com.mitchellh.ghostty")
    ]
)
```

The regular reducer would then validate every referenced window and convert that plan into normal OmniWM effects. This preserves determinism, auditability and permission boundaries.

## Compatibility, distribution, security and privacy

Your current distribution model is already much closer to what the full OmniWM needs than a Mac App Store model. The checked-in entitlements contain Apple Events automation and audio-input capabilities and **do not contain `com.apple.security.app-sandbox`**. The architecture also links or loads private SkyLight and MenuBarClientCore functionality, while another source file declares the private `_AXUIElementGetWindow` symbol. fileciteturn5file0L2-L2 fileciteturn14file0L2-L2 fileciteturn3file2L35-L42

**Full OmniWM → direct Developer ID distribution is the right default.** Apple describes Developer ID as the signing mechanism Gatekeeper uses for software distributed outside the Mac App Store; Apple’s notarization documentation requires hardened runtime for software submitted to the notary service. citeturn14search0turn14search7turn14search10

The recommended release chain is therefore:

```text
Release build
   ↓
Developer ID Application signing
   ↓
Hardened Runtime + minimal required entitlements
   ↓
codesign --verify --strict
   ↓
notarytool submit
   ↓
stapler
   ↓
Gatekeeper test on clean macOS 26 + macOS 27 systems
```

**Mac App Store distribution is incompatible with the present full feature set.** Apple’s current guidelines say Mac App Store applications must be appropriately sandboxed, and guideline 2.5.1 says apps may use only public APIs. Current OmniWM uses private SkyLight symbols, a private AX window-ID function and private-framework functionality, so shipping those paths in an App Store binary would directly conflict with those requirements. citeturn16view0

A separate App Store flavour is conceivable, but build separation needs to occur at the **target/link stage**, not just behind a runtime toggle:

```text
OmniWM Full
  AX + CGEvent + ScreenCaptureKit + SkyLight
  + private AX helper + optional private multitouch
  + private Hidden Bar integration
  → Developer ID / notarized

OmniWM Lite
  AppKit + AX public surface + public hotkeys/input only
  no SkyLight symbol strings/framework
  no private AX symbols
  no MenuBarClientCore
  no private MultitouchSupport
  → sandboxed App Store candidate
```

I would treat the Lite edition as a feasibility experiment rather than a promised distribution path because its global-input behaviour, sandbox interaction and useful Spaces feature set all need validation under an actual sandboxed build. Apple’s App Sandbox model restricts resource access based on explicitly granted entitlements; an assumption that the existing non-sandboxed input stack will simply behave identically would be unsafe. citeturn15search0turn16view0

**Unsigned builds should remain development-only.** Outside the Store, Apple’s supported trust path is Developer ID plus notarization. There is also a practical TCC reason to keep development signing identities stable: the macOS WM community has observed that signing source builds with a stable certificate prevents repeated Accessibility-grant churn between rebuilds. Treat that observation as community operational experience rather than an Apple API guarantee. citeturn14search10 fileciteturn16file0L2-L2

The most important privacy issue is not new to macOS 27: **OmniWM is necessarily highly privileged from the user’s perspective**. Its own documentation requires Accessibility for discovering/focusing/moving/resizing application windows and Input Monitoring for global input, while Screen Recording is optionally used for visual capture features. fileciteturn25file5L70-L80

That means the security posture should be:

| Risk | macOS 27 relevance | Recommended mitigation |
|---|---|---|
| **Private API failure after OS update** | Highest immediate release risk; other WMs already observed macOS 27 private integration changes. fileciteturn16file0L2-L2 | Independent capability probes, fail closed, remote-free feature flags stored locally, clear diagnostics. |
| **Input Monitoring exposes sensitive event data** | Global input remains part of OmniWM’s architecture. fileciteturn25file0L1-L12 | Never persist raw key streams; translate to commands immediately; redact diagnostic events; discard unmatched keystrokes. |
| **Accessibility exposes sensitive UI metadata** | AX remains the core public external-window interface. | Do not log window titles/document values by default; hash/bucket bundle IDs in anonymous diagnostics; provide “redacted diagnostic export.” |
| **Screen capture leaks screen contents** | Screen Recording remains optional in OmniWM. fileciteturn25file5L70-L80 | Keep capture features opt-in; avoid persistent thumbnails unless requested; purge temporary surfaces aggressively. |
| **App Intents exposes private window data through semantic indexing** | macOS 27 entities can contribute content to Spotlight’s semantic index. citeturn27view5 | Index only deliberate OmniWM entities such as workspace/layout names; window/document entities require explicit opt-in. |
| **AI layout commands act unpredictably** | macOS 27 expands Foundation Models/provider support. citeturn19view4 | Generate constrained plans; validate through existing reducer; never let model output invoke AX/private APIs directly. |
| **External cloud model exposes desktop metadata** | Foundation Models can work with Apple or other conforming model providers. citeturn19view4 | Default to on-device processing; require explicit consent before sending window/document metadata to a remote provider. |
| **Updater/network incompatibility** | macOS 27 RC notes announce stricter TLS for selected system processes. citeturn24search1 | Keep update traffic on modern `URLSession` HTTPS/TLS; no custom TLS downgrades or certificate bypasses. |

One particularly valuable security/UX improvement would be a **Permissions & Capabilities dashboard**:

```text
Accessibility          Granted
Input Monitoring       Granted
Screen Recording       Not granted — Overview uses placeholders
Native Space topology  Available
Raw trackpad gestures  Unavailable — using keyboard fallback
Hidden Bar integration Available
Current OS              macOS 27.0 (build …)
Private API self-test  7/8 passed
```

You already have Accessibility permission monitoring and private API diagnostics, so this is mainly consolidation into a user-facing health model rather than a new subsystem. Current Accessibility monitoring polls `AXIsProcessTrusted()` and your launch UI can prompt using `AXIsProcessTrustedWithOptions`. fileciteturn24file0L2-L13 fileciteturn24file2L31-L43

## Migration and testing strategy

The safest migration is **not** to increase OmniWM’s deployment target immediately. Your current baseline is macOS 26+, and macOS 27 does not force a source-level architectural break. Preserve the 26 target and availability-gate new APIs; this keeps one binary supporting Tahoe while Golden Gate adoption ramps. OmniWM already documents macOS 26+ and Apple Silicon as its baseline. fileciteturn15file0L6-L25

A practical code migration sequence is:

**First, introduce a platform capability layer without changing behaviour.** Move all decisions of the form “macOS version implies private API X works” behind `PlatformCapabilities`. Keep your existing `SkyLightSymbolResolver` and `PrivateAPIHealthDiagnostics`; the new layer should consume their results rather than reimplement resolution. fileciteturn27file0L2-L8 fileciteturn27file2L23-L30

**Second, certify the public pipeline against Golden Gate.** AX discovery, `AXObserver`, window frame writes, app activation, event taps, native fullscreen, ScreenCaptureKit captures, sleep/wake and display changes should each have a macOS 26 versus 27 trace comparison. Apple has announced a specific fullscreen/Mission Control fix in the 27 RC, making that path especially worth a dedicated regression fixture. citeturn23search0

**Third, strengthen display identity and stability.** The existing `DisplayConfigurationObserver` already guards against unusable configurations and compares monitor state after a 100-ms debounce. Extend it to stable-sample convergence and record `displayID`, logical frame, pixel mode, scaling and refresh metadata separately from the user-facing monitor identity. fileciteturn21file0L2-L10

**Fourth, add macOS 27 features as isolated adapters.** `AppIntents` belongs above the existing semantic command boundary. `NSViewCornerConfiguration` and modern gestures belong in UI/surface code. Virtualization/DiskImageKit belong in CI/test tooling and should not become production dependencies. Apple’s VM provisioning API exists precisely to automate controlled test environments. citeturn27view0turn27view2

**Fifth, certify private paths against the actual 14 September GA build.** Do not promote an RC-tested `SLS*` capability to “27 supported” merely because the symbol existed on RC. Yabai’s beta issue is evidence that private integrations can change at fine granularity across builds. fileciteturn16file0L2-L2

I would keep third-party production dependencies minimal. The current architecture already limits itself largely to system frameworks plus `swift-toml`; nothing in macOS 27 justifies replacing AppKit/AX/CoreGraphics with a wrapper library. fileciteturn14file0L2-L2

Recommended framework additions are therefore narrowly scoped:

| Layer | Recommendation |
|---|---|
| Production command integration | **AppIntents** |
| Production UI | Existing **AppKit/SwiftUI**, adding macOS 27 AppKit APIs behind availability checks |
| External-window control | Continue **ApplicationServices / Accessibility** |
| Display | Existing **AppKit + CoreGraphics**; CoreGraphics reconfiguration callback only if diagnostic detail warrants it |
| Capture | Continue **ScreenCaptureKit** |
| Rendering/animations | Existing **QuartzCore/Metal path**; make timing refresh-aware before adding new render technology |
| Test infrastructure | **Virtualization + DiskImageKit**, in a separate test/support executable |
| AI experiments | Existing weak-linked **FoundationModels**, with constrained actions |
| Private capabilities | Existing isolated SkyLight/private modules; **do not add another private dependency unless it replaces a worse one** |

The test pyramid should be unusually heavy on deterministic model tests because physical UI automation is inherently noisy.

**Unit tests** should cover layout geometry at unusual aspect ratios and scales; display-topology stabilization; capability permutations such as “AX yes, SkyLight no”; reducer behaviour after missing/recreated windows; App Intent → semantic command translation; corner-radius configuration; Stage Manager reserved-inset geometry; and exact redaction of diagnostics.

**Integration tests** should run against real AX elements and actual native windows. The matrix should include macOS 26 latest and macOS 27 GA; native fullscreen enter/exit both through the green button and Mission Control; Space changes; Finder Quick Look; browser window recreation; Secure Input; screen lock/unlock; sleep/wake; application relaunch; display connect/disconnect; and a revoked/re-granted TCC permission sequence. Your current architecture already has opt-in live/private and measurement tests, so this is an expansion of an established pattern rather than a new testing philosophy. fileciteturn14file0L2-L2

**VM tests** should use macOS 27’s new provisioning path to make reproducible guests:

```swift
let provisioning = VZMacGuestProvisioningOptions()
provisioning.fullName = "OmniWM Test"
provisioning.username = "omniwmtest"
provisioning.password = generatedPassword
provisioning.logsInAutomatically = true
provisioning.enablesRemoteLogin = true

let options = VZMacOSVirtualMachineStartOptions()
try options.setGuestProvisioning(provisioning)
try await vm.start(options: options)
```

Apple demonstrates this same API sequence at WWDC26. DiskImageKit can then layer a disposable writable ASIF image over a reusable base image, avoiding a full OS copy for each run; Apple notes that shallower image stacks perform better. citeturn27view1turn27view2

A VM job can perform:

```text
Boot Golden Gate clean guest
→ install signed OmniWM candidate
→ verify launch
→ inspect initial permission state
→ provision required test TCC state
→ start fixture applications
→ exercise AX discovery/move/resize/focus
→ trigger fullscreen and Space changes
→ verify world-state convergence
→ collect diagnostic trace
→ discard overlay disk
```

VMs should **not** be treated as adequate validation of 5K/120-Hz ultrawides, physical dock reconnects, raw trackpads, HDR/variable-refresh behaviour or multi-monitor WindowServer timing. Those belong on at least one physical Golden Gate test machine.

For UI automation, use XCTest/XCUITest for OmniWM-owned surfaces and the new App Intents Testing framework for App Intents rather than trying to drive Siri’s visible UI. Apple specifically positions the latter as a way to validate the real App Intents system pathway without UI automation. citeturn27view5

## User-facing UX opportunities

The biggest Golden Gate UX opportunity is **making OmniWM look native without surrendering its power-user identity**. Apple says macOS 27 refines Liquid Glass, changes window shapes/toolbars and adds interactive-glass/concentric-corner APIs; independent Golden Gate hands-on coverage similarly reports substantially improved toolbar legibility. citeturn19view1turn27view3turn23search1

For **borders and insertion previews**, add an automatic/configurable radius rather than matching a magic macOS constant. For OmniWM’s own windows, use AppKit concentricity. For borders around other apps, offer:

```toml
[borders]
corner-radius = "automatic"   # default
# corner-radius = 12.0        # explicit override

[drag-preview]
corner-radius = "match-border"
stroke-width = 2.0
```

That avoids the problem another WM community is already discussing: hard-coded feedback geometry can rapidly look wrong as system window geometry changes. fileciteturn26file0L2-L10

For **120-Hz displays**, improve perceptual smoothness rather than merely increasing update frequency. Advance animation springs from presentation timestamps, coalesce redundant AX frames and keep actual AX mutation frequency independent from border/overlay rendering where possible. Apple’s 5K/120-Hz support makes a 60-Hz assumption visibly suboptimal on exactly the class of high-end external display a power-user WM audience is likely to use. citeturn19view2

A useful division is:

```text
Display cadence:       up to actual presentation cadence
                       ↓
OmniWM border/preview: smooth every presentation tick
                       ↓
Semantic layout:       only when layout state changes
                       ↓
AX write:              only if target frame differs materially
```

This can reduce AX traffic while producing smoother borders: **rendering at 120 Hz does not imply issuing 120 AX move/resize operations per second**.

For **gestures**, macOS 27’s AppKit guidance should improve Overview and scrolling-workspace interactions. Two-finger pans on an OmniWM workspace preview, drag-to-reorder workspace cards, and touch-friendly status UI can use proper recognizers; Apple also notes the gesture-recognizer model provides cross-framework consistency. Global trackpad gestures remain on the higher-risk raw-multitouch path and should have keyboard equivalents. citeturn19view5turn27view4

For **Stage Manager**, provide coexistence rather than claiming native integration:

```text
Stage Manager coexistence
[ ] Reserve stage strip
    Side: Auto / Left / Right
    Width: Auto / 80 / 96 / 112 pt

When enabled:
  • tiling usable frame excludes the reserve
  • Overview avoids covering it
  • drag previews stop before it
  • fullscreen-like Omni layouts can optionally ignore it
```

This would address the recurring community complaint that system tiling and Stage Manager can compete for the same edge area while avoiding unsupported Stage Manager internals. citeturn22search3

For **Spaces**, the user-visible improvement should be graceful degradation. When native-Space topology is healthy, show normal controls. When a macOS update breaks a private topology function, do not silently misplace windows:

```text
Native Spaces integration temporarily unavailable on this macOS build.
Window tiling remains active.
[View Diagnostics] [Disable native Spaces integration]
```

That is substantially better than making the entire WM “unsupported on macOS 27.x” because one private symbol moved.

For **App Intents**, expose a small, predictable vocabulary:

```text
“Focus the window to the left in OmniWM”
“Move this window to workspace Development”
“Switch OmniWM to Dwindle”
“Show OmniWM Overview”
“Send this window to the external display”
```

Workspace/layout entities are safer than arbitrary window-title entities because Apple’s entity schemas participate in semantic system discovery. citeturn27view5

For **external GPUs**, the UX improvement is simply to stop carrying an irrelevant concept into the Golden Gate UI or test matrix: macOS 27’s supported machines are Apple Silicon while Apple’s eGPU support remains Intel-only. Multi-*display* GPU pressure is still worth testing; eGPU-specific behaviour is not. citeturn19view2turn17search0

## Prioritized roadmap and effort

The following estimates assume **one engineer already familiar with OmniWM’s architecture**, include normal code review/unit/integration test work, and exclude waiting time for Apple review, hardware purchasing or unrelated refactors. They are planning estimates, not Apple-sourced figures.

| Horizon | Task | Effort | Deliverable |
|---|---|---:|---|
| **Immediate / P0** | Validate RC then 14 Sept GA build across AX, SkyLight, event taps, ScreenCaptureKit, fullscreen and Spaces | **4 d** | Golden Gate compatibility report + blockers |
| **Immediate / P0** | Central private capability matrix + per-feature kill switches | **4 d** | No all-or-nothing private API dependency |
| **Immediate / P0** | Multi-display stabilization, identical-display fixtures, 5K/120-Hz geometry metadata | **5 d** | Reliable Golden Gate display hot-plug path |
| **Immediate / P0** | Fullscreen/Mission Control/Space reconciliation regression fixes | **4 d** | Hardened native-window lifecycle |
| **Immediate / P0** | Adaptive border/drag-preview corner configuration | **3 d** | Golden Gate-native overlays |
| **Immediate subtotal** | | **20 person-days** | |
| **Medium / P1** | App Intents command bridge and system tests | **7 d** | Siri/Shortcuts/system command surface |
| **Medium / P1** | Refresh-aware surface animation scheduling | **5 d** | Better 120-Hz animation and less redundant work |
| **Medium / P1** | Stage Manager coexistence/reserved-edge mode | **4 d** | Predictable tiling alongside Stage Manager |
| **Medium / P1** | Modern AppKit gestures/keyboard navigation for Overview and overlays | **4 d** | Cleaner local interaction stack |
| **Medium / P1** | macOS 27 VM provisioning + DiskImageKit test harness | **8 d** | Disposable repeatable OS regression lab |
| **Medium subtotal** | | **28 person-days** | |
| **Long / P2** | Constrained natural-language layout planner | **10 d** | Optional local AI layout command |
| **Long / P2** | Prototype fully public/sandboxed OmniWM Lite | **8 d** | Evidence-based App Store viability decision |
| **Long / P2** | Broader public-API fallback when native-Space private APIs disappear | **12–18 d** | Increased resilience to future macOS hardening |
| **Long subtotal** | | **30–36 person-days** | |

The **first release after macOS 27 GA should therefore be a ~20-person-day compatibility and polish programme**, not an AI or feature-heavy release.

A practical sequencing is:

```mermaid
gantt
    title Recommended OmniWM Golden Gate sequence
    dateFormat  YYYY-MM-DD

    section Ship safety
    GA certification                 :crit, a1, 2026-09-14, 4d
    Private capability matrix        :crit, a2, after a1, 4d
    Display and fullscreen hardening :crit, a3, after a1, 9d
    Golden Gate overlay polish       :a4, after a2, 3d

    section Platform features
    App Intents                      :b1, after a3, 7d
    Refresh-aware animation          :b2, after a3, 5d
    Stage Manager coexistence        :b3, after a4, 4d
    AppKit gesture modernization     :b4, after a4, 4d

    section Infrastructure
    macOS 27 VM test lab             :c1, after a2, 8d

    section Exploratory
    Natural-language layouts         :d1, after b1, 10d
    App Store Lite prototype         :d2, after c1, 8d
```

**Release gate recommendation:** advertise “macOS 27 supported” only after the shipping 14 September build passes private-symbol probes, an Accessibility move/resize/focus suite, fullscreen/Mission Control recovery, Space switching, two-display reconnect, Screen Recording optional-mode behaviour and Input Monitoring/event-tap recovery. Apple’s RC fixes around fullscreen and identical external displays make those two scenarios especially important release gates. citeturn23search0turn20search1

## Sources, code references and assumptions

**Primary Apple material.** The most relevant primary sources are Apple’s [macOS 27 Golden Gate overview](https://www.apple.com/os/macos/), [What’s new in macOS 27 for developers](https://developer.apple.com/macos/whats-new/), [macOS 27 Golden Gate RC Release Notes](https://developer.apple.com/documentation/macos-release-notes/macos-27-release-notes), WWDC26’s [Modernize your AppKit app](https://developer.apple.com/videos/play/wwdc2026/289/), and [Expand the capabilities of your Virtualization app](https://developer.apple.com/videos/play/wwdc2026/224/). These establish the 14 September release date, ultrawide/120-Hz work, App Intents changes, AppKit input/corner APIs and new virtualization capabilities. citeturn19view0turn19view2turn27view5turn27view4turn27view2

For distribution constraints, the decisive Apple sources are the [App Review Guidelines](https://developer.apple.com/app-store/review/guidelines/), [App Sandbox documentation](https://developer.apple.com/documentation/security/app-sandbox), [Developer ID](https://developer.apple.com/developer-id/), and [notarization documentation](https://developer.apple.com/documentation/security/notarizing-macos-software-before-distribution). Apple explicitly requires Mac App Store apps to be appropriately sandboxed and says App Store apps may use only public APIs; Developer ID/notarization is Apple’s supported path for direct Mac distribution. citeturn16view0turn15search0turn14search10turn14search0

For the external-GPU conclusion, Apple’s [eGPU support document](https://support.apple.com/) says eGPU support is for Intel Macs with Thunderbolt 3, while the Golden Gate compatibility list is Apple-silicon-only. citeturn17search0turn19view2

**OmniWM code reviewed.** I inspected the current `BarutSRB/OmniWM` repository rather than analysing a hypothetical WM. Particularly relevant are the [architecture guide](https://github.com/BarutSRB/OmniWM/blob/main/website/src/content/docs/developers/architecture.md), [DisplayConfigurationObserver.swift](https://github.com/BarutSRB/OmniWM/blob/main/Sources/OmniWM/Core/Monitor/DisplayConfigurationObserver.swift), the SkyLight space-function wrapper, permission-monitoring code, private-API diagnostics and the project entitlements. The repository confirms that OmniWM already has most of the architectural seams needed for this roadmap. fileciteturn14file0L2-L2 fileciteturn21file0L2-L10 fileciteturn27file0L2-L8

**Secondary/community evidence was used only to identify risks and UX demand, not to override Apple documentation.** The strongest technical community source is [yabai issue #2802](https://github.com/asmvik/yabai/issues/2802), which documents macOS 27 beta changes to its private Dock integration; [yabai issue #2813](https://github.com/asmvik/yabai/issues/2813) highlights the practical problem of fixed overlay corner radii. Six Colors’ Golden Gate public-beta review corroborates the AppKit/UI legibility changes, while Reddit/Hacker News discussions indicate continued interest in more sophisticated window layouts than native tiling provides. fileciteturn16file0L2-L2 fileciteturn26file0L2-L10 citeturn23search1turn22search7turn22search18

**Assumptions and uncertainties.** Distribution preference was unspecified, so the roadmap assumes **full functionality via Developer ID + notarization is the primary product** and treats an App Store edition as optional research. I assume maintaining macOS 26 compatibility is desirable because that is OmniWM’s current documented minimum; there is no macOS 27 feature here compelling enough to raise the minimum immediately. fileciteturn15file0L6-L25 The largest remaining uncertainty is private API behaviour on the final public macOS 27 build: because today is 12 September and GA is 14 September, every `SkyLight`, private AX, `MultitouchSupport` and MenuBarClientCore capability should be re-probed against that exact shipping build before the compatibility matrix is finalized. citeturn19view0