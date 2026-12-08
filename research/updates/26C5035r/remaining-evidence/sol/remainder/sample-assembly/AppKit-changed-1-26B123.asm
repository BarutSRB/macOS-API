SOURCE snapshots/27.2-26B123-arm64e/Binaries/AppKit RANGE [0x18a3ccba8,0x18a3ccbc8)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/AppKit:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018a3ccba8 <_NSColorGetUserAccentColor>:
18a3ccba8:     	pacibsp
18a3ccbac:     	stp	x22, x21, [sp, #-0x30]!
18a3ccbb0:     	stp	x20, x19, [sp, #0x10]
18a3ccbb4:     	stp	x29, x30, [sp, #0x20]
18a3ccbb8:     	add	x29, sp, #0x20
18a3ccbbc:     	adrp	x0, 0x1ed8d1000 <__updateCanQuitQuietlyAndSafely.sLastStashedValue+0x528>
18a3ccbc0:     	add	x0, x0, #0xb98
18a3ccbc4:     	bl	0x19010d0b0 <_objc_msgSend$zoomWidgetInView:withButtonID:action:+0x4569db0>

SOURCE snapshots/27.2-26B123-arm64e/Binaries/AppKit RANGE [0x18a3ccbf8,0x18a3ccc0c)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/AppKit:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018a3ccba8 <_NSColorGetUserAccentColor>:
18a3ccbf8:     	mov	x19, x0
18a3ccbfc:     	adrp	x8, 0x1f48f5000 <__NSHitTestResultReportingScope+0x5d89268>
18a3ccc00:     	add	x1, x8, #0x2a0
18a3ccc04:     	bl	0x19010cea0 <_objc_msgSend$zoomWidgetInView:withButtonID:action:+0x4569ba0>
18a3ccc08:     	tbz	w0, #0x0, 0x18a3ccc50 <_NSColorGetUserAccentColor+0xa8>

SOURCE snapshots/27.2-26B123-arm64e/Binaries/AppKit RANGE [0x18a3ccc64,0x18a3ccc78)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/AppKit:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018a3ccba8 <_NSColorGetUserAccentColor>:
18a3ccc64:     	cbz	x0, 0x18a3ccc8c <_NSColorGetUserAccentColor+0xe4>
18a3ccc68:     	ldr	x0, [x21, #0xac0]
18a3ccc6c:     	bl	0x190085170 <_objc_msgSend$zoomWidgetInView:withButtonID:action:+0x44e1e70>
18a3ccc70:     	adrp	x2, 0x1e288d000 <_OBJC_METACLASS_$_NSTextEncapsulation+0x1ada7c251>
18a3ccc74:     	add	x2, x2, #0x60

SOURCE snapshots/27.2-26B123-arm64e/Binaries/AppKit RANGE [0x18a3cccd8,0x18a3cccec)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/AppKit:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018a3ccba8 <_NSColorGetUserAccentColor>:
18a3cccd8:     	cinc	x19, x8, eq
18a3cccdc:     	str	x19, [x20, #0x588]
18a3ccce0:     	adrp	x0, 0x1ed8d1000 <__updateCanQuitQuietlyAndSafely.sLastStashedValue+0x528>
18a3ccce4:     	add	x0, x0, #0xb98
18a3ccce8:     	bl	0x19010d0d0 <_objc_msgSend$zoomWidgetInView:withButtonID:action:+0x4569dd0>

SOURCE snapshots/27.2-26B123-arm64e/Binaries/AppKit RANGE [0x18a3ccd20,0x18a3ccd30)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/AppKit:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018a3ccba8 <_NSColorGetUserAccentColor>:
18a3ccd20:     	adrp	x1, 0x1e281e000 <___block_descriptor_56_ea8_32s40s48bs_e35_v28?0"NSDocument"8B16"NSError"20l+0x8>
18a3ccd24:     	add	x1, x1, #0x7c8
18a3ccd28:     	bl	0x19010c430 <_objc_msgSend$zoomWidgetInView:withButtonID:action:+0x4569130>
18a3ccd2c:     	b	0x18a3ccc3c <_NSColorGetUserAccentColor+0x94>
