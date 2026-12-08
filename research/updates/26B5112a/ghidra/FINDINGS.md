# WindowManager static comparison: 26B5101f → 26B5112a

This bounded investigation used Ghidra 12.1.4 through REA on isolated copies of the two extracted WindowManager libraries. It did not execute either library, attach to a process, or observe window-manager behavior.

## Confirmed: Stage Manager strip configuration now stores multiple rectangles

The authoritative captured exports identify the old constructor as `StageManagerStripSystemGesture.Configuration.init(orientation:direction:region:contentWidth:)` and the new constructor as `init(orientation:direction:regions:contentWidth:)`, with the argument changing from `CGRect` to `[CGRect]`.

Ghidra instructions corroborate the implementation change:

| Build | Constructor entry | Observed stores |
|---|---|---|
| 26B5101f | `0x1d2822630` | Orientation/direction bytes, four rectangle doubles at `+8`, `+0x10`, `+0x18`, `+0x20`, then content width at `+0x28` |
| 26B5112a | `0x1d29e6fd0` | Orientation/direction bytes, one reference from `x2` at `+8`, then content width at `+0x10` |

The reference is identified as the regions array by the captured Swift export declaration; the machine instructions alone do not provide its source-level type. This is an actual storage change rather than an export rename.

Old constructor evidence: `ev_a31d0285e4b52623ac93e2964a6ba4c1f6aa7773731e46ba51886978f8568c80`. New constructor evidence: `ev_99145179dcbba7799fef89275eb95090d50ae4dd3e9ffe11f74fccbd54938b97`.

## Confirmed: configuration equality now compares the rectangle collection

The old equality entry `0x1d28228c0` loads one rectangle's four doubles from each configuration and makes one comparison call, then checks the width at `+0x28`.

The new equality entry `0x1d29e7348` loads array references from `+8`, calls local helper `0x1d29cbc0c`, and combines that result with width equality at `+0x10`. That helper compares collection counts at `+0x10`, accepts equal empty collections or identical storage, and otherwise loops through elements using a 32-byte stride (`LSL #5`). For each element it loads four doubles from both collections and calls an external comparison routine; a false result ends the loop.

The changed export declarations, constructor layout, and loop together establish support for comparing arrays of rectangles. The external comparator's implementation is outside this extracted image, so it is not independently decompiled here. This does not establish when macOS supplies several regions or how gestures behave on a running system.

Old equality evidence: `ev_2bb4594158e648faeee46552f3fdfbfda465efa21d000062ab69ef3c2483a549`. New equality evidence: `ev_0d6a791492cb8e8cd96875a1b9732a4e7347ab3023f5b40ddb2cb5b327241b67`. New collection helper evidence: `ev_1e30ea7ad5d93fc90e458db25871fe2c835ac3a744f1694c5634d67e95250b08`.

## Partial: new Exposé exit-reason coding wrapper

Captured exports introduce `WindowManagerExposeExitReason` cases `dismiss` and `selection`, and `WindowManagerXPCExposeExitReason` coding APIs. The exported coder initializer body at `0x1d2ab1860` constructs constant `0x5245454350584d57`, whose little-endian bytes spell `WMXPCEER`, passes a decoding callback and metadata pointer, and tail-branches to shared helper `0x1d2ab1890`. Treat this constant as a candidate coding tag; its use as an NSCoder key is not established because external callees are unresolved in this extracted image.

The exported encoder at `0x1d2ab1958` similarly passes metadata and a protocol-conformance accessor to shared helper `0x1d2ab1980`. The bodies and local helpers are retained, but the encoded payload representation, key/value contract, and runtime failure behavior remain unknown. The declaration of secure coding is an exported API fact, not evidence that arbitrary input handling was validated.

Decoder wrapper evidence: `ev_26643e24420de92361d4ae98ea83c8589a932553300cddf2d3fa4c59bd38fdee`; local helper: `ev_c39636fa3316137431bc7e794bc2fc84fa0321f9aad555b7fff3035834c169f9`. Encoder wrapper evidence: `ev_115711c7f3f7d3882d6db8ad1b9ee54a6957309b4741f90064294c12c16a48f8`; local helper: `ev_c6856fc965e6e2e404d703fac11676b77556100b7a4ff245a8c4183df42dc733`.

## Identity, retained evidence, and reuse

| Build | Mach-O UUID | Extracted-file SHA-256 | `__TEXT.vmaddr` |
|---|---|---|---|
| 26B5101f | `E793B16D-5FDF-3830-9493-30ACCCE60CE2` | `990041a7203d00148b81048c3eeaa9e00c4de328fcc3166dd88ba89d7fb1e4d8` | `0x1d27fc000` |
| 26B5112a | `2270612A-035A-3558-9EBA-ABF1E4FDB105` | `5500a676dd2103f12c1aa7bb2d7d8f68d8990dfab128429d5176c209bc87120c` | `0x1d29c0000` |

These hashes identify extracted artifacts, not byte-for-byte copies of the original dyld shared-cache image. Address associations use captured `Symbols/WindowManager_exports.txt` offsets added to the matching Mach-O `__TEXT.vmaddr`; extracted export tries omit relevant Swift names, so literal Ghidra symbol search did not recover these names. The new regions getter address had no Ghidra procedure and was left unresolved.

- `binary-identities.json` and `*-otool-load-commands.txt` retain identities and address-layout evidence.
- `inputs/26B5101f/WindowManager` and `inputs/26B5112a/WindowManager` retain isolated working copies. Only the old WindowManager placeholder was hydrated for this investigation; no other historical binary was read.
- `windowmanager-evidence.json` is the canonical merged REA bundle containing 13 records from both targets. `old-windowmanager-evidence.json` and `new-windowmanager-evidence.json` retain separate bundles.
- `dossier-index.json` maps 12 function dossiers to evidence IDs, inclusive analyzed body ranges, and limitations. `dossiers/` retains complete raw Ghidra pseudocode and instruction text.
- `old-windowmanager-analysis.json` and `new-windowmanager-analysis.json` are reusable provider-neutral REA analysis snapshots, not native `.gpr` project databases. Open the matching working-copy binary with `provider_id: "ghidra"` and its matching `snapshot_path` to replay retained observations; unrecorded queries can require fresh auto-analysis.

Both native targets were closed after export. Default Ghidra analysis used profile digest `20565088524a2d0359b9b96f46ac48e679d774c7b0092c56abc06de8fdbec11c`. Pseudocode is decompiler output, not original Swift source: several Swift ABI values and outlined helpers are imperfectly recovered. For the confirmed storage and iteration claims, the instruction listings are the decisive evidence. Tail branches in the Exposé wrappers carry explicit Ghidra terminal-flow limitations. Indirect and external calls remain incomplete, and no latency, smoothness, or live gesture behavior was measured.
