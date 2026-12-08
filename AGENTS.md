# AI Research and Archive Operations

This folder is the authoritative local archive for the included macOS runtime captures and research. Keep original evidence intact. Generated reports summarize observations; historical notes retain their original claims and are not blanket proof of present-day behavior.

## Start here

1. Read [README.md](README.md), [current/README.md](current/README.md), and the relevant entries in [catalog.json](catalog.json). The current inventory is the primary view; [TIMELINE.md](TIMELINE.md) is optional capture history.
2. Run `./tools/api-history status` to check coverage, incomplete captures, and recorded integrity exceptions.
3. Search a bounded topic: `./tools/api-history search "QUERY" --framework FRAMEWORK --limit 20`. This searches current API observations and supporting research. Use `--kind` for a single API/evidence kind and `--json` for structured results. Use `--history` or `--build BUILD` only for explicit historical questions.
4. Read the matching record and source evidence. Check both snapshot manifests before interpreting a comparison.

## Current inventory policy

The user chose one database on 2026-10-26 rather than tracking which release each API arrived in, and explicitly asked to consolidate all research findings, verified APIs, corrected signatures, probes, restrictions and evidence. [current/api.sqlite](current/api.sqlite) contains the latest captured runtime presence plus durable research knowledge. Keep exact tested, analyzed and source build contexts; no per-entry arrival dates. Do not union old captures into current presence or present an old test as current-build revalidation. Preserve originals and historical comparisons.

The user's categories are public, private and restricted, where restricted means evidence establishes disabling SIP is required. Entitlement denial, ownership checks, missing permissions, PAC failure and no-op submissions do not establish that requirement by themselves. Use API-specific evidence for public classification; a public framework includes private exports. Keep unsupported or conflicting classifications unknown. Do not silently resolve contradictory findings or discard rejected signatures. See [knowledge/README.md](knowledge/README.md).

Run `./tools/api-history index` to refresh the database and indexes. Unchanged capture/research inputs reuse it; `current --rebuild` forces regeneration. Curated findings live in `knowledge/curated/*.json`; source ingestion includes all regular research/legacy assets, preserving recognized text and hashing binary/compressed evidence without re-running it. Search rejects a missing or stale database. Rebuilds stage it before replacing it and preserve the previous database on failure. A successful update capture compares before refreshing current; a failed comparison leaves the prior database in place.

Dataset status and supplementary evidence links stay explicit. Missing coverage means unknown, not removed. Export/declaration/UUID/string differences do not capture all implementation or behavior changes. Curated corrections appear before source claims in search; `--research` selects knowledge, `--tested-build` requires actual recorded test context, and `--category` filters categories. Source/platform context belongs in `source_contexts`, static-only context in `analyzed_contexts`, and actual live test context in `tested_contexts`. Do not expand capture scope, run live probes or collect fresh system data merely to refresh this database.

Legacy runtime/SDK captures retain their original formats under [legacy/](legacy/README.md). They are outside the runtime snapshot catalog and `api-history verify`; their guide links a complete SHA-256 manifest and migration inventories. Preserve the legacy originals and use the current capture workflow for future updates.

## Evidence rules

- Cite the exact macOS version, build, architecture, dataset, and relative evidence path. For text, include line numbers; for `changes.jsonl.gz`, identify the matching record and API/library. Keep source observations separate from your interpretation.
- Say **first observed in this archive**, **no longer observed in this capture**, or **changed between these builds**. Do not infer an exact introduction/removal release from incomplete samples.
- A missing dataset means **not captured**. Never count its contents as an empty API set or infer additions/removals against it.
- UUID changes identify binary changes, not behavioral changes. String and internal-function-name differences are supporting evidence. Export metadata and Objective-C declaration/type differences do not alone establish compatibility impact.
- Preserved notes can contain mistaken signatures, incompatible platform labels, speculative performance numbers, outdated paths, and commands that alter live processes. Their own use of “verified” is a historical claim. Prefer the underlying build-specific evidence and state when a claim cannot be independently checked here.
- Use [migration.json](migration.json) to resolve former paths found in preserved sources; `legacy_migrations` maps the former OmniWM `macos26api` root, and `workspace_relocations` points to the current external OmniWM research/reference path map. Use relative links in every newly written document. Do not rewrite historical originals merely to repair their links or wording.

## Archive an explicitly requested update

Run `./tools/api-history capture` only when the user asks to capture an installed macOS update. Its default baseline is the latest archived capture of the same architecture; use `--previous SNAPSHOT_ID` when the research question requires a different baseline. Never infer architecture from `uname -m` alone: the current collectors capture the arm64e dyld shared cache.

Capture uses Python 3 standard-library orchestration and the existing full-Xcode helpers. Check available space first: the arm64e cache collector needs approximately 10 GB of scratch space, in addition to retained output. It records macOS and Xcode/SDK identity but does not capture SDK datasets. Preserve system-wide export coverage and the existing deeper window-management capture scope.

Use the staging workflow built into the CLI. Do not copy partial files directly into `snapshots/`, overwrite an existing build, delete failed diagnostics, or mark unfinished work complete. Diagnose failure from actual exit status, validation, and output coverage. After success, inspect `status`, the new manifest, and the generated comparison; run `verify`.

## Formerly dataless evidence

Comparisons or research reads can retrieve existing cloud placeholders and restore different timestamp metadata. Plain `./tools/api-history verify` remains strict and never registers these transitions automatically. Inspect its diagnostics and the retrieval context; when an original previously recorded as `SF_DATALESS` with `skipped_dataless` becomes readable, use `./tools/api-history verify --record-hydrated`, then rerun plain `verify`.

This explicit command establishes first hashes only for those originals, requiring unchanged type, mode, size, and symlink target. It rejects previously hashed evidence changes and other unexplained metadata drift; it adds no timestamp tolerance and does not retrieve still-dataless files. Before/after evidence is retained in [hydration-receipts/](hydration-receipts/), original migration inventories remain unchanged, and original research may gain `research/original-inventory.json` as a derived baseline. Do not hand-edit inventories or use registration to accept edited evidence. A first readable hash does not prove the original unavailable bytes matched it.

Directory timestamps and only `UF_HIDDEN`/`UF_TRACKED` flag differences are non-authoritative filesystem provenance, reported exactly without rewriting saved records. File timestamps, sizes, SHA-256 hashes, modes, types, symlink targets, snapshot membership, and other flag bits remain authoritative. Inspect the [observed publication drift](research/updates/26B5112a/fileprovider-metadata-drift.json) before mistaking such presentation metadata for changed bytes; never use this distinction to accept a file-content or file-timestamp change.

## Comparisons and sourced notes

Use `./tools/api-history compare OLD_ID NEW_ID` for an explicit same-architecture comparison. Read `changes/OLD_ID--NEW_ID/README.md` and its `summary.json`; `FRAMEWORKS.md` lists all affected frameworks/libraries. Detailed diffs use `-`/`+` for old/new records; use authoritative `changes.jsonl.gz` records for explicit change classification and evidence references. Non-UTF-8 source bytes are preserved with `surrogateescape` and represented as escaped low surrogates in JSON; readable diffs escape them. Line references count LF-delimited source records, retaining embedded CR characters. Original snapshot `Diff/` reports are historical evidence and remain unchanged, including any counting defects corrected by the new comparison tooling.

Add new research as a separate Markdown note under the appropriate `research/` topic directory. State the question, exact platform/build/architecture where known, evidence paths and line/record references, observations, conclusions, and unresolved claims. If context is unavailable, write “unknown”; do not derive a build from a document's filesystem timestamp.

Register the note in optional `research/metadata.json`: each archive-root-relative path maps to an object containing `topic`, `builds` (a list of exact build strings), `platform_context`, and `evidence_status`. Use an empty build list when the exact build is unknown. See the [registration example](research/README.md#register-a-new-note). Unregistered notes remain unclassified and do not match build-filtered searches. Update [research/README.md](research/README.md) for a new topic or document, then run `./tools/api-history index` to rebuild derived indexes. Avoid editing `catalog.json` or `TIMELINE.md` by hand.

## Boundaries

- Preserve original snapshot contents, helper scripts, metadata, symlinks, and cloud placeholders. Verify readable regular files with the CLI's streaming SHA-256 checks; record unavailable evidence and pre-existing broken links. Do not fabricate hashes or automatically hydrate every placeholder.
- Never launch, stop, signal, install, or replace OmniWM or another live app to maintain this archive. Do not execute live-window probes from historical notes without a separate explicit request.
- Do not change OmniWM source, specialized project/performance archives, or macOS settings as part of archive maintenance.
- Do not install background automation. Keep capture and update operations explicit and local.
- Keep investigation bounded to the user's question. Present unsupported behavioral implications as hypotheses and stop when the relevant evidence and its limits have been established.
