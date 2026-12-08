# macOS API Research

Captured inventories of macOS 27 public and private APIs, centred on window management: SkyLight, WindowManagement, WindowManager, AppKit, HIServices, QuartzCore, CoreGraphics, MultitouchSupport and the Dock. Alongside them are research notes, probe sources and results, and curated findings from building a tiling window manager. Published as-is.

## Read this first

- The notes were organised with AI help over many sessions. Some are outdated and some are wrong. Each finding keeps its own build and evidence, so verify before relying on anything.
- A captured name only shows that a symbol existed in that build. It doesn't show that an API works for your process, works on other apps' windows, or works with SIP enabled. Where research established a restriction (an entitlement, an ownership check, SIP), the database records it.
- Builds (arm64e): `27.0-26A428-arm64e`, `27.2-26B118-arm64e`, `27.2-26B123-arm64e`, `27.2-26B5091g-arm64e`, `27.2-26B5101f-arm64e`, `27.2-26B5112a-arm64e`, `27.3-26C5035r-arm64e`, `27.3-26C5047e-arm64e`, `27.3-26C5056a-arm64e`, `27.3-26C60-arm64e`.

## Quick start

Python 3 standard library only.

```sh
./tools/api-history index
./tools/api-history search "SLSSetWindowListBrightness" --framework SkyLight
./tools/api-history search "corner" --framework WindowManagement --kind objc --json
```

`index` builds `current/api.sqlite` locally, which `search` needs. The first run takes a while.

## What this copy leaves out

A private archive keeps the following. This public copy doesn't include them:

- **Apple's own files:**
  - the framework and app binaries (`Binaries/` and `System/` in each snapshot);
  - the binaries that were Ghidra inputs, and the Ghidra project databases;
  - raw instruction-byte captures;
  - Apple SDK content (`.tbd` stubs, SDK archives);
  - the August 2026 legacy captures.

  The snapshot manifests mark those datasets `withheld_public`.
- **Two kinds of Apple text inside the string dumps:** verbatim shader templates and an embedded Interface Builder document. Those lines are blank in this copy, so evidence line numbers still match.
- **Everything else:**
  - the prebuilt `current/api.sqlite` (rebuild it with `index`);
  - the raw export dumps and the compiled probe binaries;
  - screenshots from live runs;
  - personal data.

Seven of the withheld files are still cited by curated findings. `search` shows those citations, and [knowledge/withheld-public.json](knowledge/withheld-public.json) lists them.

The decompiled and disassembled excerpts that serve as research evidence are included.

`./tools/api-history verify` checks the complete private archive, so it reports the withheld files as missing here.

## License

No license is granted for the original material in this repository; all rights reserved. Files that carry their own license header keep those terms; see [THIRD-PARTY.md](THIRD-PARTY.md) and [LICENSES/](LICENSES/).

Symbol names, Objective-C listings, strings and code excerpts derived from macOS belong to Apple. They are included for interoperability research, and no rights in them are granted.

---

## About the archive

A local inventory of captured macOS APIs and our accumulated research in one SQLite database, `current/api.sqlite`, which `./tools/api-history index` builds locally. Start with [current/README.md](current/README.md). The database combines the latest runtime capture with corrected signatures, recorded probes, restrictions, research findings and source evidence. Entries retain tested or analyzed build context, without arrival dates.

The runtime baseline build is recorded once for provenance. Older captures remain intact for checking evidence; they are not combined into current runtime presence. Research survives baseline updates and keeps its own test or source context, including negative results and conflicting claims. Captured names alone do not prove that an API works for a particular caller.



## Reading map

| Location | Use |
| --- | --- |
| [current/README.md](current/README.md) | Current baseline, API counts, coverage, and commands. Start here. |
| `current/api.sqlite` (built by `index`) | Captured APIs, categories, structured findings, signatures, probe outcomes, restrictions, tested contexts and preserved source text. |
| [knowledge/README.md](knowledge/README.md) | Research schema, category definitions, source coverage and how to maintain curated findings. |
| [catalog.json](catalog.json) | Machine-readable current summary and supporting snapshot, comparison, and research index. |
| [TIMELINE.md](TIMELINE.md) | Optional historical capture and comparison map. |
| [snapshots/](snapshots/) | Original captures, metadata, scripts, and historical `Diff/` reports, preserved together. |
| [changes/](changes/) | Regenerated comparisons with readable reports, detailed dataset diffs, and compressed change records. |
| [research/README.md](research/README.md) | Topic map and stated platform context for historical research notes. |
| [migration.json](migration.json) | Original-to-current paths for references embedded in preserved documents. |
| [hydration-receipts/](hydration-receipts/) | Before/after records when formerly dataless originals become readable and receive their first hashes. |
| [AGENTS.md](AGENTS.md) | Operating instructions for AI agents updating or researching the archive. |
| [Resume broader OmniWM API probes](research/updates/26B5112a/PROBE-HANDOFF.md) | Ranked candidates, existing evidence, concrete next probes, and a prompt for a new session; saved for build 26B5112a. |

Snapshot IDs have the form `version-build-architecture`, for example `27.2-26B5101f-arm64e`. Each snapshot has a manifest recording its capture identity, dataset coverage, original location, and integrity information. Coverage varies across historical captures: an absent dataset means **not captured**, not that the system had no matching APIs.

## Search the current inventory

Run these commands from this folder. The CLI uses Python 3 and its standard library.

```sh
./tools/api-history status
./tools/api-history current
./tools/api-history search "SLSWindowQuery" --framework SkyLight --limit 20
./tools/api-history search "corner" --framework WindowManagement --kind objc --json
./tools/api-history search "SLSWindowQueryCreate" --research --json
./tools/api-history search "AXUIElement" --category public
./tools/api-history search "tiling" --research --tested-build 26B5112a
```

Search reads the database: curated corrections and findings first, captured observations next, then preserved source text. `--research` selects findings and source text. `--tested-build` selects findings with actual recorded test context; a document merely mentioning a build does not qualify. `--json` includes complete signatures, restrictions, probe outcomes, evidence paths/lines and context. Historical source claims remain distinct from recorded live tests and static analysis.

Use `--kind export`, `objc`, `library`, `string`, or `internal_function` to search just captured evidence. Library UUIDs, strings, and internal names are supporting observations rather than callable API declarations. Findings can remain useful even when their API is not observed in the latest capture; their inclusion is not an assertion of current presence or a fresh revalidation.

`--category public`, `private`, or `restricted` filters API categories. **Restricted means evidence establishes SIP must be disabled.** Entitlement requirements, ownership gates, AX permission and PAC traps are separate restrictions. A private framework establishes private visibility; membership in a public framework does not establish that every export is public. Public classification needs API-specific evidence such as a preserved public-header declaration. Unsupported or conflicting categories remain `unknown`, rather than guessing. Supporting strings and library records use `unknown` because they are not API declarations.

`./tools/api-history index` refreshes the database when the capture manifest, research corpus or curated records change. It reuses an unchanged database; `./tools/api-history current --rebuild` forces regeneration. Research source bytes are hashed and preserved losslessly for recognized text formats. Binary/compressed assets retain hashes and evidence paths. A failed build leaves the previous database intact. Search refuses a missing or stale database and tells you to run `index`.

For an explicit historical question:

```sh
./tools/api-history search "SLS" --history --json
./tools/api-history search "SLS" --build 26B5101f --json
./tools/api-history compare 27.0-26A428-arm64e 27.2-26B5091g-arm64e
```

`--build` implies historical search. Historical search filters do not verify a note's claims. Use `./tools/api-history --help` and each command's `--help` for current options.

Each generated comparison lives under `changes/<old-id>--<new-id>/` and contains `README.md`, `FRAMEWORKS.md` for all affected frameworks/libraries, `summary.json`, `changes.jsonl.gz`, and detailed dataset diffs. The README highlights the 25 largest observed API differences. Diffs use `-` for old records and `+` for new records; changed metadata produces both lines. The structured change records classify additions, removals, and changes explicitly and provide evidence references.

Added/removed exports and declaration changes are observed API differences. Library UUID changes are binary differences, counted once per library; they do not identify a semantic change. Strings and internal-function names provide supporting evidence. Export metadata and Objective-C type changes require further investigation before diagnosing ABI or behavior changes. Non-UTF-8 source bytes survive as escaped low surrogates in JSON and readable escapes in diffs; consult the original source byte stream for exact spelling.

An addition means present in the newer capture and absent in the selected older capture. It is an update difference, not an introduction date. Missing datasets remain unknown and do not produce inferred removals. A missing export alone does not establish that the capability was removed from macOS. Unchanged declarations also do not establish unchanged implementation: code-level investigations and live probes remain separate research, linked from [research/README.md](research/README.md).

## Capture after an update

When asked to archive the newly installed macOS update, run:

```sh
./tools/api-history capture
```

Capture records the installed version/build and SDK/Xcode identity, collects system-wide exports plus the existing deeper window-management datasets, compares with the previous baseline of the same architecture, and refreshes the current database. Read the new report under `changes/` to see additions, removals, and metadata changes. To select a particular comparison baseline:

```sh
./tools/api-history capture --previous 27.2-26B5101f-arm64e
```

Capture requires full Xcode and the existing arm64e shared-cache capture helpers. Allow about 10 GB of scratch space, plus space for retained output. It stages and validates data before publishing a snapshot, refuses to overwrite an existing build, retains interrupted/failed capture diagnostics outside `snapshots/`, and rebuilds the catalog and timeline. Read capture diagnostics and `status` if any stage fails; a completed snapshot must not be inferred from time elapsed.

`./tools/api-history index` refreshes the current inventory, derived catalog, and optional timeline after an explicit comparison or a sourced research addition. Register a new note's topic and platform context in optional `research/metadata.json` as described in the [research guide](research/README.md#register-a-new-note); otherwise its context remains unclassified and it is excluded from build-filtered searches.

`verify` checks every readable regular evidence file against its recorded SHA-256 hash using bounded-memory streaming. It skips dataless cloud placeholders without hydration and reports unreadable files and pre-existing broken links. Integrity exceptions are recorded explicitly rather than silently treated as successful hash checks.

The [2026-10-26 integrity check](current/verification.json) passed for the current `26B118` baseline. Older snapshots retain 5,237 timestamp or mode mismatches, with no content-hash failures reported. Their original files and saved integrity records remain unchanged; plain `verify` therefore still reports those older metadata errors.

Directory timestamps and the filesystem's `UF_HIDDEN`/`UF_TRACKED` flags can change when FileProvider publishes or synchronizes a capture. Their original values remain in the inventory and their exact differences are reported as provenance drift. Snapshot membership, types, modes, file sizes and timestamps, symlink targets, hashes, and other flag bits remain strict. [The first live capture's diagnostic evidence](research/updates/26B5112a/fileprovider-metadata-drift.json) records this observed platform behavior without rewriting original inventories.

## Register newly readable cloud evidence

Reading existing cloud evidence for comparison or research can make a placeholder readable and restore slightly different timestamp metadata. Plain `verify` keeps its strict checks. If its diagnostics concern originals previously recorded as dataless, inspect the retrieval and then explicitly register their newly available metadata and first hashes:

```sh
./tools/api-history verify --record-hydrated
./tools/api-history verify
```

Registration accepts only previously dataless originals that become readable with unchanged type, mode, size, and symlink target. It refuses changes to previously hashed evidence and other unexplained metadata drift; it does not make still-dataless files readable or apply a timestamp tolerance. Receipts retain exact old/new metadata and first hashes in `hydration-receipts/`. Original migration inventories remain untouched; snapshots update their current inventories, and original research uses a separate `research/original-inventory.json` baseline. A first available hash establishes the readable baseline; it cannot prove content equality while the file was unavailable. Do not use registration to accept edited evidence.

Updates run on request. No background watcher, scheduled capture, or automatic macOS update is installed. Archive maintenance does not require changing OmniWM source or interacting with the running window manager.
