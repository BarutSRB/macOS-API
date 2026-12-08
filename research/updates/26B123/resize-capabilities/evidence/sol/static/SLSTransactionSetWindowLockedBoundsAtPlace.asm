
/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/SkyLight:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018273d800 <_SLSTransactionSetWindowLockedBoundsAtPlace>:
18273d800: d503237f    	pacibsp
18273d804: d10203ff    	sub	sp, sp, #0x80
18273d808: 6d032beb    	stp	d11, d10, [sp, #0x30]
18273d80c: 6d0423e9    	stp	d9, d8, [sp, #0x40]
18273d810: a90557f6    	stp	x22, x21, [sp, #0x50]
18273d814: a9064ff4    	stp	x20, x19, [sp, #0x60]
18273d818: a9077bfd    	stp	x29, x30, [sp, #0x70]
18273d81c: 9101c3fd    	add	x29, sp, #0x70
18273d820: aa0203f5    	mov	x21, x2
18273d824: 4ea31c68    	mov.16b	v8, v3
18273d828: 4ea21c49    	mov.16b	v9, v2
18273d82c: 4ea11c2a    	mov.16b	v10, v1
18273d830: 4ea01c0b    	mov.16b	v11, v0
18273d834: aa0103f4    	mov	x20, x1
18273d838: aa0003f3    	mov	x19, x0
18273d83c: f02ed468    	adrp	x8, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
18273d840: f943f908    	ldr	x8, [x8, #0x7f0]
18273d844: f9400108    	ldr	x8, [x8]
18273d848: f90017e8    	str	x8, [sp, #0x28]
18273d84c: a942a408    	ldp	x8, x9, [x0, #0x28]
18273d850: 91000508    	add	x8, x8, #0x1
18273d854: eb09011f    	cmp	x8, x9
18273d858: 54000089    	b.ls	0x18273d868 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x68>
18273d85c: 91008260    	add	x0, x19, #0x20
18273d860: 52800021    	mov	w1, #0x1                ; =1
18273d864: 97fff218    	bl	0x18273a0c4 <__SLSTransactionEncode_resize>
18273d868: f8420268    	ldur	x8, [x19, #0x20]
18273d86c: b4000128    	cbz	x8, 0x18273d890 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x90>
18273d870: f9401669    	ldr	x9, [x19, #0x28]
18273d874: 9100052a    	add	x10, x9, #0x1
18273d878: f900166a    	str	x10, [x19, #0x28]
18273d87c: ab080128    	adds	x8, x9, x8
18273d880: 540000e0    	b.eq	0x18273d89c <_SLSTransactionSetWindowLockedBoundsAtPlace+0x9c>
18273d884: 52800249    	mov	w9, #0x12               ; =18
18273d888: 39000109    	strb	w9, [x8]
18273d88c: 14000004    	b	0x18273d89c <_SLSTransactionSetWindowLockedBoundsAtPlace+0x9c>
18273d890: f9401668    	ldr	x8, [x19, #0x28]
18273d894: 91000508    	add	x8, x8, #0x1
18273d898: f9001668    	str	x8, [x19, #0x28]
18273d89c: 2a1403e1    	mov	w1, w20
18273d8a0: 91008260    	add	x0, x19, #0x20
18273d8a4: 97fff260    	bl	0x18273a224 <__SLSTransactionEncode_packed64>
18273d8a8: d2e87c08    	mov	x8, #0x43e0000000000000 ; =4890909195324358656
18273d8ac: 9e670100    	fmov	d0, x8
18273d8b0: 1e602160    	fcmp	d11, d0
18273d8b4: 54000205    	b.pl	0x18273d8f4 <_SLSTransactionSetWindowLockedBoundsAtPlace+0xf4>
18273d8b8: d2f87c08    	mov	x8, #-0x3c20000000000000 ; =-4332462841530417152
18273d8bc: 9e670100    	fmov	d0, x8
18273d8c0: 1e602160    	fcmp	d11, d0
18273d8c4: 5400018b    	b.lt	0x18273d8f4 <_SLSTransactionSetWindowLockedBoundsAtPlace+0xf4>
18273d8c8: 1e654160    	frintm	d0, d11
18273d8cc: 1e6b2000    	fcmp	d0, d11
18273d8d0: 54000121    	b.ne	0x18273d8f4 <_SLSTransactionSetWindowLockedBoundsAtPlace+0xf4>
18273d8d4: 5ee1b960    	fcvtzs	d0, d11
18273d8d8: 5e61d800    	scvtf	d0, d0
18273d8dc: 1e602160    	fcmp	d11, d0
18273d8e0: 540000a1    	b.ne	0x18273d8f4 <_SLSTransactionSetWindowLockedBoundsAtPlace+0xf4>
18273d8e4: 9e780161    	fcvtzs	x1, d11
18273d8e8: 91008260    	add	x0, x19, #0x20
18273d8ec: 97fff24e    	bl	0x18273a224 <__SLSTransactionEncode_packed64>
18273d8f0: 14000016    	b	0x18273d948 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x148>
18273d8f4: a942a668    	ldp	x8, x9, [x19, #0x28]
18273d8f8: 91002508    	add	x8, x8, #0x9
18273d8fc: eb09011f    	cmp	x8, x9
18273d900: 54000089    	b.ls	0x18273d910 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x110>
18273d904: 91008260    	add	x0, x19, #0x20
18273d908: 52800121    	mov	w1, #0x9                ; =9
18273d90c: 97fff1ee    	bl	0x18273a0c4 <__SLSTransactionEncode_resize>
18273d910: f8420268    	ldur	x8, [x19, #0x20]
18273d914: b4000148    	cbz	x8, 0x18273d93c <_SLSTransactionSetWindowLockedBoundsAtPlace+0x13c>
18273d918: f9401669    	ldr	x9, [x19, #0x28]
18273d91c: 9100252a    	add	x10, x9, #0x9
18273d920: f900166a    	str	x10, [x19, #0x28]
18273d924: ab080128    	adds	x8, x9, x8
18273d928: 54000100    	b.eq	0x18273d948 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x148>
18273d92c: 52801109    	mov	w9, #0x88               ; =136
18273d930: 39000109    	strb	w9, [x8]
18273d934: fc00110b    	stur	d11, [x8, #0x1]
18273d938: 14000004    	b	0x18273d948 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x148>
18273d93c: f9401668    	ldr	x8, [x19, #0x28]
18273d940: 91002508    	add	x8, x8, #0x9
18273d944: f9001668    	str	x8, [x19, #0x28]
18273d948: d2e87c08    	mov	x8, #0x43e0000000000000 ; =4890909195324358656
18273d94c: 9e670100    	fmov	d0, x8
18273d950: 1e602140    	fcmp	d10, d0
18273d954: 54000205    	b.pl	0x18273d994 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x194>
18273d958: d2f87c08    	mov	x8, #-0x3c20000000000000 ; =-4332462841530417152
18273d95c: 9e670100    	fmov	d0, x8
18273d960: 1e602140    	fcmp	d10, d0
18273d964: 5400018b    	b.lt	0x18273d994 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x194>
18273d968: 1e654140    	frintm	d0, d10
18273d96c: 1e6a2000    	fcmp	d0, d10
18273d970: 54000121    	b.ne	0x18273d994 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x194>
18273d974: 5ee1b940    	fcvtzs	d0, d10
18273d978: 5e61d800    	scvtf	d0, d0
18273d97c: 1e602140    	fcmp	d10, d0
18273d980: 540000a1    	b.ne	0x18273d994 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x194>
18273d984: 9e780141    	fcvtzs	x1, d10
18273d988: 91008260    	add	x0, x19, #0x20
18273d98c: 97fff226    	bl	0x18273a224 <__SLSTransactionEncode_packed64>
18273d990: 14000016    	b	0x18273d9e8 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x1e8>
18273d994: a942a668    	ldp	x8, x9, [x19, #0x28]
18273d998: 91002508    	add	x8, x8, #0x9
18273d99c: eb09011f    	cmp	x8, x9
18273d9a0: 54000089    	b.ls	0x18273d9b0 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x1b0>
18273d9a4: 91008260    	add	x0, x19, #0x20
18273d9a8: 52800121    	mov	w1, #0x9                ; =9
18273d9ac: 97fff1c6    	bl	0x18273a0c4 <__SLSTransactionEncode_resize>
18273d9b0: f8420268    	ldur	x8, [x19, #0x20]
18273d9b4: b4000148    	cbz	x8, 0x18273d9dc <_SLSTransactionSetWindowLockedBoundsAtPlace+0x1dc>
18273d9b8: f9401669    	ldr	x9, [x19, #0x28]
18273d9bc: 9100252a    	add	x10, x9, #0x9
18273d9c0: f900166a    	str	x10, [x19, #0x28]
18273d9c4: ab080128    	adds	x8, x9, x8
18273d9c8: 54000100    	b.eq	0x18273d9e8 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x1e8>
18273d9cc: 52801109    	mov	w9, #0x88               ; =136
18273d9d0: 39000109    	strb	w9, [x8]
18273d9d4: fc00110a    	stur	d10, [x8, #0x1]
18273d9d8: 14000004    	b	0x18273d9e8 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x1e8>
18273d9dc: f9401668    	ldr	x8, [x19, #0x28]
18273d9e0: 91002508    	add	x8, x8, #0x9
18273d9e4: f9001668    	str	x8, [x19, #0x28]
18273d9e8: d2e87c08    	mov	x8, #0x43e0000000000000 ; =4890909195324358656
18273d9ec: 9e670100    	fmov	d0, x8
18273d9f0: 1e602120    	fcmp	d9, d0
18273d9f4: 54000205    	b.pl	0x18273da34 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x234>
18273d9f8: d2f87c08    	mov	x8, #-0x3c20000000000000 ; =-4332462841530417152
18273d9fc: 9e670100    	fmov	d0, x8
18273da00: 1e602120    	fcmp	d9, d0
18273da04: 5400018b    	b.lt	0x18273da34 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x234>
18273da08: 1e654120    	frintm	d0, d9
18273da0c: 1e692000    	fcmp	d0, d9
18273da10: 54000121    	b.ne	0x18273da34 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x234>
18273da14: 5ee1b920    	fcvtzs	d0, d9
18273da18: 5e61d800    	scvtf	d0, d0
18273da1c: 1e602120    	fcmp	d9, d0
18273da20: 540000a1    	b.ne	0x18273da34 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x234>
18273da24: 9e780121    	fcvtzs	x1, d9
18273da28: 91008260    	add	x0, x19, #0x20
18273da2c: 97fff1fe    	bl	0x18273a224 <__SLSTransactionEncode_packed64>
18273da30: 14000016    	b	0x18273da88 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x288>
18273da34: a942a668    	ldp	x8, x9, [x19, #0x28]
18273da38: 91002508    	add	x8, x8, #0x9
18273da3c: eb09011f    	cmp	x8, x9
18273da40: 54000089    	b.ls	0x18273da50 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x250>
18273da44: 91008260    	add	x0, x19, #0x20
18273da48: 52800121    	mov	w1, #0x9                ; =9
18273da4c: 97fff19e    	bl	0x18273a0c4 <__SLSTransactionEncode_resize>
18273da50: f8420268    	ldur	x8, [x19, #0x20]
18273da54: b4000148    	cbz	x8, 0x18273da7c <_SLSTransactionSetWindowLockedBoundsAtPlace+0x27c>
18273da58: f9401669    	ldr	x9, [x19, #0x28]
18273da5c: 9100252a    	add	x10, x9, #0x9
18273da60: f900166a    	str	x10, [x19, #0x28]
18273da64: ab080128    	adds	x8, x9, x8
18273da68: 54000100    	b.eq	0x18273da88 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x288>
18273da6c: 52801109    	mov	w9, #0x88               ; =136
18273da70: 39000109    	strb	w9, [x8]
18273da74: fc001109    	stur	d9, [x8, #0x1]
18273da78: 14000004    	b	0x18273da88 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x288>
18273da7c: f9401668    	ldr	x8, [x19, #0x28]
18273da80: 91002508    	add	x8, x8, #0x9
18273da84: f9001668    	str	x8, [x19, #0x28]
18273da88: d2e87c08    	mov	x8, #0x43e0000000000000 ; =4890909195324358656
18273da8c: 9e670100    	fmov	d0, x8
18273da90: 1e602100    	fcmp	d8, d0
18273da94: 54000205    	b.pl	0x18273dad4 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x2d4>
18273da98: d2f87c08    	mov	x8, #-0x3c20000000000000 ; =-4332462841530417152
18273da9c: 9e670100    	fmov	d0, x8
18273daa0: 1e602100    	fcmp	d8, d0
18273daa4: 5400018b    	b.lt	0x18273dad4 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x2d4>
18273daa8: 1e654100    	frintm	d0, d8
18273daac: 1e682000    	fcmp	d0, d8
18273dab0: 54000121    	b.ne	0x18273dad4 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x2d4>
18273dab4: 5ee1b900    	fcvtzs	d0, d8
18273dab8: 5e61d800    	scvtf	d0, d0
18273dabc: 1e602100    	fcmp	d8, d0
18273dac0: 540000a1    	b.ne	0x18273dad4 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x2d4>
18273dac4: 9e780101    	fcvtzs	x1, d8
18273dac8: 91008260    	add	x0, x19, #0x20
18273dacc: 97fff1d6    	bl	0x18273a224 <__SLSTransactionEncode_packed64>
18273dad0: 14000016    	b	0x18273db28 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x328>
18273dad4: a942a668    	ldp	x8, x9, [x19, #0x28]
18273dad8: 91002508    	add	x8, x8, #0x9
18273dadc: eb09011f    	cmp	x8, x9
18273dae0: 54000089    	b.ls	0x18273daf0 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x2f0>
18273dae4: 91008260    	add	x0, x19, #0x20
18273dae8: 52800121    	mov	w1, #0x9                ; =9
18273daec: 97fff176    	bl	0x18273a0c4 <__SLSTransactionEncode_resize>
18273daf0: f8420268    	ldur	x8, [x19, #0x20]
18273daf4: b4000148    	cbz	x8, 0x18273db1c <_SLSTransactionSetWindowLockedBoundsAtPlace+0x31c>
18273daf8: f9401669    	ldr	x9, [x19, #0x28]
18273dafc: 9100252a    	add	x10, x9, #0x9
18273db00: f900166a    	str	x10, [x19, #0x28]
18273db04: ab080128    	adds	x8, x9, x8
18273db08: 54000100    	b.eq	0x18273db28 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x328>
18273db0c: 52801109    	mov	w9, #0x88               ; =136
18273db10: 39000109    	strb	w9, [x8]
18273db14: fc001108    	stur	d8, [x8, #0x1]
18273db18: 14000004    	b	0x18273db28 <_SLSTransactionSetWindowLockedBoundsAtPlace+0x328>
18273db1c: f9401668    	ldr	x8, [x19, #0x28]
18273db20: 91002508    	add	x8, x8, #0x9
18273db24: f9001668    	str	x8, [x19, #0x28]
18273db28: 93407ea1    	sxtw	x1, w21
18273db2c: 91008260    	add	x0, x19, #0x20
18273db30: 97fff1bd    	bl	0x18273a224 <__SLSTransactionEncode_packed64>
18273db34: 910003e8    	mov	x8, sp
18273db38: f02ed470    	adrp	x16, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
18273db3c: f943ea10    	ldr	x16, [x16, #0x7d0]
18273db40: aa0803f1    	mov	x17, x8
18273db44: f2ed5c31    	movk	x17, #0x6ae1, lsl #48
18273db48: dac10a30    	pacda	x16, x17
18273db4c: f90003f0    	str	x16, [sp]
18273db50: d0002769    	adrp	x9, 0x182c2b000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO23CommitDragMovementStateV+0x10>
18273db54: fd408520    	ldr	d0, [x9, #0x108]
18273db58: fd0007e0    	str	d0, [sp, #0x8]
18273db5c: 91004108    	add	x8, x8, #0x10
18273db60: 90000010    	adrp	x16, 0x18273d000 <_SLSTransactionSetWindowTransform3D+0x7b4>
18273db64: 912f0210    	add	x16, x16, #0xbc0
18273db68: dac10110    	pacia	x16, x8
18273db6c: b02ed7e8    	adrp	x8, 0x1e023a000 <_kSLContentStreamUseVideoToolboxKey>
18273db70: 91038108    	add	x8, x8, #0xe0
18273db74: a90123f0    	stp	x16, x8, [sp, #0x10]
18273db78: b90023f4    	str	w20, [sp, #0x20]
18273db7c: 910003e1    	mov	x1, sp
18273db80: aa1303e0    	mov	x0, x19
18273db84: 97fff356    	bl	0x18273a8dc <__ZL27_SLSTransactionCommitActionP15_SLSTransactionU13block_pointerFvvE>
18273db88: f94017e8    	ldr	x8, [sp, #0x28]
18273db8c: f02ed469    	adrp	x9, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
18273db90: f943f929    	ldr	x9, [x9, #0x7f0]
18273db94: f9400129    	ldr	x9, [x9]
18273db98: eb08013f    	cmp	x9, x8
18273db9c: 54000101    	b.ne	0x18273dbbc <_SLSTransactionSetWindowLockedBoundsAtPlace+0x3bc>
18273dba0: a9477bfd    	ldp	x29, x30, [sp, #0x70]
18273dba4: a9464ff4    	ldp	x20, x19, [sp, #0x60]
18273dba8: a94557f6    	ldp	x22, x21, [sp, #0x50]
18273dbac: 6d4423e9    	ldp	d9, d8, [sp, #0x40]
18273dbb0: 6d432beb    	ldp	d11, d10, [sp, #0x30]
18273dbb4: 910203ff    	add	sp, sp, #0x80
18273dbb8: d65f0fff    	retab
18273dbbc: 9564b961    	bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x536d8a0>
