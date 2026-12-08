
/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/SkyLight:	file format mach-o arm64

Disassembly of section __TEXT,__text:

000000018273ba78 <_SLSTransactionSetWindowShape>:
18273ba78: d503237f    	pacibsp
18273ba7c: d10243ff    	sub	sp, sp, #0x90
18273ba80: a9055ff8    	stp	x24, x23, [sp, #0x50]
18273ba84: a90657f6    	stp	x22, x21, [sp, #0x60]
18273ba88: a9074ff4    	stp	x20, x19, [sp, #0x70]
18273ba8c: a9087bfd    	stp	x29, x30, [sp, #0x80]
18273ba90: 910203fd    	add	x29, sp, #0x80
18273ba94: aa0203f4    	mov	x20, x2
18273ba98: aa0103f5    	mov	x21, x1
18273ba9c: aa0003f3    	mov	x19, x0
18273baa0: b02ed488    	adrp	x8, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
18273baa4: f943f908    	ldr	x8, [x8, #0x7f0]
18273baa8: f9400108    	ldr	x8, [x8]
18273baac: f81c83a8    	stur	x8, [x29, #-0x38]
18273bab0: a942a408    	ldp	x8, x9, [x0, #0x28]
18273bab4: 91000508    	add	x8, x8, #0x1
18273bab8: eb09011f    	cmp	x8, x9
18273babc: 54000089    	b.ls	0x18273bacc <_SLSTransactionSetWindowShape+0x54>
18273bac0: 91008260    	add	x0, x19, #0x20
18273bac4: 52800021    	mov	w1, #0x1                ; =1
18273bac8: 97fff97f    	bl	0x18273a0c4 <__SLSTransactionEncode_resize>
18273bacc: f8420268    	ldur	x8, [x19, #0x20]
18273bad0: b4000128    	cbz	x8, 0x18273baf4 <_SLSTransactionSetWindowShape+0x7c>
18273bad4: f9401669    	ldr	x9, [x19, #0x28]
18273bad8: 9100052a    	add	x10, x9, #0x1
18273badc: f900166a    	str	x10, [x19, #0x28]
18273bae0: ab080128    	adds	x8, x9, x8
18273bae4: 540000e0    	b.eq	0x18273bb00 <_SLSTransactionSetWindowShape+0x88>
18273bae8: 52800169    	mov	w9, #0xb                ; =11
18273baec: 39000109    	strb	w9, [x8]
18273baf0: 14000004    	b	0x18273bb00 <_SLSTransactionSetWindowShape+0x88>
18273baf4: f9401668    	ldr	x8, [x19, #0x28]
18273baf8: 91000508    	add	x8, x8, #0x1
18273bafc: f9001668    	str	x8, [x19, #0x28]
18273bb00: 2a1503e1    	mov	w1, w21
18273bb04: 91008260    	add	x0, x19, #0x20
18273bb08: 97fff9c7    	bl	0x18273a224 <__SLSTransactionEncode_packed64>
18273bb0c: f90023ff    	str	xzr, [sp, #0x40]
18273bb10: b9003fff    	str	wzr, [sp, #0x3c]
18273bb14: 910103e1    	add	x1, sp, #0x40
18273bb18: 9100f3e2    	add	x2, sp, #0x3c
18273bb1c: aa1403e0    	mov	x0, x20
18273bb20: 95650e04    	bl	0x18807f330 <_objc_msgSend$zeroingContainer+0x5380a90>
18273bb24: aa0003f6    	mov	x22, x0
18273bb28: b9403fe8    	ldr	w8, [sp, #0x3c]
18273bb2c: 7100001f    	cmp	w0, #0x0
18273bb30: 1a9f0101    	csel	w1, w8, wzr, eq
18273bb34: 91008260    	add	x0, x19, #0x20
18273bb38: 97fff9bb    	bl	0x18273a224 <__SLSTransactionEncode_packed64>
18273bb3c: 340004b6    	cbz	w22, 0x18273bbd0 <_SLSTransactionSetWindowShape+0x158>
18273bb40: aa1403e0    	mov	x0, x20
18273bb44: 9564df13    	bl	0x188073790 <_objc_msgSend$zeroingContainer+0x5374ef0>
18273bb48: 910023e8    	add	x8, sp, #0x8
18273bb4c: b02ed490    	adrp	x16, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
18273bb50: f943ea10    	ldr	x16, [x16, #0x7d0]
18273bb54: aa0803f1    	mov	x17, x8
18273bb58: f2ed5c31    	movk	x17, #0x6ae1, lsl #48
18273bb5c: dac10a30    	pacda	x16, x17
18273bb60: f90007f0    	str	x16, [sp, #0x8]
18273bb64: 90002789    	adrp	x9, 0x182c2b000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO23CommitDragMovementStateV+0x10>
18273bb68: fd408520    	ldr	d0, [x9, #0x108]
18273bb6c: fd000be0    	str	d0, [sp, #0x10]
18273bb70: 91004108    	add	x8, x8, #0x10
18273bb74: 90000010    	adrp	x16, 0x18273b000 <_SLSTransactionSetWindowBrightness+0x84>
18273bb78: 9130d210    	add	x16, x16, #0xc34
18273bb7c: dac10110    	pacia	x16, x8
18273bb80: f02ed7e8    	adrp	x8, 0x1e023a000 <_kSLContentStreamUseVideoToolboxKey>
18273bb84: 9131a108    	add	x8, x8, #0xc68
18273bb88: a901a3f0    	stp	x16, x8, [sp, #0x18]
18273bb8c: b9003bf5    	str	w21, [sp, #0x38]
18273bb90: a902cff4    	stp	x20, x19, [sp, #0x28]
18273bb94: 910023e1    	add	x1, sp, #0x8
18273bb98: aa1303e0    	mov	x0, x19
18273bb9c: 97fffb50    	bl	0x18273a8dc <__ZL27_SLSTransactionCommitActionP15_SLSTransactionU13block_pointerFvvE>
18273bba0: f85c83a8    	ldur	x8, [x29, #-0x38]
18273bba4: b02ed489    	adrp	x9, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
18273bba8: f943f929    	ldr	x9, [x9, #0x7f0]
18273bbac: f9400129    	ldr	x9, [x9]
18273bbb0: eb08013f    	cmp	x9, x8
18273bbb4: 540003e1    	b.ne	0x18273bc30 <_SLSTransactionSetWindowShape+0x1b8>
18273bbb8: a9487bfd    	ldp	x29, x30, [sp, #0x80]
18273bbbc: a9474ff4    	ldp	x20, x19, [sp, #0x70]
18273bbc0: a94657f6    	ldp	x22, x21, [sp, #0x60]
18273bbc4: a9455ff8    	ldp	x24, x23, [sp, #0x50]
18273bbc8: 910243ff    	add	sp, sp, #0x90
18273bbcc: d65f0fff    	retab
18273bbd0: f94023f7    	ldr	x23, [sp, #0x40]
18273bbd4: b9403ff6    	ldr	w22, [sp, #0x3c]
18273bbd8: a942a668    	ldp	x8, x9, [x19, #0x28]
18273bbdc: 8b160108    	add	x8, x8, x22
18273bbe0: eb09011f    	cmp	x8, x9
18273bbe4: 54000089    	b.ls	0x18273bbf4 <_SLSTransactionSetWindowShape+0x17c>
18273bbe8: 91008260    	add	x0, x19, #0x20
18273bbec: aa1603e1    	mov	x1, x22
18273bbf0: 97fff935    	bl	0x18273a0c4 <__SLSTransactionEncode_resize>
18273bbf4: f8420268    	ldur	x8, [x19, #0x20]
18273bbf8: b4000148    	cbz	x8, 0x18273bc20 <_SLSTransactionSetWindowShape+0x1a8>
18273bbfc: f9401669    	ldr	x9, [x19, #0x28]
18273bc00: 8b16012a    	add	x10, x9, x22
18273bc04: f900166a    	str	x10, [x19, #0x28]
18273bc08: ab080120    	adds	x0, x9, x8
18273bc0c: 54fff9a0    	b.eq	0x18273bb40 <_SLSTransactionSetWindowShape+0xc8>
18273bc10: aa1703e1    	mov	x1, x23
18273bc14: aa1603e2    	mov	x2, x22
18273bc18: 9564c24e    	bl	0x18806c550 <_objc_msgSend$zeroingContainer+0x536dcb0>
18273bc1c: 17ffffc9    	b	0x18273bb40 <_SLSTransactionSetWindowShape+0xc8>
18273bc20: f9401668    	ldr	x8, [x19, #0x28]
18273bc24: 8b160108    	add	x8, x8, x22
18273bc28: f9001668    	str	x8, [x19, #0x28]
18273bc2c: 17ffffc5    	b	0x18273bb40 <_SLSTransactionSetWindowShape+0xc8>
18273bc30: 9564c144    	bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x536d8a0>
