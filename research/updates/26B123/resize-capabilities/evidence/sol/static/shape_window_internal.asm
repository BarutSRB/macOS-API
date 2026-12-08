
/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/SkyLight:	file format mach-o arm64

Disassembly of section __TEXT,__text:

00000001829ac464 <_shape_window_internal>:
1829ac464: d503237f    	pacibsp
1829ac468: d10303ff    	sub	sp, sp, #0xc0
1829ac46c: 6d0523e9    	stp	d9, d8, [sp, #0x50]
1829ac470: a9066ffc    	stp	x28, x27, [sp, #0x60]
1829ac474: a90767fa    	stp	x26, x25, [sp, #0x70]
1829ac478: a9085ff8    	stp	x24, x23, [sp, #0x80]
1829ac47c: a90957f6    	stp	x22, x21, [sp, #0x90]
1829ac480: a90a4ff4    	stp	x20, x19, [sp, #0xa0]
1829ac484: a90b7bfd    	stp	x29, x30, [sp, #0xb0]
1829ac488: 9102c3fd    	add	x29, sp, #0xb0
1829ac48c: aa0503f7    	mov	x23, x5
1829ac490: aa0403f6    	mov	x22, x4
1829ac494: aa0303f4    	mov	x20, x3
1829ac498: aa0203f9    	mov	x25, x2
1829ac49c: aa0103f8    	mov	x24, x1
1829ac4a0: 4ea11c28    	mov.16b	v8, v1
1829ac4a4: 4ea01c09    	mov.16b	v9, v0
1829ac4a8: aa0003f5    	mov	x21, x0
1829ac4ac: 902ec108    	adrp	x8, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
1829ac4b0: f943f908    	ldr	x8, [x8, #0x7f0]
1829ac4b4: f9400108    	ldr	x8, [x8]
1829ac4b8: f90027e8    	str	x8, [sp, #0x48]
1829ac4bc: 955b2a69    	bl	0x188076e60 <_objc_msgSend$zeroingContainer+0x53785c0>
1829ac4c0: aa0003f3    	mov	x19, x0
1829ac4c4: 94006f48    	bl	0x1829c81e4 <_SLSMainConnection>
1829ac4c8: aa1503e1    	mov	x1, x21
1829ac4cc: 52800022    	mov	w2, #0x1                ; =1
1829ac4d0: 97ffa95a    	bl	0x182996a38 <_CGSWindowGetMappedImpl>
1829ac4d4: b40004e0    	cbz	x0, 0x1829ac570 <_shape_window_internal+0x10c>
1829ac4d8: aa0003fb    	mov	x27, x0
1829ac4dc: 1e22c120    	fcvt	d0, s9
1829ac4e0: 1e22c101    	fcvt	d1, s8
1829ac4e4: aa1803e0    	mov	x0, x24
1829ac4e8: 955b4ac2    	bl	0x18807eff0 <_objc_msgSend$zeroingContainer+0x5380750>
1829ac4ec: aa0003fa    	mov	x26, x0
1829ac4f0: 910023e8    	add	x8, sp, #0x8
1829ac4f4: 902ec110    	adrp	x16, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
1829ac4f8: f943ea10    	ldr	x16, [x16, #0x7d0]
1829ac4fc: aa0803f1    	mov	x17, x8
1829ac500: f2ed5c31    	movk	x17, #0x6ae1, lsl #48
1829ac504: dac10a30    	pacda	x16, x17
1829ac508: f90007f0    	str	x16, [sp, #0x8]
1829ac50c: f00013e9    	adrp	x9, 0x182c2b000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO23CommitDragMovementStateV+0x10>
1829ac510: fd408520    	ldr	d0, [x9, #0x108]
1829ac514: fd000be0    	str	d0, [sp, #0x10]
1829ac518: 91004108    	add	x8, x8, #0x10
1829ac51c: f0ffff50    	adrp	x16, 0x182997000 <_window_update_rights_cache+0xc8>
1829ac520: 911b2210    	add	x16, x16, #0x6c8
1829ac524: dac10110    	pacia	x16, x8
1829ac528: 902ec488    	adrp	x8, 0x1e023c000 <___block_descriptor_32_e17_"CUICatalog"8?0l+0x18>
1829ac52c: 913d2108    	add	x8, x8, #0xf48
1829ac530: a901a3f0    	stp	x16, x8, [sp, #0x18]
1829ac534: a902eff9    	stp	x25, x27, [sp, #0x28]
1829ac538: 390113f7    	strb	w23, [sp, #0x44]
1829ac53c: f9001ff8    	str	x24, [sp, #0x38]
1829ac540: b90043f6    	str	w22, [sp, #0x40]
1829ac544: 910023e1    	add	x1, sp, #0x8
1829ac548: 9401ff6a    	bl	0x182a2c2f0 <_SLSRegionPerformWithSerializedBytes>
1829ac54c: b400007a    	cbz	x26, 0x1829ac558 <_shape_window_internal+0xf4>
1829ac550: aa1a03e0    	mov	x0, x26
1829ac554: 955b1c8b    	bl	0x188073780 <_objc_msgSend$zeroingContainer+0x5374ee0>
1829ac558: b40000f4    	cbz	x20, 0x1829ac574 <_shape_window_internal+0x110>
1829ac55c: aa1503e1    	mov	x1, x21
1829ac560: aa1403e2    	mov	x2, x20
1829ac564: 97ffe89c    	bl	0x1829a67d4 <_SLSSetWindowOpaqueShape>
1829ac568: 52800014    	mov	w20, #0x0               ; =0
1829ac56c: 14000002    	b	0x1829ac574 <_shape_window_internal+0x110>
1829ac570: 52807d14    	mov	w20, #0x3e8             ; =1000
1829ac574: aa1303e0    	mov	x0, x19
1829ac578: 955b2a36    	bl	0x188076e50 <_objc_msgSend$zeroingContainer+0x53785b0>
1829ac57c: f94027e8    	ldr	x8, [sp, #0x48]
1829ac580: 902ec109    	adrp	x9, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
1829ac584: f943f929    	ldr	x9, [x9, #0x7f0]
1829ac588: f9400129    	ldr	x9, [x9]
1829ac58c: eb08013f    	cmp	x9, x8
1829ac590: 54000161    	b.ne	0x1829ac5bc <_shape_window_internal+0x158>
1829ac594: aa1403e0    	mov	x0, x20
1829ac598: a94b7bfd    	ldp	x29, x30, [sp, #0xb0]
1829ac59c: a94a4ff4    	ldp	x20, x19, [sp, #0xa0]
1829ac5a0: a94957f6    	ldp	x22, x21, [sp, #0x90]
1829ac5a4: a9485ff8    	ldp	x24, x23, [sp, #0x80]
1829ac5a8: a94767fa    	ldp	x26, x25, [sp, #0x70]
1829ac5ac: a9466ffc    	ldp	x28, x27, [sp, #0x60]
1829ac5b0: 6d4523e9    	ldp	d9, d8, [sp, #0x50]
1829ac5b4: 910303ff    	add	sp, sp, #0xc0
1829ac5b8: d65f0fff    	retab
1829ac5bc: 955afee1    	bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x536d8a0>
