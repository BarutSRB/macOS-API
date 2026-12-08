SOURCE snapshots/27.3-26C5035r-arm64e/Binaries/CoreDisplay RANGE [0x18459a910,0x18459a920)

/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/CoreDisplay:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018459a910 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions>:
18459a910:     	pacibsp
18459a914:     	stp	d9, d8, [sp, #-0x70]!
18459a918:     	stp	x28, x27, [sp, #0x10]
18459a91c:     	stp	x26, x25, [sp, #0x20]

SOURCE snapshots/27.3-26C5035r-arm64e/Binaries/CoreDisplay RANGE [0x18459a934,0x18459a948)

/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/CoreDisplay:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018459a910 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions>:
18459a934:     	sub	sp, sp, #0x4b0
18459a938:     	mov	x26, x0
18459a93c:     	adrp	x8, 0x1e01cb000 <_objc_msgSend$width+0x5bb6ef40>
18459a940:     	ldr	x8, [x8, #0xd68]
18459a944:     	ldr	x8, [x8]

SOURCE snapshots/27.3-26C5035r-arm64e/Binaries/CoreDisplay RANGE [0x18459af64,0x18459af78)

/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/CoreDisplay:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018459a910 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions>:
18459af64:     	orr	w8, w8, #0x4
18459af68:     	str	w8, [x26, #0x120]
18459af6c:     	adrp	x8, 0x1eb1d9000 <__ZZL18GPUWranglerDevicesvE18gpuWranglerDevices+0x10>
18459af70:     	ldr	x8, [x8, #0x328]
18459af74:     	cmn	x8, #0x1

SOURCE snapshots/27.3-26C5035r-arm64e/Binaries/CoreDisplay RANGE [0x18459b95c,0x18459b970)

/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/CoreDisplay:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018459a910 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions>:
18459b95c:     	fmov	s8, w8
18459b960:     	mov.16b	v9, v8
18459b964:     	adrp	x8, 0x1eb1d9000 <__ZZL18GPUWranglerDevicesvE18gpuWranglerDevices+0x10>
18459b968:     	ldr	x8, [x8, #0x980]
18459b96c:     	blraaz	x8

SOURCE snapshots/27.3-26C5035r-arm64e/Binaries/CoreDisplay RANGE [0x18459c11c,0x18459c130)

/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/CoreDisplay:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018459a910 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions>:
18459c11c:     	blraaz	x8
18459c120:     	ldr	w8, [x26]
18459c124:     	adrp	x9, 0x1eb1d4000 <__ZN11CoreDisplay12dscTargetBPPE>
18459c128:     	str	w8, [x9, #0x17c]
18459c12c:     	cbz	w8, 0x18459c174 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions+0x1864>

SOURCE snapshots/27.3-26C5035r-arm64e/Binaries/CoreDisplay RANGE [0x18459c420,0x18459c430)

/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/CoreDisplay:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018459a910 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions>:
18459c420:     	add	x1, x1, #0x6b0
18459c424:     	bl	0x188076560 <_objc_msgSend$width+0x3a1a4a0>
18459c428:     	b	0x18459ab80 <__ZL19reconfigureDisplaysP25CGXReconfigurationOptions+0x270>
18459c42c:     	bl	0x18806c140 <_objc_msgSend$width+0x3a10080>
