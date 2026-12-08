SOURCE snapshots/27.2-26B123-arm64e/Binaries/HIServices RANGE [0x192734420,0x192734430)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/HIServices:	file format mach-o arm64

Disassembly of section __TEXT,__text:

0000000192734420 <_CoreDragMessageHandler>:
192734420:     	pacibsp
192734424:     	stp	x28, x27, [sp, #-0x60]!
192734428:     	stp	x26, x25, [sp, #0x10]
19273442c:     	stp	x24, x23, [sp, #0x20]

SOURCE snapshots/27.2-26B123-arm64e/Binaries/HIServices RANGE [0x19273444c,0x192734460)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/HIServices:	file format mach-o arm64

Disassembly of section __TEXT,__text:

0000000192734420 <_CoreDragMessageHandler>:
19273444c:     	mov	x19, x1
192734450:     	mov	x23, x0
192734454:     	adrp	x24, 0x1ed9ec000 <_sArbitrationServerPid+0x2175de0>
192734458:     	ldr	w8, [x24, #0x750]
19273445c:     	add	w8, w8, #0x1

SOURCE snapshots/27.2-26B123-arm64e/Binaries/HIServices RANGE [0x192734694,0x1927346a8)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/HIServices:	file format mach-o arm64

Disassembly of section __TEXT,__text:

0000000192734420 <_CoreDragMessageHandler>:
192734694:     	bl	0x198106f80 <_objc_msgSend$wait:+0x5979820>
192734698:     	adrp	x21, 0x1ed9ec000 <_sArbitrationServerPid+0x2175de0>
19273469c:     	add	x21, x21, #0x740
1927346a0:     	ldr	x1, [x21]
1927346a4:     	bl	0x19273814c <_OUTLINED_FUNCTION_7>

SOURCE snapshots/27.2-26B123-arm64e/Binaries/HIServices RANGE [0x192734a5c,0x192734a70)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/HIServices:	file format mach-o arm64

Disassembly of section __TEXT,__text:

0000000192734420 <_CoreDragMessageHandler>:
192734a5c:     	bl	0x1927380f8 <_OUTLINED_FUNCTION_3>
192734a60:     	mov	w5, #0xc                ; =12
192734a64:     	bl	0x198106f80 <_objc_msgSend$wait:+0x5979820>
192734a68:     	ldr	x1, [x22, #0x740]
192734a6c:     	ldr	w21, [x1, #0x16c]

SOURCE snapshots/27.2-26B123-arm64e/Binaries/HIServices RANGE [0x192734d38,0x192734d4c)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/HIServices:	file format mach-o arm64

Disassembly of section __TEXT,__text:

0000000192734420 <_CoreDragMessageHandler>:
192734d38:     	tbz	w8, #0x0, 0x192734d84 <_CoreDragMessageHandler+0x964>
192734d3c:     	adrp	x8, 0x1ed9ec000 <_sArbitrationServerPid+0x2175de0>
192734d40:     	ldrb	w8, [x8, #0x754]
192734d44:     	cbz	w8, 0x192734d84 <_CoreDragMessageHandler+0x964>
192734d48:     	adrp	x21, 0x1ed9ec000 <_sArbitrationServerPid+0x2175de0>

SOURCE snapshots/27.2-26B123-arm64e/Binaries/HIServices RANGE [0x192735140,0x192735154)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/HIServices:	file format mach-o arm64

Disassembly of section __TEXT,__text:

0000000192734420 <_CoreDragMessageHandler>:
192735140:     	bl	0x1927380f8 <_OUTLINED_FUNCTION_3>
192735144:     	mov	w5, #0xc                ; =12
192735148:     	bl	0x198106f80 <_objc_msgSend$wait:+0x5979820>
19273514c:     	cbnz	x20, 0x1927349b4 <_CoreDragMessageHandler+0x594>
192735150:     	b	0x1927349bc <_CoreDragMessageHandler+0x59c>
