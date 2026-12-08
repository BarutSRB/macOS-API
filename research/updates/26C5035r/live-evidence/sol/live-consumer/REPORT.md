# Fixture exclusion and actual edgeSwipeSuppression consumer

Static, read-only follow-up on macOS27.3 build26C5035r arm64e. No app control, injection, probes or builds. Binary identity, extraction commands, complete direct-BL census and exact read coverage are in [proof.json](proof.json). Selected assembly was produced with otool from the retained thin consumer; LC_FUNCTION_STARTS via the retained Image helper supplies bounded intervals. Thirteen complete bounded ASM bodies and one partial body were read. No Ghidra import was needed.

## Fixture

Floating-level NSPanel is not a reliable exclusion. OmniWM `Sources/OmniWM/Core/Rules/WindowEligibilityPolicy.swift`118–121 only special-cases levels at/above statusWindow, and145–160 admits AXFloatingWindow/AXDialog roots that have chrome or main/modal evidence. AXUnknown **role** is rejected by `Core/Ax/AXWindowEnumeration.swift`278–280 using `AXWindowService.shouldTreatAsTopLevelWindow` in `Core/Ax/AXWindow.swift`239–240 (AXWindow only), but direct evaluation at eligibility130–132 merely requires explicit inclusion. AXUnknown subrole is a different case.

The robust disposable fixture is an own NSWindow overriding its accessibility role to AXHelpTag. `WindowEligibilityPolicy.isExternalSurface`28–30 unconditionally recognizes that role. `WindowRuleEngine.decision`114–115 returns externalSurfaceDecision **before** selecting user rules; externalSurfaceDecision184–195 has disposition.unmanaged. This uses existing behavior and requires no OmniWM/settings changes. Driver must verify the actual exported role before showing/testing; this child did not run that fixture.

## Consumer chain

The new imported trait's stub is0x100493c78 (consumer nm line1032; otool indirect table gives symbol index1034). Exactly one direct BL in __text targets that stub, at0x10015ec40 in interval[0x10015e9cc,0x10015ed18).

[Consumer](edge-trait-consumer-10015e9cc.asm)102–118 loads a once-built GestureTag set and tests membership through0x1003e5520. [Membership helper](edge-consumer-gate.asm)10–44 hashes and compares GestureTag values; it is not an entitlement gate. The [once-builder](edge-consumer-once.asm)21–117 obtains six show-direction tags and builds a set (125–193). Their fully read initializer files `local-100159924.asm`, `local-100159a28.asm`, `local-10015a9fc.asm`, `local-100159bdc.asm`, `local-100159de4.asm`, `local-10015ab00.asm` each resolve the show case at38 and call the named tag factory at48: Campo, ControlCenter, Dock, MenuBar, NotificationCenter, StageManagerStrip.

For a tag in that set, consumer158–161 fetches edgeSwipeSuppression and wraps it with GestureNodeMatcher.trait. It constructs RelativePosition.any (168–177) and passes failureRequirement/outgoing/regular enum descriptors to the relation helper (178–187). [Relation constructor](relation-constructor.asm)178–184 calls the fully named GestureRelation(type:direction:role:target:position:) constructor. Consumer201–202 returns an empty array when the tag is not in the set.

[Registration](edge-consumer-registration.asm)65–109 builds an array of nine relation-rule closures; the last is thunk0x10015f704 at+0xa0. [Thunk](edge-consumer-thunk.asm)6–9 forwards a tag into this consumer. Registration111–133 obtains SystemGestureManager.allTags and passes the closure array into0x100159288. The partially read [global-config builder](local-100159288.asm)207–217 calls the relation fold then SystemGestureGlobalConfiguration(tag:enabled:relations:). [Fold](edge-relation-rules-fold.asm)10–25 invokes each closure for the tag;26–89 concatenates returned GestureRelation arrays.

This is concrete system-gesture arbitration plumbing: selected show gestures receive a regular outgoing failure requirement targeting nodes carrying edgeSwipeSuppression. It does not establish a general client command to turn off all edge swipes, alter global preferences or control foreign windows. Runtime arbitration order/visible effects and the later submission path were not executed or exhaustively traced.

## Typed local test availability

Installed Xcode SDK Gestures.framework contains only Gestures.tbd (including version symlinks); no headers or Swift module/interface were found. Therefore that SDK supplies no directly importable typed GestureTrait/GestureNodeMatcher declarations. No compile was attempted.
