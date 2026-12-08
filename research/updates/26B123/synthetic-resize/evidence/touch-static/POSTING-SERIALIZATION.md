# Current targeted direct-touch transport trace

Static evidence from captured macOS 27.2 build 26B123 AppKit and SkyLight, arm64e. Input hashes and the equality of captured/current cache maps are retained in `input-identities.json`. Current cache bytes were read only to resolve external stubs, strings and relative jump-table entries. No target, event-posting API, feature-flag function, or device mutation was executed for this trace.

## Sender and encoder

`SLEventPostToPid(pid,event)` builds `{1,pid}` and calls `SLEventPostToPSN`. The latter passes the event record through `postEventsWithStyle` with style2. That path requests TCC post-event access and calls `CGSEncodeEventRecord`; no explicit type18 filter occurs in the inspected posting wrapper. The encoder invokes the common record serializer with flags3/version3 (`0x18276352c–0x182763534`). Public `CGEventCreateData` reaches that same serializer with flags0/version2 (`0x182763410–0x182763418`). Thus public data roundtrip is a useful construction check, but not proof of exact post-transport equivalence.

Both version encoders serialize attached IOHID payload field109 unconditionally for CG types in mask `0xf0401c3e`: 1,2,3,4,5,10,11,12,22,28,29,30,31. **CG18 has a separate exception, not an unconditional exclusion:** it serializes the payload when `WSDirectTouchEventType` is enabled. The feature default calls `_os_feature_enabled_impl("WindowServer","DirectTouchEventType")`. The on-disk cache byte is initially0 (uncomputed); this does not establish the runtime value. A disabled flag skips CG18 IOHID encoding, which would leave the receiver unable to reconstruct touches even when in-memory CG18 decoding succeeds.

Proof: `serialization-HID-gate-v2.asm.txt`, `serialization-type18-exception-v2.asm.txt`, corresponding v3 files, `type29-dispatch-feature-proof.json`, `serialization-stubs.json`, and `_DirectTouchEventTypeDefaultValueFunction` at `0x1826cf22c` in `function-1826cf22c.asm.txt`.

## Legacy CG29 direct-touch format

Current AppKit decoding supports both formats:

- CG18 enters the NSDirectTouch37 branch at `0x18a520778–0x18a5207a4`.
- CG29 reads integer field110 at `0x18a5207ac`; subtype59 enters the same NS37/touch-initialization branch at `0x18a520864–0x18a520868`.

`-[NSEvent CGEvent]` creates CG29 for its NS37 branch (`0x18a54db4c`) but then calls the integer setter with field18/value59 (`0x18a54db58–0x18a54db64`). The inspected current setter ignores field18 for CG29. Its CG29 field110 setter explicitly stores the subtype at record+0x88 (`0x182762960`), and the field110 getter reads the same location (`0x18276189c`). The exact dispatch-table bytes are retained in `type29-dispatch-feature-proof.json`; snippets are in `type29-setter-*.asm.txt` / `type29-getter-*.asm.txt`.

Therefore a bounded construction candidate is CG29 with explicit field110=59, retaining the verified HID parent/child, sender and pixel flags. It must still pass the existing strict NS37/direct-type/exact-phase/coordinate gate and the data serialization check before any targeted receiver test. Whether plain factory output already contains a usable subtype, whether the proposed correction survives serialization, and whether the ordinary target accepts it require runtime evidence. This trace does not label the private factory's apparent mismatch as a platform bug beyond this inspected call path.

## Construction-only helper

`source/TouchSerializationCheck.h` and `.m` export `CheckTouchSerialization(CGEventRef)`. They serialize with public `CGEventCreateData`, reconstruct with `CGEventCreateFromData`, then compare CG type/flags/timestamp/global point/fields51,91,92,18,110,146 plus inspected IOHID parent/child type/flags/sender/digitizer x/y/identity/event-mask. They never create NSEvent, so this check does not advance AppKit touch lifecycle caches. They post no events. Inspection is bounded to depth4/16 children and does not claim to compare every property. The helper has not been built or run by this agent.

## Alternate targeted wrapper

`SLEventPostEventToPSN` / `SLSEventPostEventToPSN` use a different primary-connection transport after the same encoder. The current ABI is compatible with `int32_t fn(CGEventRef event, ProcessSerialNumber target)` where PSN is passed **by value**, supplied by `GetProcessForPID`. It is not a PSN-pointer call and not a TCC bypass. Both still request post-event access. See `alternate-wrapper-abi.md` and its bounded evidence. Changing this wrapper alone cannot repair encoder omission of an IOHID payload.

## Limits and stop boundary

The failed targeted CG18 trial does not distinguish client serialization loss, a later dispatch restriction, unsupported event format, or coalescing without the data check and corrected CG29 construction probe. It does not establish SIP-required access. No global posting, virtual device, registry change, feature override, or code in another process was attempted. The next bounded evidence is construction-only field/payload retention and exact NS37 decoding, followed only by the parent's explicitly controlled disposable receiver test if those gates pass.
