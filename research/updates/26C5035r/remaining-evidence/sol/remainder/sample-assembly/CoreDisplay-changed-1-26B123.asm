SOURCE snapshots/27.2-26B123-arm64e/Binaries/CoreDisplay RANGE [0x18454d910,0x18454d920)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/CoreDisplay:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018454d910 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions>:
18454d910:     	pacibsp
18454d914:     	stp	d9, d8, [sp, #-0x70]!
18454d918:     	stp	x28, x27, [sp, #0x10]
18454d91c:     	stp	x26, x25, [sp, #0x20]

SOURCE snapshots/27.2-26B123-arm64e/Binaries/CoreDisplay RANGE [0x18454d934,0x18454d948)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/CoreDisplay:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018454d910 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions>:
18454d934:     	sub	sp, sp, #0x4b0
18454d938:     	mov	x26, x0
18454d93c:     	adrp	x8, 0x1e01cc000 <_objc_msgSend$width+0x5bbbcf40>
18454d940:     	ldr	x8, [x8, #0x7f0]
18454d944:     	ldr	x8, [x8]

SOURCE snapshots/27.2-26B123-arm64e/Binaries/CoreDisplay RANGE [0x18454df64,0x18454df78)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/CoreDisplay:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018454d910 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions>:
18454df64:     	orr	w8, w8, #0x4
18454df68:     	str	w8, [x26, #0x120]
18454df6c:     	adrp	x8, 0x1eb148000 <__ZZZN11CoreDisplay13GPUControllerC1EvEUb_E3buf+0xcb8>
18454df70:     	ldr	x8, [x8, #0xc08]
18454df74:     	cmn	x8, #0x1

SOURCE snapshots/27.2-26B123-arm64e/Binaries/CoreDisplay RANGE [0x18454e95c,0x18454e970)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/CoreDisplay:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018454d910 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions>:
18454e95c:     	fmov	s8, w8
18454e960:     	mov.16b	v9, v8
18454e964:     	adrp	x8, 0x1eb149000 <__ZZL34getSLSDisplayFactoryResetSymbolLocvE3ptr.0.2114>
18454e968:     	ldr	x8, [x8, #0x260]
18454e96c:     	blraaz	x8

SOURCE snapshots/27.2-26B123-arm64e/Binaries/CoreDisplay RANGE [0x18454f11c,0x18454f130)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/CoreDisplay:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018454d910 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions>:
18454f11c:     	blraaz	x8
18454f120:     	ldr	w8, [x26]
18454f124:     	adrp	x9, 0x1eb143000 <_xpc_release+0x1eb143000>
18454f128:     	str	w8, [x9, #0xa5c]
18454f12c:     	cbz	w8, 0x18454f174 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions+0x1864>

SOURCE snapshots/27.2-26B123-arm64e/Binaries/CoreDisplay RANGE [0x18454f420,0x18454f430)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/CoreDisplay:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018454d910 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions>:
18454f420:     	add	x1, x1, #0xd58
18454f424:     	bl	0x188076550 <_objc_msgSend$width+0x3a67490>
18454f428:     	b	0x18454db80 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions+0x270>
18454f42c:     	bl	0x18806c140 <_objc_msgSend$width+0x3a5d080>
