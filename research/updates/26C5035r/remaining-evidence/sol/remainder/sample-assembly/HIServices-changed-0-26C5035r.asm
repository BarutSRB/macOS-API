SOURCE snapshots/27.3-26C5035r-arm64e/Binaries/HIServices RANGE [0x1928bc420,0x1928bc430)

/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/HIServices:	file format mach-o arm64

Disassembly of section __TEXT,__text:

00000001928bc420 <_CoreDragMessageHandler>:
1928bc420:     	pacibsp
1928bc424:     	stp	x28, x27, [sp, #-0x60]!
1928bc428:     	stp	x26, x25, [sp, #0x10]
1928bc42c:     	stp	x24, x23, [sp, #0x20]

SOURCE snapshots/27.3-26C5035r-arm64e/Binaries/HIServices RANGE [0x1928bc44c,0x1928bc460)

/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/HIServices:	file format mach-o arm64

Disassembly of section __TEXT,__text:

00000001928bc420 <_CoreDragMessageHandler>:
1928bc44c:     	mov	x19, x1
1928bc450:     	mov	x23, x0
1928bc454:     	adrp	x24, 0x1edab7000 <_sArbitrationServerPid+0x21a07d0>
1928bc458:     	ldr	w8, [x24, #0xec0]
1928bc45c:     	add	w8, w8, #0x1

SOURCE snapshots/27.3-26C5035r-arm64e/Binaries/HIServices RANGE [0x1928bc694,0x1928bc6a8)

/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/HIServices:	file format mach-o arm64

Disassembly of section __TEXT,__text:

00000001928bc420 <_CoreDragMessageHandler>:
1928bc694:     	bl	0x1981063a0 <_objc_msgSend$wait:+0x57f0c40>
1928bc698:     	adrp	x21, 0x1edab7000 <_sArbitrationServerPid+0x21a07d0>
1928bc69c:     	add	x21, x21, #0xeb0
1928bc6a0:     	ldr	x1, [x21]
1928bc6a4:     	bl	0x1928c014c <_OUTLINED_FUNCTION_7>

SOURCE snapshots/27.3-26C5035r-arm64e/Binaries/HIServices RANGE [0x1928bca5c,0x1928bca70)

/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/HIServices:	file format mach-o arm64

Disassembly of section __TEXT,__text:

00000001928bc420 <_CoreDragMessageHandler>:
1928bca5c:     	bl	0x1928c00f8 <_OUTLINED_FUNCTION_3>
1928bca60:     	mov	w5, #0xc                ; =12
1928bca64:     	bl	0x1981063a0 <_objc_msgSend$wait:+0x57f0c40>
1928bca68:     	ldr	x1, [x22, #0xeb0]
1928bca6c:     	ldr	w21, [x1, #0x16c]

SOURCE snapshots/27.3-26C5035r-arm64e/Binaries/HIServices RANGE [0x1928bcd38,0x1928bcd4c)

/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/HIServices:	file format mach-o arm64

Disassembly of section __TEXT,__text:

00000001928bc420 <_CoreDragMessageHandler>:
1928bcd38:     	tbz	w8, #0x0, 0x1928bcd84 <_CoreDragMessageHandler+0x964>
1928bcd3c:     	adrp	x8, 0x1edab7000 <_sArbitrationServerPid+0x21a07d0>
1928bcd40:     	ldrb	w8, [x8, #0xec4]
1928bcd44:     	cbz	w8, 0x1928bcd84 <_CoreDragMessageHandler+0x964>
1928bcd48:     	adrp	x21, 0x1edab7000 <_sArbitrationServerPid+0x21a07d0>

SOURCE snapshots/27.3-26C5035r-arm64e/Binaries/HIServices RANGE [0x1928bd140,0x1928bd154)

/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/HIServices:	file format mach-o arm64

Disassembly of section __TEXT,__text:

00000001928bc420 <_CoreDragMessageHandler>:
1928bd140:     	bl	0x1928c00f8 <_OUTLINED_FUNCTION_3>
1928bd144:     	mov	w5, #0xc                ; =12
1928bd148:     	bl	0x1981063a0 <_objc_msgSend$wait:+0x57f0c40>
1928bd14c:     	cbnz	x20, 0x1928bc9b4 <_CoreDragMessageHandler+0x594>
1928bd150:     	b	0x1928bc9bc <_CoreDragMessageHandler+0x59c>
