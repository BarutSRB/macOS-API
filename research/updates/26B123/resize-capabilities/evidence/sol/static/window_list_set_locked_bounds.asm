
/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/SkyLight:	file format mach-o arm64

Disassembly of section __TEXT,__text:

00000001827cc090 <_window_list_set_locked_bounds>:
1827cc090: d503237f    	pacibsp
1827cc094: d102c3ff    	sub	sp, sp, #0xb0
1827cc098: a90667fa    	stp	x26, x25, [sp, #0x60]
1827cc09c: a9075ff8    	stp	x24, x23, [sp, #0x70]
1827cc0a0: a90857f6    	stp	x22, x21, [sp, #0x80]
1827cc0a4: a9094ff4    	stp	x20, x19, [sp, #0x90]
1827cc0a8: a90a7bfd    	stp	x29, x30, [sp, #0xa0]
1827cc0ac: 910283fd    	add	x29, sp, #0xa0
1827cc0b0: 902ed008    	adrp	x8, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
1827cc0b4: f943f908    	ldr	x8, [x8, #0x7f0]
1827cc0b8: f9400108    	ldr	x8, [x8]
1827cc0bc: f81b83a8    	stur	x8, [x29, #-0x48]
1827cc0c0: 6b02009f    	cmp	w4, w2
1827cc0c4: 54000741    	b.ne	0x1827cc1ac <_window_list_set_locked_bounds+0x11c>
1827cc0c8: aa0303f5    	mov	x21, x3
1827cc0cc: b4000703    	cbz	x3, 0x1827cc1ac <_window_list_set_locked_bounds+0x11c>
1827cc0d0: aa0103f6    	mov	x22, x1
1827cc0d4: b40006c1    	cbz	x1, 0x1827cc1ac <_window_list_set_locked_bounds+0x11c>
1827cc0d8: 340006a2    	cbz	w2, 0x1827cc1ac <_window_list_set_locked_bounds+0x11c>
1827cc0dc: 34000684    	cbz	w4, 0x1827cc1ac <_window_list_set_locked_bounds+0x11c>
1827cc0e0: aa0503f4    	mov	x20, x5
1827cc0e4: aa0003f3    	mov	x19, x0
1827cc0e8: d2800017    	mov	x23, #0x0               ; =0
1827cc0ec: 2a0203f8    	mov	w24, w2
1827cc0f0: b201f3e8    	mov	x8, #-0x5555555555555556 ; =-6148914691236517206
1827cc0f4: a904a3ff    	stp	xzr, x8, [sp, #0x48]
1827cc0f8: 52900008    	mov	w8, #0x8000             ; =32768
1827cc0fc: f140231f    	cmp	x24, #0x8, lsl #12      ; =0x8000
1827cc100: 9a883308    	csel	x8, x24, x8, lo
1827cc104: f90023ff    	str	xzr, [sp, #0x40]
1827cc108: b90053e8    	str	w8, [sp, #0x50]
1827cc10c: f0344ac8    	adrp	x8, 0x1eb127000 <__ZZN12_GLOBAL__N_126WithBGSafeEventDataMappingEU13block_pointerFvPNS_22BGSafeEventDataMappingEEE7mapping+0x68>
1827cc110: f9422d08    	ldr	x8, [x8, #0x458]
1827cc114: f9401108    	ldr	x8, [x8, #0x20]
1827cc118: f9408108    	ldr	x8, [x8, #0x100]
1827cc11c: f9400119    	ldr	x25, [x8]
1827cc120: b8777ac0    	ldr	w0, [x22, x23, lsl #2]
1827cc124: 94088bf0    	bl	0x1829ef0e4 <__ZL12window_by_idj>
1827cc128: eb19001f    	cmp	x0, x25
1827cc12c: fa400a64    	ccmp	x19, #0x0, #0x4, eq
1827cc130: 9a8013e1    	csel	x1, xzr, x0, ne
1827cc134: 910103e0    	add	x0, sp, #0x40
1827cc138: 94068b04    	bl	0x18296ed48 <_CGXWindowArrayAppend>
1827cc13c: 910006f7    	add	x23, x23, #0x1
1827cc140: f1000718    	subs	x24, x24, #0x1
1827cc144: 54fffee1    	b.ne	0x1827cc120 <_window_list_set_locked_bounds+0x90>
1827cc148: 910023e8    	add	x8, sp, #0x8
1827cc14c: 902ed010    	adrp	x16, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
1827cc150: f943ea10    	ldr	x16, [x16, #0x7d0]
1827cc154: aa0803f1    	mov	x17, x8
1827cc158: f2ed5c31    	movk	x17, #0x6ae1, lsl #48
1827cc15c: dac10a30    	pacda	x16, x17
1827cc160: f90007f0    	str	x16, [sp, #0x8]
1827cc164: f00022e9    	adrp	x9, 0x182c2b000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO23CommitDragMovementStateV+0x10>
1827cc168: fd407d20    	ldr	d0, [x9, #0xf8]
1827cc16c: fd000be0    	str	d0, [sp, #0x10]
1827cc170: 91004108    	add	x8, x8, #0x10
1827cc174: b0000010    	adrp	x16, 0x1827cd000 <_concatenate_all_transforms+0x344>
1827cc178: 9113e210    	add	x16, x16, #0x4f8
1827cc17c: dac10110    	pacia	x16, x8
1827cc180: b02ed3a8    	adrp	x8, 0x1e0241000 <___block_descriptor_tmp.91+0x10>
1827cc184: 9124c108    	add	x8, x8, #0x930
1827cc188: a901a3f0    	stp	x16, x8, [sp, #0x18]
1827cc18c: a902cff5    	stp	x21, x19, [sp, #0x28]
1827cc190: b9003bf4    	str	w20, [sp, #0x38]
1827cc194: 910103e1    	add	x1, sp, #0x40
1827cc198: 910023e2    	add	x2, sp, #0x8
1827cc19c: aa1303e0    	mov	x0, x19
1827cc1a0: 97fffca5    	bl	0x1827cb434 <_accumulate_window_display_updates>
1827cc1a4: f94023e0    	ldr	x0, [sp, #0x40]
1827cc1a8: 9562808a    	bl	0x18806c3d0 <_objc_msgSend$zeroingContainer+0x536db30>
1827cc1ac: f85b83a8    	ldur	x8, [x29, #-0x48]
1827cc1b0: 902ed009    	adrp	x9, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
1827cc1b4: f943f929    	ldr	x9, [x9, #0x7f0]
1827cc1b8: f9400129    	ldr	x9, [x9]
1827cc1bc: eb08013f    	cmp	x9, x8
1827cc1c0: 54000101    	b.ne	0x1827cc1e0 <_window_list_set_locked_bounds+0x150>
1827cc1c4: a94a7bfd    	ldp	x29, x30, [sp, #0xa0]
1827cc1c8: a9494ff4    	ldp	x20, x19, [sp, #0x90]
1827cc1cc: a94857f6    	ldp	x22, x21, [sp, #0x80]
1827cc1d0: a9475ff8    	ldp	x24, x23, [sp, #0x70]
1827cc1d4: a94667fa    	ldp	x26, x25, [sp, #0x60]
1827cc1d8: 9102c3ff    	add	sp, sp, #0xb0
1827cc1dc: d65f0fff    	retab
1827cc1e0: 95627fd8    	bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x536d8a0>
