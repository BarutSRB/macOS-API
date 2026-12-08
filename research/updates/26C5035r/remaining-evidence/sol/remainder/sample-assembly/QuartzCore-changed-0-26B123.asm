SOURCE snapshots/27.2-26B123-arm64e/Binaries/QuartzCore RANGE [0x18dcf0548,0x18dcf0558)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/QuartzCore:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018dcf0548 <__ZN2CA11Transaction6commitEv>:
18dcf0548:     	pacibsp
18dcf054c:     	sub	sp, sp, #0xf0
18dcf0550:     	stp	d11, d10, [sp, #0x70]
18dcf0554:     	stp	d9, d8, [sp, #0x80]

SOURCE snapshots/27.2-26B123-arm64e/Binaries/QuartzCore RANGE [0x18dcf056c,0x18dcf0580)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/QuartzCore:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018dcf0548 <__ZN2CA11Transaction6commitEv>:
18dcf056c:     	stp	x29, x30, [sp, #0xe0]
18dcf0570:     	add	x29, sp, #0xe0
18dcf0574:     	adrp	x8, 0x1e01cc000 <_objc_msgSend$zoom+0x52051820>
18dcf0578:     	ldr	x8, [x8, #0x7f0]
18dcf057c:     	ldr	x8, [x8]

SOURCE snapshots/27.2-26B123-arm64e/Binaries/QuartzCore RANGE [0x18dcf0940,0x18dcf0954)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/QuartzCore:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018dcf0548 <__ZN2CA11Transaction6commitEv>:
18dcf0940:     	b.ne	0x18dcf0958 <__ZN2CA11Transaction6commitEv+0x410>
18dcf0944:     	mov	w21, #0x4               ; =4
18dcf0948:     	ldr	x0, [x19, #0x6e0]
18dcf094c:     	mov	x1, x26
18dcf0950:     	bl	0x19010cad0 <_objc_msgSend$zoom+0x1f922f0>

SOURCE snapshots/27.2-26B123-arm64e/Binaries/QuartzCore RANGE [0x18dcf0d20,0x18dcf0d34)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/QuartzCore:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018dcf0548 <__ZN2CA11Transaction6commitEv>:
18dcf0d20:     	orr	w8, w9, w8
18dcf0d24:     	strb	w8, [x21, #0xcc]
18dcf0d28:     	adrp	x8, 0x1ed92b000 <__ZL1t+0x25f8>
18dcf0d2c:     	add	x8, x8, #0xfcc
18dcf0d30:     	mov	w9, #0x1                ; =1

SOURCE snapshots/27.2-26B123-arm64e/Binaries/QuartzCore RANGE [0x18dcf0ec8,0x18dcf0edc)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/QuartzCore:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018dcf0548 <__ZN2CA11Transaction6commitEv>:
18dcf0ec8:     	b.ne	0x18dcf0fd0 <__ZN2CA11Transaction6commitEv+0xa88>
18dcf0ecc:     	adrp	x8, 0x1ed92b000 <__ZL1t+0x25f8>
18dcf0ed0:     	ldr	x23, [x8, #0xdc8]
18dcf0ed4:     	mov	x0, x23
18dcf0ed8:     	bl	0x1900fa0f0 <_objc_msgSend$zoom+0x1f7f910>

SOURCE snapshots/27.2-26B123-arm64e/Binaries/QuartzCore RANGE [0x18dcf1048,0x18dcf1058)

/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/QuartzCore:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018dcf0548 <__ZN2CA11Transaction6commitEv>:
18dcf1048:     	ldp	x2, x4, [sp, #0x8]
18dcf104c:     	bl	0x1900f9eb0 <_objc_msgSend$zoom+0x1f7f6d0>
18dcf1050:     	mov	x0, x23
18dcf1054:     	bl	0x1900f84e0 <_objc_msgSend$zoom+0x1f7dd00>
