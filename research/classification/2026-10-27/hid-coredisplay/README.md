# HID client and CoreDisplay classification review

Static review on 2026-10-27. No helper was compiled or run, no fresh runtime capture was collected, and no process or setting was changed. The historical 26A428 probe records remain historical; this review does not add tested-build results.

The eight recommendations, exact evidence line ranges, pinned source URLs, analyzed contexts, and limits are in [recommendations.json](recommendations.json). Original source URLs, commits, SDK paths, dates, and SHA-256 hashes are in [sources.json](sources.json).

| API | Category | Basis |
|---|---|---|
| IOHIDEventSystemClientActivate | private | Exact Apple caller imports the HID client private interface; explicit private module and PrivateHeaders install metadata. |
| IOHIDEventSystemClientCancel | private | Same positive private-interface evidence, with its own exact call site. |
| IOHIDEventSystemClientRegisterEventBlock | private | Exact Apple monitor/test callers use the private HID client interface. |
| IOHIDEventSystemClientScheduleWithDispatchQueue | private | Exact historical Apple test caller imports the private HID client interface; archived runtime presence is separately retained. |
| IOHIDEventSystemClientCreate | unknown | Existing export and historical creation probe are established, but no exact positive Apple declaration/caller was found within the bounded review. |
| CGXDisplayDeviceGetHDRScalingFactor | unknown | SDK/runtime export presence and historical external-call crash claim do not establish documentation visibility. |
| CGXDisplayGetVBLTiming | unknown | Same limitation, with its own exact SDK/runtime export record. |
| CGXIsHDREnabled | unknown | SDK/runtime export and historical declaration claim; the paired working-catalog crash sentence does not name this function. |

## Positive HID interface evidence

Apple IOKitUser commit `323ead896d04424f87184d8f6ff0cce811aab106` defines `IOKit_Private` at [apple-IOKit.private.modulemap](apple-IOKit.private.modulemap), lines 1–3, and includes `hid/IOHIDEventSystemClient.h` at lines 47–55. Its [project file](IOKitUser.xcodeproj--project.pbxproj), lines 2540–2578, installs that header in `PrivateHeaders/hid`. These are affirmative private-interface designations.

The distinct public `hidsystem/IOHIDEventSystemClient.h` is in the public module at [apple-IOKit.modulemap](apple-IOKit.modulemap), line 91. The copied [macOS 27.0 SDK header](sdk-public-IOHIDEventSystemClient.h), lines 33–115, exposes the simple-client property/service interface. The private classifications above combine positive private build metadata with exact Apple call sites; public-header absence by itself was not used to classify an API.

Exact calls are in [HIDEventSystemClient.m](apple-HIDEventSystemClient.m), lines 271 and 276; [IOHIDEventSystemMonitor.c](apple-IOHIDEventSystemMonitor.c), line 763; and [TestIOHIDSystemIdleTime.m](apple-1446.40.16-TestIOHIDSystemIdleTime.m), lines 60–69. The scheduling example is pinned to IOHIDFamily-1446.40.16 (`9bffb7cdc7a8fa18fd6c2d84b35455b67d40a7f0`), while activation/cancellation/monitor evidence uses commit `777ccd9698845aadf711e32d843c8c9b777431d9`. Source versions are not mapped to a tested macOS build.

The Apple-published `hid.subproj` client headers downloaded at the inspected IOKitUser commit are zero-byte placeholders. They are retained with their actual hashes and size, rather than represented as readable declarations. This limits the exact `Create` conclusion.

## Signature discrepancy to retain

The historical [private API catalog](../../../private-apis/privateapi.md), lines 1031–1035, declares `IOHIDEventSystemClientRegisterEventBlock` with two arguments. Apple's monitor call at line 763 supplies four: client, block, target, and refcon. Its historical test supplies the same four-argument call at lines 60–67. This is a concrete static discrepancy requiring a correction/review record; it does not establish a complete replacement ABI signature or current behavior. No call was executed here.

## CoreDisplay and SIP limits

The copied [SDK stub](sdk-CoreDisplay.tbd) establishes exact CoreDisplay export names at lines 31, 52, and 66. It is not a public header or an API support guarantee. The historical [working catalog](../../../private-apis/workingapi.md), line 248, describes `CGXDisplayGetVBLTiming` and `CGXDisplayDeviceGetHDRScalingFactor` as server-internal and reports external-client crashes. Preserve that result under its existing 26A428 context. Do not extend the crash result to `CGXIsHDREnabled`, which the sentence does not name.

No positive API-specific public/private declaration was established for these three CoreDisplay functions within the bounded review. They remain unknown. Neither the old crashes, a private interface, nor permission/entitlement constraints establish that SIP must be disabled. Consequently none of these eight APIs receives the restricted category from this review.

## Stop boundary

Reviewed installed SDK header/stub evidence, the archived declaration/probe records, pinned Apple IOKitUser module/build metadata, and relevant Apple IOHIDFamily callers. Bounded source checks found no exact `IOHIDEventSystemClientCreate` caller in the inspected Apple revisions. Search was stopped without using third-party declarations or private-by-absence reasoning to force the remaining categories.
