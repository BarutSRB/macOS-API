import Foundation
final class ForeignWindowManager {
    @_silgen_name("$s13WindowManagerAAC6sharedABvgZ")
    static func shared() -> ForeignWindowManager
    @_silgen_name("$s13WindowManagerAAC017synchronouslyTileA0yyAA0aB21TilingPositionRequestVKF")
    func tile(_ request: UnsafeRawPointer) throws
}
@inline(never)
func test(_ r: UnsafeRawPointer) throws { try ForeignWindowManager.shared().tile(r) }
