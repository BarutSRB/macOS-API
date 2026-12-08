# Independent paced input source review

Verdict: accepted for freezing, building, and strict zero-round capability. A timed benchmark remains conditional on actual native geometry and lifecycle passing all grow, shrink, held-start, held-step and held-end gates. No build, live posting, app mutation or product edit was performed by this reviewer.

## Confirmed source checks

- `StartPacedExternalMouse` captures the shared Mach start before target/screen lookup, object/link creation and scheduling. Full request timing includes the first display wait and the interval to the second callback.
- Callback one submits down and the activation drag. Callback two submits one Changed update and, for full mode, mouse-up. The link is invalidated after the second callback; no sleeps, extra callbacks, readiness assumptions or cadence retries are used.
- Every posted event uses the bound target PID/PSN route. Actual delivery, exact native/content/draw/CG geometry, unchanged sentinel and live-resize state remain separate receiver gates.
- Finish is idempotent, invalidates/releases the display link, clears the stored completion and pending pacer, and emits one request-correlated response. Cancellation or rejection after a held begin attempts target-only mouse-up when the target remains alive.
- Driver requests are serialized. Its operation deadline only fails the operation; cleanup quits only the newly owned fixture/controller. A display callback that never arrives cannot produce success.
- Cached permission booleans are refreshed during initialization and transport selection, outside timing. Every event still validates the main thread, bound live target, CGEvent type, encoded PID and the selected route's PSN/function. Raw OS statuses and actual receiver completion remain authoritative. There is no permission prompt or settings write.
- Current public/private transport response uses `selected`, and both capability and benchmark drivers check the same key.
- Standalone Objective-C build inputs remain outside the product checkout.

## Reporting limits

- Accepted posts and callbacks do not establish receiver readiness. Failed geometry/lifecycle gates invalidate timing claims.
- Full mouse completion is sender start through actual native geometry plus gesture-end notification, including display cadence. Held steps measure updates in an already active gesture and must be reported separately.
- Drawing and independent CG bounds are acceptance checks. The primary clock is not screen presentation latency.
- `observe` requires a fresh native setter count but does not enforce exactly one. Inspect and report the actual `native_call_delta` distribution before claiming one setter per operation.
- Normal benchmark input logging is disabled. Frame cadence is justified by observed drag coalescing; its cost must remain included even if it makes full gestures slower than AX.
- Cached trust is a prerequisite snapshot, not a claim that permissions cannot be revoked or that dispatch bypasses OS enforcement.

## Reviewed source hashes

- `MousePacer.h`: `acb32abd64b96f63128ef0ce963f139150e97c488762560f25bcba4f94e98365`
- `MousePacer.m`: `167ea69f54ff96e82911720abbe48c03fa79660f25c04f9e48dd20f6a56bc457`
- `ExternalMouse.h`: `b0a6f69f7f7fb046015b790de6f120a4addf8437481bf707ff5997628c5f1eba`
- `ExternalMouse.m`: `42de2e5bde4df33511c36ca8a2e2cc954dc7a4be655f852428f1a0238f7f39af`
- `BenchController.m`: `ede2e7750701ce05cac722f5cb8924328a92dd922d9bc2f2c52152dd24a1adb9`
- `BenchCommon.h`: `b3cb2eb5ad1711b5abb2a34cf9e37d0156336bee8d071ead0234707eeb6096c8`
- `BenchFixture.m`: `c07be379f991a47783bdc3bec0303ea35bdaddc564b8db4c75a9b0da1d0b9331`
- `benchmark.py`: `24728c78d0da57faddb6812aec68185ac39162a39520259598b5433fd65c463a`
- `capability.py`: `531069c3a18f68238d54e0495413da366dc5e9a2c73f30470f4c53ab98c8f8bb`
- `build.py`: `0a5be581368fa80ef2ef4389ae52c44a440d3a4b9304eeb4cd8f54ff02e6ae19`
- `EventTransport.h`: `a40c6eae5116253b6bb80e64641b201e91ddb26aeac953d0383d9e0651bd8afc`
- `EventTransport.m`: `a48f8c32fea8e8fd07388e393a815bb8c28ec357399c87badf5795390bbdc366`
