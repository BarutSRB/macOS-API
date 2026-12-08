import AppKit
import Darwin

@_silgen_name("native_shared")
func nativeShared(_ fn: UnsafeMutableRawPointer) -> UnsafeMutableRawPointer
@_silgen_name("native_construct")
func nativeConstruct(_ fn: UnsafeMutableRawPointer, _ target: UnsafeRawPointer, _ position: UnsafeRawPointer, _ output: UnsafeMutableRawPointer)
@_silgen_name("native_tile")
func nativeTile(_ request: UnsafeRawPointer, _ owner: UnsafeMutableRawPointer, _ fn: UnsafeMutableRawPointer) throws
@_silgen_name("native_release")
func nativeRelease(_ object: UnsafeMutableRawPointer, _ fn: UnsafeMutableRawPointer)

@_silgen_name("native_abi_throw_probe")
public func nativeABIThrowProbe(_ request: UnsafeRawPointer) throws {
    if request.load(as: UInt8.self) != 0 { throw NSError(domain: "NativeTilingABIProbe", code: 444) }
}

func emit(_ value: [String: Any]) {
    let data = try! JSONSerialization.data(withJSONObject: value, options: [.sortedKeys])
    print(String(data: data, encoding: .utf8)!)
    fflush(stdout)
}
func fail(_ message: String) -> Never { emit(["error": message]); exit(2) }
let frameworkPath = "/System/Library/PrivateFrameworks/WindowManager.framework/WindowManager"
guard let handle = dlopen(frameworkPath, RTLD_NOW | RTLD_LOCAL) else { fail(String(cString: dlerror())) }
func symbol(_ name: String) -> UnsafeMutableRawPointer {
    guard let p = dlsym(handle, name) else { fail("Missing symbol: \(name)") }
    return p
}
let prefix = "$s13WindowManager0aB21TilingPositionRequestV0D0O"
let names = ["top", "left", "bottom", "right", "center", "fill", "untile", "topLeft", "topRight", "bottomLeft", "bottomRight", "leftAndRight", "rightAndLeft", "topAndBottom", "bottomAndTop", "quarters", "rightQuarters", "leftThreeUp", "rightThreeUp", "topThreeUp", "bottomThreeUp"]
let tags: [String: UInt32] = Dictionary(uniqueKeysWithValues: names.map { name in
    (name, symbol(prefix + String(name.utf8.count) + name + "yA2EmFWC").load(as: UInt32.self))
})
let targetPrefix = "$s13WindowManager0aB21TilingPositionRequestV6TargetO"
let windowTag = symbol(targetPrefix + "6windowyAEs6UInt32VcAEmFWC").load(as: UInt32.self)
let frontmostTag = symbol(targetPrefix + "09frontmostA0yA2EmFWC").load(as: UInt32.self)
let args = Array(CommandLine.arguments.dropFirst())
if args.isEmpty || args == ["--inspect"] {
    emit(["mode": "inspect", "framework": frameworkPath, "targetTags": ["window": windowTag, "frontmostWindow": frontmostTag], "positionTags": tags])
    exit(0)
}
if args == ["--abi-selftest"] {
    guard let processHandle = dlopen(nil, RTLD_NOW), let probeFn = dlsym(processHandle, "native_abi_throw_probe") else { fail("Missing synthetic ABI self-test symbol") }
    let probeMemory = UnsafeMutableRawPointer.allocate(byteCount: 1, alignment: 1)
    probeMemory.storeBytes(of: UInt8(1), as: UInt8.self)
    var caughtExpected = false
    do { try nativeTile(probeMemory, probeMemory, probeFn) }
    catch {
        let error = error as NSError
        caughtExpected = error.domain == "NativeTilingABIProbe" && error.code == 444
        emit(["event": "abiSelfTest", "phase": "throw", "errorDomain": error.domain, "errorCode": error.code, "expected": caughtExpected])
    }
    probeMemory.storeBytes(of: UInt8(0), as: UInt8.self)
    var clear = false
    do { try nativeTile(probeMemory, probeMemory, probeFn); clear = true }
    catch { emit(["event": "abiSelfTest", "phase": "return", "unexpectedError": String(describing: error)]) }
    probeMemory.deallocate()
    emit(["event": "abiSelfTest", "phase": "return", "errorCleared": clear, "passed": caughtExpected && clear])
    exit(caughtExpected && clear ? 0 : 1)
}
let sharedFn = symbol("$s13WindowManagerAAC6sharedABvgZ")
let initFn = symbol("$s13WindowManager0aB21TilingPositionRequestV6target06tilingD0A2C6TargetO_AC0D0OtcfC")
let tileFn = symbol("$s13WindowManagerAAC017synchronouslyTileA0yyAA0aB21TilingPositionRequestVKF")
let releaseFn = symbol("swift_release")
_ = NSApplication.shared
NSApp.setActivationPolicy(.prohibited)
if args == ["--shared"] {
    let owner = nativeShared(sharedFn)
    emit(["mode": "shared", "sharedPointer": String(describing: owner), "mainThread": Thread.isMainThread])
    nativeRelease(owner, releaseFn)
    exit(0)
}
func value(_ flag: String) -> String? {
    guard let index = args.firstIndex(of: flag), index + 1 < args.count else { return nil }
    return args[index + 1]
}
guard args.contains("--execute"), let idString = value("--window"), let wid = UInt32(idString), wid != 0,
      let pidString = value("--pid"), let expectedPID = Int32(pidString),
      let name = value("--position"), let tag = tags[name], tag <= UInt8.max, windowTag <= UInt8.max else {
    fail("Usage: native-tiling --inspect | --shared | --execute --window ID --pid PID --position NAME")
}
guard let info = CGWindowListCopyWindowInfo([.optionIncludingWindow], CGWindowID(wid)) as? [[String: Any]],
      let window = info.first(where: { ($0[kCGWindowNumber as String] as? NSNumber)?.uint32Value == wid }),
      let actualPID = (window[kCGWindowOwnerPID as String] as? NSNumber)?.int32Value, actualPID == expectedPID else {
    fail("Requested window ID is absent or does not belong to expected PID")
}
if actualPID == getpid() { fail("This probe requires an explicitly identified foreign process") }
let target = UnsafeMutableRawPointer.allocate(byteCount: 8, alignment: 4)
let position = UnsafeMutableRawPointer.allocate(byteCount: 1, alignment: 1)
let request = UnsafeMutableRawPointer.allocate(byteCount: 8, alignment: 4)
target.initializeMemory(as: UInt8.self, repeating: 0, count: 8)
request.initializeMemory(as: UInt8.self, repeating: 0, count: 8)
let useFrontmost = args.contains("--frontmost")
if useFrontmost {
    guard NSWorkspace.shared.frontmostApplication?.processIdentifier == expectedPID else { fail("Frontmost application PID does not match expected target PID") }
}
target.storeBytes(of: useFrontmost ? UInt32(0) : wid, as: UInt32.self)
target.storeBytes(of: UInt8(useFrontmost ? frontmostTag : windowTag), toByteOffset: 4, as: UInt8.self)
position.storeBytes(of: UInt8(tag), as: UInt8.self)
nativeConstruct(initFn, target, position, request)
let owner = nativeShared(sharedFn)
let byteString = (0..<8).map { String(format: "%02x", request.load(fromByteOffset: $0, as: UInt8.self)) }.joined()
emit(["event": "before", "pid": actualPID, "windowID": wid, "position": name, "positionTag": tag, "target": useFrontmost ? "frontmostWindow" : "window", "requestHex": byteString, "windowInfo": window, "mainThread": Thread.isMainThread])
let start = DispatchTime.now().uptimeNanoseconds
var success = true
var result: [String: Any] = ["event": "returned", "pid": actualPID, "windowID": wid, "position": name]
do {
    try nativeTile(request, owner, tileFn)
    result["threw"] = false
} catch {
    success = false
    let error = error as NSError
    result["threw"] = true
    result["errorDomain"] = error.domain
    result["errorCode"] = error.code
    result["errorDescription"] = error.localizedDescription
    result["errorUserInfo"] = String(describing: error.userInfo)
}
result["callDurationNanoseconds"] = DispatchTime.now().uptimeNanoseconds - start
emit(result)
if args.contains("--hold") {
    final class InputState {
        var pending = ""
    }
    let state = InputState()
    let source = DispatchSource.makeReadSource(fileDescriptor: STDIN_FILENO, queue: .main)
    source.setEventHandler {
        var bytes = [UInt8](repeating: 0, count: 4096)
        let count = read(STDIN_FILENO, &bytes, bytes.count)
        if count <= 0 {
            emit(["event": "holdShutdown", "reason": count == 0 ? "stdinEOF" : "stdinError"])
            CFRunLoopStop(CFRunLoopGetMain())
            return
        }
        state.pending += String(decoding: bytes.prefix(count), as: UTF8.self)
        while let newline = state.pending.firstIndex(of: "\n") {
            let line = String(state.pending[..<newline]).trimmingCharacters(in: .whitespacesAndNewlines)
            state.pending.removeSubrange(...newline)
            if line == "quit" {
                emit(["event": "holdShutdown", "reason": "explicitQuit"])
                CFRunLoopStop(CFRunLoopGetMain())
                return
            }
            emit(["event": "holdInputIgnored", "line": line])
        }
    }
    source.resume()
    emit(["event": "holding", "pid": getpid(), "targetPID": actualPID, "windowID": wid, "mainThread": Thread.isMainThread])
    CFRunLoopRun()
    source.cancel()
}
nativeRelease(owner, releaseFn)
target.deallocate()
position.deallocate()
request.deallocate()
exit(success ? 0 : 1)
