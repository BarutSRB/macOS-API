# Historical Research Index

These documents were relocated intact. The context below comes from their introductory metadata, not a fresh verification of every API or claim. Where a source calls itself “verified,” treat that as its historical assertion and follow its evidence before relying on it for another build.

| Document | Topics | Stated platform context | Evidence status |
| --- | --- | --- | --- |
| [Private API catalog](private-apis/privateapi.md) | SkyLight, AX/HIServices, WindowManager, display and window-management APIs; signatures and proposed OmniWM uses | macOS 27.0, build `26A428`, Darwin 27.0.0, `arm64e`; generated 2026-09-13 | Historical catalog and architectural claims. The companion empirical record reports corrections to some signatures and mechanisms. |
| [Working API catalog](private-apis/workingapi.md) | Empirical probes, calling-convention corrections, disassembly, window queries and transforms | macOS 27.0, build `26A428`, Darwin 27.0.0, `arm64e`; execution 2026-09-13; Mac Studio T6041 | Historical empirical record tied to its stated host and live windows; outcomes do not establish behavior on later builds. |
| [Spaces architecture](spaces/ARCHITECTURE.md) | Spaces transition synthesis, native/OmniWM comparison, gesture and compositor pipeline | macOS 14 Sonoma / 15 Sequoia, Darwin 23.x / 24.x, Apple Silicon `arm64e`; exact build unstated | Historical synthesis; verify underlying binaries or capture references for concrete claims. |
| [Gesture intake](spaces/GESTURE_INTAKE.md) | MultitouchSupport, Gestures, WindowManager, DockCore, gesture lifecycle and motion | macOS 14 Sonoma / 15 Sequoia, Darwin 23.x / 24.x, Apple Silicon `arm64e`; exact build unstated | Historical reverse-engineering specification. |
| [Spaces transition APIs](spaces/SPACES_TRANSITION_APIS.md) | Dock, SkyLight transactions, WindowServer messages and transition lifecycle | Source states macOS 15.0+ / 27.2, Darwin 27.2.0, Apple Silicon `arm64e`; exact build unstated | Mixed platform labels in the source; do not assign it to a particular archived build without further evidence. |
| [OmniWM vertical adaptation](spaces/OMNIWM_VERTICAL_ADAPTATION.md) | Vertical swipe design, Swift blueprint, gesture intake and spring motion | macOS 14 Sonoma / 15 Sequoia, Darwin 23.x / 24.x, Apple Silicon `arm64e`; exact build unstated | Historical implementation proposal, not a statement of current OmniWM behavior. |
| [Spaces decompiled material](spaces/decompiled/) | Companion reverse-engineering artifacts | Determine context from each artifact and its accompanying document | Supporting material; provenance and exact build must be checked before comparison. |

Use the root [search CLI](../README.md#search-and-compare) to find symbols and topics across these notes and generated changes. Resolve preserved absolute paths through [migration.json](../migration.json). For update history, prefer the captured evidence in [snapshots/](../snapshots/) and the generated reports in [changes/](../changes/).

## Register a new note

For new notes, include exact version/build/architecture where known, relative evidence links with line or record references, and separate observations from conclusions and unresolved claims. Preserve existing notes and add corrections as separately sourced research.

Add a path entry to optional `research/metadata.json`, then run `../tools/api-history index` from this directory. Keys are relative to the archive root; `builds` contains exact macOS build strings. This example describes a note about an existing captured build; replace its path and context with the new note's actual evidence:

```json
{
  "research/private-apis/my-note.md": {
    "topic": "SkyLight exports",
    "builds": ["26B5101f"],
    "platform_context": "macOS 27.2, build 26B5101f, arm64e",
    "evidence_status": "sourced observations; unresolved behavioral implications labelled as hypotheses"
  }
}
```

Preserve existing entries when adding one. Use `builds: []` and an explicit unknown context if the build is not established. Unregistered notes remain searchable as text with unclassified context; they do not appear in build-filtered results. Add the new document to the topic table above when it is useful for navigation.

Original moved research is protected by the migration inventories. If a formerly dataless original becomes readable during research, follow the root [explicit hydration registration procedure](../README.md#register-newly-readable-cloud-evidence). It retains before/after records in [hydration-receipts/](../hydration-receipts/) and may create `research/original-inventory.json` as a derived verification baseline; leave that file and original migration receipts unchanged. New notes remain separate from the protected original evidence.

## Update investigations

- [26C5056a → 26C60: API changes and OmniWM relevance](updates/26C60/README.md) — small delta; new per-app "Live Activity" switch for Accessibility clients (libAccessibility hidden-client list, set from System Settings), per-app AX trust constants now public in SDK 27.3 with OmniWM's plain-check gap still open, new MultitouchSupport frame format 0x5a, SkyLight/WindowManagement/HIServices logic unchanged, 26C5056a findings carried forward.

- [26C5056a: live check of posted clicks and the activity indicator](updates/26C5056a/LIVE-CHECK.md) — fixture reproduction of OmniWM's click sequence with SIP on: WindowServer→TCC live-activity report, Accessibility "display in use" Live Activity marked shown (menu bar auto-hidden, pixels not observed), level-4 resolution and the speed answer.

- [26C5047e → 26C5056a: API changes and static findings](updates/26C5056a/README.md) — small whole-cache delta; WindowServer posted-input live-activity tracking (event record 280→288 bytes, tracking tag, TCC routing report), retired per-target TCC flag and new permission level, per-app Accessibility predicates now constant, AppKit open/save selection validation, OmniWM import and event-posting relevance, and the linked beta-3 page checked against the capture.

- [26C5047e: practical OmniWM usability assessment](updates/26C5047e/OMNIWM-ASSESSMENT.md) — enabled target-specific Accessibility checks, any-app versus all-app trust, desktop reporting/entitlement eligibility, and live own-AppKit interaction/alert behavior; source-bounded Ghidra and isolated SIP-on fixtures.

- [26C5035r → 26C5047e: API changes and Ghidra findings](updates/26C5047e/README.md) — whole-cache differences, per-target Accessibility/event permission infrastructure, desktop-click location/touch storage, AppKit declaration changes, and explicit static/integrity limits.

- [26C5035r: new APIs tested with SIP enabled](updates/26C5035r/LIVE-API-TESTS.md) — controlled own/foreign fixture observations, touch denial, gesture-trait construction and consumer, centerHUD geometry, working alpha-mask operations, hardware gate and supplied-report assessment.
- [26C5035r continuation: window-management mechanisms and SIP-enabled applicability](updates/26C5035r/REMAINING-CANDIDATES.md) — named deferred paths followed through AppKit/WindowManager/SkyLight, entitlement/ownership gates, intersector/render backend, exact manual/mechanical coverage and explicit live-test limits.

- [26B123 → 26C5035r: API surface and selected Ghidra findings](updates/26C5035r/README.md) — macOS 27.2 to 27.3 arm64e capture; whole-cache symbol changes, touch/window-button declarations, gain-map transaction/layer additions, content-intersector stub replacements, precise WindowManager removals, and explicit static/integrity limits.

- [Temporary touch resize versus AX benchmark on26B123](updates/26B123/touch-resize-benchmark/README.md) — 640 equivalent timed changes; touch handler works inside owner with SIP on, active updates0.296ms versus external AX0.446ms, complete touch cycle0.513ms. Boundary and foreign-access limits retained.

- [Actual direct-touch resize path on26B123](updates/26B123/touch-resize-path/README.md) — own-app public NSWindow frame setter; ordinary AppKit AX handling converges on the same setter after the external request. Static path, ownership and unmeasured timing kept distinct.

- [SIP-enabled native resizing alternatives on 26B123](updates/26B123/resize-capabilities/README.md) — current public AX path, successful foreign AX controls, no native resize from four private shape/bounds forms, native transaction observation, and touch-region ownership evidence; exact build/test context retained.

- [26B118 → 26B123: API surface and implementation evidence](updates/26B123/README.md) — unchanged captured exports/declarations; 98 rebuilt media/Photos images; ten-image relocation checks, paired Ghidra control and REA load-record evidence; installed/source dependency distinctions and explicit limits.

- [Classification of the 27 unknown researched APIs](classification/2026-10-27/README.md) — static SDK/Apple-documentation/source review: six public, four private HID interfaces, seventeen still unknown; original tested contexts retained, no SIP-required classification inferred.

- [26B5112a → 26B118: API and implementation changes and OmniWM relevance](updates/26B118/README.md) — export/ObjC surface triage, function-level diff of ten images cross-checked by SOL and Ghidra, five substantive SkyLight/QuartzCore changes (tailspin default, gesture-intake window guard, recorder entitlement), OmniWM compatibility check; no border, rim or resize benefit established.

- [Native Window menu tiling APIs on 26B5112a](updates/26B5112a/window-tiling/README.md) — exact menu bindings, transaction path, full screen actions, and signature corrections. [Foreign-window live tests](updates/26B5112a/window-tiling/foreign-probes/README.md) found external native requests did not change AppKit/TextEdit geometry; owning-app native Fill and external AX controls worked.

- [Single-window hiding on 26B5112a](updates/26B5112a/single-window-visibility/README.md) — owned-window order-out, successful foreign AX minimization, failed ordinary foreign native order-out, and OmniWM's existing scratchpad parking solution; two-window live evidence retained.

- [Resume broader OmniWM API probes](updates/26B5112a/PROBE-HANDOFF.md) — session handoff with the ranked queue, existing evidence, specific probes, success criteria, and a reusable resume prompt.

- [Broader API opportunities for OmniWM](updates/26B5112a/BROAD-API-OPPORTUNITIES.md) — ranked launcher, shell/HUD, gesture, animation, search-action, drag, and native overview candidates, with current-source coverage and explicit confidence limits.

- [26B5101f → 26B5112a: runtime changes and Ghidra findings](updates/26B5112a/README.md) — gesture-region arrays, Exposé exit-reason declarations, window constraints, and AppKit interaction metadata. [Retained Ghidra evidence](updates/26B5112a/ghidra/FINDINGS.md) identifies exact binaries, functions, observations, and limits.
- [Plain-language explanation and OmniWM usefulness](updates/26B5112a/omniwm-opportunities/README.md) — minimum/maximum/preferred sizes, native resizing versus visual scaling, Exposé/Stage Manager, gestures, AppKit anchors, and the current AX resize boundary. Includes a [complete export/declaration triage](updates/26B5112a/omniwm-opportunities/triage/triage-summary.txt) and [focused Ghidra ownership evidence](updates/26B5112a/omniwm-opportunities/ghidra/FINDINGS.md). No new universal minimum override or faster foreign-window resize was established.

- [External synthetic resize completion benchmark on26B123](updates/26B123/synthetic-resize/README.md) — native input works with SIPon;720timed operations, both input transports slower than AX.
- [SIP-enabled public/private substitution assessment](updates/26B123/api-substitutions/README.md) — strongest remaining single-window preview lookup candidate, historical26B118measurements and current26B123metadata kept separate.
