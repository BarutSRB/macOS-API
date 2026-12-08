# Current native tiling caller

Prepared for macOS 27.2, build 26B5112a, arm64 host. No native tiling request was executed during preparation. No OmniWM source, archive evidence, running windows, or system settings were changed.

Build:

```sh
xcrun clang -target arm64-apple-macos15.0 -O2 -c NativeABI.c -o NativeABI.o
xcrun swiftc -O main.swift NativeABI.o -Xlinker -export_dynamic -o native-tiling
```

Read-only modes:

```sh
./native-tiling --inspect
./native-tiling --shared
./native-tiling --abi-selftest
```

Controlled foreign-window operation (only root investigator should execute against selected targets):

```sh
./native-tiling --execute --window WINDOW_ID --pid EXPECTED_PID --position left
./native-tiling --execute --window WINDOW_ID --pid EXPECTED_PID --position untile
```

The exact CGWindowID/owner PID pair must exist immediately before dispatch. It will not target frontmostWindow, launch applications, issue AX writes, or restore automatically. It returns when the synchronous API returns, without claiming the geometry has settled. The investigator must observe target events/geometry separately and decide when restoration is complete.

Supported positions: top, left, bottom, right, center, fill, untile, topLeft, topRight, bottomLeft, bottomRight, leftAndRight, rightAndLeft, topAndBottom, bottomAndTop, quarters, rightQuarters, leftThreeUp, rightThreeUp, topThreeUp, bottomThreeUp. Arrangement positions can affect multiple windows and should be used only when the investigator has explicitly selected the relevant windows.

## ABI evidence

Current capture: /Users/barut/Desktop/macOS-API-Research/snapshots/27.2-26B5112a-arm64e/Binaries/WindowManager . Runtime framework: /System/Library/PrivateFrameworks/WindowManager.framework/WindowManager . The capture's __TEXT base is 0x1d29c0000.

- Current exported shared getter: $s13WindowManagerAAC6sharedABvgZ, offset 0x61318, address 0x1d2a21318. It produces the retained native object in x0; the wrapper releases that owned reference using swift_release.
- Current exported request initializer: $s13WindowManager0aB21TilingPositionRequestV6target06tilingD0A2C6TargetO_AC0D0OtcfC, offset 0xb2204, address 0x1d2a72204. Instructions read target UInt32 at x0+0, tag byte at x0+4, position byte at x1, and write those to output x8+0, +4, +5.
- Current exported tile method: $s13WindowManagerAAC017synchronouslyTileA0yyAA0aB21TilingPositionRequestVKF, offset 0x61dac, address 0x1d2a21dac. Instructions read request [x0] and [x0+4], load instance member [x20+0x10], and call 0x1d2a946a4 with the copied request pointer in x0. x21 is Swift's error channel.
- Current enum case constants are read from the corresponding exported mFWC symbols at runtime, rather than copied from the menu's distinct 1-based Objective-C positions. .window is tag 0, .frontmostWindow tag 1, .top tag 0, .left tag 1, .untile tag 6; all 21 position tags are printed by --inspect.
- NativeABI.c uses Clang's swiftcall, swift_context, swift_indirect_result, and swift_error_result attributes. NativeABI.s verifies the actual generated registers, including preservation of the caller's x20. The wrapper that declares an unused swift_context parameter does not read it; Clang requires it before swift_error_result. Swift's free external declaration has only the three meaningful ordinary arguments, while x21 passes the throwing result.
- --abi-selftest uses a local Swift function through the exact same native_tile wrapper. A synthetic NSError with domain NativeTilingABIProbe/code 444 was thrown and caught correctly, followed by a successful nonthrowing call that cleared the error channel. This tests calling convention only; it never dispatches to the system tiling method.

No Swift private class or enum type is forged, no handwritten assembly executes, and no guessed enum value is sent. This is an ABI-level exploratory harness, not proposed production integration code.
