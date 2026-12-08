# Permissions and file panels in macOS 27.3

Static comparison of 26C5056a → 26C60, arm64e dyld shared cache. Record numbers below are one-based decompressed ordinals. [Old manifest][old-manifest] · [New manifest][new-manifest] · [Comparison][comparison] · [Change ledger][ledger]

1. **The AppKit, HIServices and SkyLight Objective-C comparisons report zero changes.** Their string changes are 24, 1 and 2 pairs respectively. In every pair the path after `/Sources/` is identical, with a new build-root prefix. AppKit and HIServices still have changed image UUIDs, records 185 and 189. TCC and AccessibilityFoundation have cache exports and image coverage here. Their focused Objective-C and strings were not captured. Neither has export deltas. TCC retains UUID `3761BC52-A8BE-3874-87A9-BADE77A0041C` at image-list line 2770 in both builds. AccessibilityFoundation has a changed UUID at record 440 and retains the class and metaclass exports for `AXFRecentlyDeniedApplication` at new export lines 656851 and 656904. The four new `libAccessibility` Live Activity hidden-client exports at records 147–150 are an adjacent permission-related surface. Their callers and effect are untraced. [AppKit strings][appkit-diff] · [HIServices strings][hiservices-diff] · [SkyLight strings][skylight-diff] · [Old cache images][old-images] · [New cache images][new-images] · [New exports][new-exports] · [Whole-cache triage](whole-cache-triage.md)

2. **The posted-input tag and route-report path carry forward within the function screen's coverage.** None of the seven SkyLight candidates is in `CGXMarkUpSyntheticEvent`, `WSEventLiveActivityNotifyOfRouting`, `live_activity_notify_of_routing`, `SLAccessControlAuditTokenNotifyForTarget` or `SLSEventRecordLength`. Their 26C60 unslid starts are in function-start lines 6634, 5966–5967, 6610 and 1254. The previous 288-byte record and tracking-byte layout remain supported by the screen and the unchanged ObjC type encoding in `ObjC/SkyLight.txt` line 189. The TCC option and notification routine are still in the SkyLight strings at lines 8073 and 9012 and the TCC exports at new lines 3446752 and 3446892. This preserves the static evidence for tagging eligible synthetic posts and reporting on routing. [SkyLight screen][skylight-screen] · [26C60 function starts][skylight-functions] · [26C60 ObjC][skylight-objc] · [26C60 strings][skylight-strings] · [26C5056a analysis][prior]

3. **Both HIServices feature predicates still return true in the captured code.** The 2,068 paired functions screened unchanged. Apple `nm -nm` shows both `_AXPerAppPermissionsFeatureEnabled` and `_HIS_AXDisplayInUseEnabled` at `0x192a1055c` in 26C60 (output lines 1889–1890). The prior body at that shared address was `mov w0, #1; ret`. The trust-query export and its target options remain at new export lines 54418 and 55028–55029. Feature availability in code and the authorization granted to any given process are separate observations. [HIServices screen][hiservices-screen] · [26C60 HIServices image][hiservices-bin] · [26C5056a predicate analysis][prior-ax] · [New exports][new-exports]

4. **Open/save selection validation remains present. The save side now passes filenames through an existing conversion helper.** The AppKit screen does not flag the open confirmation, `NSOSPFileSelection.validate:`, the entry validators, changed-path alerts, or selection-scoped sandbox extension issuance. The declarations remain at AppKit ObjC lines 37377–37435, 43572–43573, 43643, 43666 and 43701. The changed-location open warning remains at AppKit strings line 15948. Both image symbol tables still show the `_SANDBOX_EXTENSION_CANONICAL` and `_sandbox_extension_issue_file_to_process` imports. The screen does flag two save bodies. In 26C60, `_checkOKForSaveModeAndContinue` calls `__NSNavPosixNameForHFSName` at `0x18a9f19c0` before constructing the selection and at `0x18a9f1a60` on a conditional filename-update path. The `_cancelAndCreateNewDocument:` block adds the same call at `0x18a9eb060` and passes its result to the subsequent message. The paired 26C5056a bodies lack these calls. OmniWM's theme export uses `NSSavePanel` at HEAD `4227d2af9`, `Sources/OmniWM/UI/AppThemingSheets.swift:187–192`. Exact filename and UI behavior in OmniWM are unverified. [AppKit screen][appkit-screen] · [26C60 AppKit ObjC][appkit-objc] · [26C60 AppKit strings][appkit-strings] · [26C5056a panel analysis][prior-panel]

The AppKit branch addresses above are from the extracted `Binaries/AppKit` in each snapshot. Reproduce the two 26C60 checks from the archive root with the following commands. For 26C5056a use the same commands with build `26C5056a` and corresponding half-open ranges `0x18a9f1954–0x18a9f2024` and `0x18a9eb078–0x18a9eb114`.

```sh
xcrun llvm-objdump -d --section=__text --start-address=0x18a9f1924 --stop-address=0x18a9f202c snapshots/27.3-26C60-arm64e/Binaries/AppKit
xcrun llvm-objdump -d --section=__text --start-address=0x18a9eb020 --stop-address=0x18a9eb0e4 snapshots/27.3-26C60-arm64e/Binaries/AppKit
```

The inherited function screen compares normalized instructions and references. External target identity can remain unresolved. Current-build grants, visible indicators, file-panel behavior and timing are unmeasured. No production code or hot path changed as part of this research. [Screen method][screen-method] · [Previous build live check][prior-live]

[old-manifest]: ../../../../../snapshots/27.3-26C5056a-arm64e/manifest.json
[new-manifest]: ../../../../../snapshots/27.3-26C60-arm64e/manifest.json
[comparison]: ../../../../../changes/27.3-26C5056a-arm64e--27.3-26C60-arm64e/README.md
[ledger]: ../../../../../changes/27.3-26C5056a-arm64e--27.3-26C60-arm64e/changes.jsonl.gz
[appkit-diff]: ../../../../../changes/27.3-26C5056a-arm64e--27.3-26C60-arm64e/strings-AppKit.diff
[hiservices-diff]: ../../../../../changes/27.3-26C5056a-arm64e--27.3-26C60-arm64e/strings-HIServices.diff
[skylight-diff]: ../../../../../changes/27.3-26C5056a-arm64e--27.3-26C60-arm64e/strings-SkyLight.diff
[old-images]: ../../../../../snapshots/27.3-26C5056a-arm64e/Cache/images.tsv
[new-images]: ../../../../../snapshots/27.3-26C60-arm64e/Cache/images.tsv
[new-exports]: ../../../../../snapshots/27.3-26C60-arm64e/Cache/exports.tsv.gz
[skylight-functions]: ../../../../../snapshots/27.3-26C60-arm64e/Symbols/SkyLight_function_starts.txt
[skylight-objc]: ../../../../../snapshots/27.3-26C60-arm64e/ObjC/SkyLight.txt
[skylight-strings]: ../../../../../snapshots/27.3-26C60-arm64e/Strings/SkyLight.txt
[hiservices-bin]: ../../../../../snapshots/27.3-26C60-arm64e/Binaries/HIServices
[appkit-objc]: ../../../../../snapshots/27.3-26C60-arm64e/ObjC/AppKit.txt
[appkit-strings]: ../../../../../snapshots/27.3-26C60-arm64e/Strings/AppKit.txt
[skylight-screen]: ../claude/fndiff/SkyLight.json
[hiservices-screen]: ../claude/fndiff/HIServices.json
[appkit-screen]: ../claude/fndiff/AppKit.json
[prior]: ../../../../../research/updates/26C5056a/README.md
[prior-ax]: ../../../../../research/updates/26C5056a/evidence/sol/hiservices-permissions.md
[prior-panel]: ../../../../../research/updates/26C5056a/evidence/sol/appkit-file-panels.md
[prior-live]: ../../../../../research/updates/26C5056a/LIVE-CHECK.md
[screen-method]: ../../../../../research/updates/26B118/evidence/fndiff-v2/METHOD.md
