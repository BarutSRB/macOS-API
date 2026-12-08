
/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/SkyLight:	file format mach-o arm64

Disassembly of section __TEXT,__text:

0000000182a1cd64 <__CGXWindowListSetLockedBounds>:
182a1cd64: d503237f    	pacibsp
182a1cd68: a9bb67fa    	stp	x26, x25, [sp, #-0x50]!
182a1cd6c: a9015ff8    	stp	x24, x23, [sp, #0x10]
182a1cd70: a90257f6    	stp	x22, x21, [sp, #0x20]
182a1cd74: a9034ff4    	stp	x20, x19, [sp, #0x30]
182a1cd78: a9047bfd    	stp	x29, x30, [sp, #0x40]
182a1cd7c: 910103fd    	add	x29, sp, #0x40
182a1cd80: aa0403f7    	mov	x23, x4
182a1cd84: aa0303f3    	mov	x19, x3
182a1cd88: aa0203f5    	mov	x21, x2
182a1cd8c: aa0103f4    	mov	x20, x1
182a1cd90: 97facf11    	bl	0x1828d09d4 <_CGXConnectionForPort>
182a1cd94: b4000c00    	cbz	x0, 0x182a1cf14 <__CGXWindowListSetLockedBounds+0x1b0>
182a1cd98: aa0003f8    	mov	x24, x0
182a1cd9c: 39422c08    	ldrb	w8, [x0, #0x8b]
182a1cda0: 37080088    	tbnz	w8, #0x1, 0x182a1cdb0 <__CGXWindowListSetLockedBounds+0x4c>
182a1cda4: 7945c308    	ldrh	w8, [x24, #0x2e0]
182a1cda8: 721d051f    	tst	w8, #0x18
182a1cdac: 54000b40    	b.eq	0x182a1cf14 <__CGXWindowListSetLockedBounds+0x1b0>
182a1cdb0: 531a7ee8    	lsr	w8, w23, #26
182a1cdb4: 35000b48    	cbnz	w8, 0x182a1cf1c <__CGXWindowListSetLockedBounds+0x1b8>
182a1cdb8: 531b6af6    	lsl	w22, w23, #5
182a1cdbc: d2962a01    	mov	x1, #0xb150             ; =45392
182a1cdc0: f2bc1d41    	movk	x1, #0xe0ea, lsl #16
182a1cdc4: f2c00801    	movk	x1, #0x40, lsl #32
182a1cdc8: f2e02001    	movk	x1, #0x100, lsl #48
182a1cdcc: aa1603e0    	mov	x0, x22
182a1cdd0: 95593dc8    	bl	0x18806c4f0 <_objc_msgSend$zeroingContainer+0x536dc50>
182a1cdd4: b4000a40    	cbz	x0, 0x182a1cf1c <__CGXWindowListSetLockedBounds+0x1b8>
182a1cdd8: aa0003f9    	mov	x25, x0
182a1cddc: 34000817    	cbz	w23, 0x182a1cedc <__CGXWindowListSetLockedBounds+0x178>
182a1cde0: d2800008    	mov	x8, #0x0                ; =0
182a1cde4: 2a1703e9    	mov	w9, w23
182a1cde8: 902eba4a    	adrp	x10, 0x1e0164000 <_objc_msgSend$zeroingContainer+0x5d465760>
182a1cdec: f947054a    	ldr	x10, [x10, #0xe08]
182a1cdf0: 902eba4b    	adrp	x11, 0x1e0164000 <_objc_msgSend$zeroingContainer+0x5d465760>
182a1cdf4: f946fd6b    	ldr	x11, [x11, #0xdf8]
182a1cdf8: ad400540    	ldp	q0, q1, [x10]
182a1cdfc: ad400d62    	ldp	q2, q3, [x11]
182a1ce00: d2effe0a    	mov	x10, #0x7ff0000000000000 ; =9218868437227405312
182a1ce04: 8b08172b    	add	x11, x25, x8, lsl #5
182a1ce08: 8b08166c    	add	x12, x19, x8, lsl #5
182a1ce0c: ad401185    	ldp	q5, q4, [x12]
182a1ce10: 9e6600ac    	fmov	x12, d5
182a1ce14: 9240f98c    	and	x12, x12, #0x7fffffffffffffff
182a1ce18: eb0a019f    	cmp	x12, x10
182a1ce1c: 54000100    	b.eq	0x182a1ce3c <__CGXWindowListSetLockedBounds+0xd8>
182a1ce20: 9e66008c    	fmov	x12, d4
182a1ce24: 9240f98c    	and	x12, x12, #0x7fffffffffffffff
182a1ce28: eb0a019f    	cmp	x12, x10
182a1ce2c: 54000220    	b.eq	0x182a1ce70 <__CGXWindowListSetLockedBounds+0x10c>
182a1ce30: 4ea51ca6    	mov.16b	v6, v5
182a1ce34: 4ea41c87    	mov.16b	v7, v4
182a1ce38: 1400001d    	b	0x182a1ceac <__CGXWindowListSetLockedBounds+0x148>
182a1ce3c: 5e1804a6    	mov	d6, v5[1]
182a1ce40: 9e6600cc    	fmov	x12, d6
182a1ce44: 9240f98c    	and	x12, x12, #0x7fffffffffffffff
182a1ce48: eb0a019f    	cmp	x12, x10
182a1ce4c: 54fffea1    	b.ne	0x182a1ce20 <__CGXWindowListSetLockedBounds+0xbc>
182a1ce50: 1e602088    	fcmp	d4, #0.0
182a1ce54: 54fffe61    	b.ne	0x182a1ce20 <__CGXWindowListSetLockedBounds+0xbc>
182a1ce58: 5e180486    	mov	d6, v4[1]
182a1ce5c: 1e6020c8    	fcmp	d6, #0.0
182a1ce60: 4ea01c06    	mov.16b	v6, v0
182a1ce64: 4ea11c27    	mov.16b	v7, v1
182a1ce68: 54fffdc1    	b.ne	0x182a1ce20 <__CGXWindowListSetLockedBounds+0xbc>
182a1ce6c: 14000010    	b	0x182a1ceac <__CGXWindowListSetLockedBounds+0x148>
182a1ce70: 5e180486    	mov	d6, v4[1]
182a1ce74: 9e6600cc    	fmov	x12, d6
182a1ce78: 9240f98c    	and	x12, x12, #0x7fffffffffffffff
182a1ce7c: eb0a019f    	cmp	x12, x10
182a1ce80: 1a9f17ec    	cset	w12, eq
182a1ce84: 1e6020a8    	fcmp	d5, #0.0
182a1ce88: 7a400984    	ccmp	w12, #0x0, #0x4, eq
182a1ce8c: 54fffd20    	b.eq	0x182a1ce30 <__CGXWindowListSetLockedBounds+0xcc>
182a1ce90: 5e1804a6    	mov	d6, v5[1]
182a1ce94: 1e6020c8    	fcmp	d6, #0.0
182a1ce98: 4ea51ca6    	mov.16b	v6, v5
182a1ce9c: 4ea41c87    	mov.16b	v7, v4
182a1cea0: 54000061    	b.ne	0x182a1ceac <__CGXWindowListSetLockedBounds+0x148>
182a1cea4: 4ea21c46    	mov.16b	v6, v2
182a1cea8: 4ea31c67    	mov.16b	v7, v3
182a1ceac: ad001d66    	stp	q6, q7, [x11]
182a1ceb0: 91000508    	add	x8, x8, #0x1
182a1ceb4: f1000529    	subs	x9, x9, #0x1
182a1ceb8: 54fffa61    	b.ne	0x182a1ce04 <__CGXWindowListSetLockedBounds+0xa0>
182a1cebc: aa1803e0    	mov	x0, x24
182a1cec0: aa1403e1    	mov	x1, x20
182a1cec4: aa1503e2    	mov	x2, x21
182a1cec8: aa1903e3    	mov	x3, x25
182a1cecc: aa1703e4    	mov	x4, x23
182a1ced0: 529fdfe5    	mov	w5, #0xfeff             ; =65279
182a1ced4: 72afffe5    	movk	w5, #0x7fff, lsl #16
182a1ced8: 97f6bc6e    	bl	0x1827cc090 <_window_list_set_locked_bounds>
182a1cedc: aa1903e0    	mov	x0, x25
182a1cee0: 95593d3c    	bl	0x18806c3d0 <_objc_msgSend$zeroingContainer+0x536db30>
182a1cee4: 902ebd97    	adrp	x23, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
182a1cee8: f9453ef7    	ldr	x23, [x23, #0xa78]
182a1ceec: b94002e0    	ldr	w0, [x23]
182a1cef0: 531e76a2    	lsl	w2, w21, #2
182a1cef4: aa1403e1    	mov	x1, x20
182a1cef8: 95593e72    	bl	0x18806c8c0 <_objc_msgSend$zeroingContainer+0x536e020>
182a1cefc: b94002e0    	ldr	w0, [x23]
182a1cf00: aa1303e1    	mov	x1, x19
182a1cf04: aa1603e2    	mov	x2, x22
182a1cf08: 95593e6e    	bl	0x18806c8c0 <_objc_msgSend$zeroingContainer+0x536e020>
182a1cf0c: 52800000    	mov	w0, #0x0                ; =0
182a1cf10: 14000004    	b	0x182a1cf20 <__CGXWindowListSetLockedBounds+0x1bc>
182a1cf14: 52807d40    	mov	w0, #0x3ea              ; =1002
182a1cf18: 14000002    	b	0x182a1cf20 <__CGXWindowListSetLockedBounds+0x1bc>
182a1cf1c: 52807d00    	mov	w0, #0x3e8              ; =1000
182a1cf20: a9447bfd    	ldp	x29, x30, [sp, #0x40]
182a1cf24: a9434ff4    	ldp	x20, x19, [sp, #0x30]
182a1cf28: a94257f6    	ldp	x22, x21, [sp, #0x20]
182a1cf2c: a9415ff8    	ldp	x24, x23, [sp, #0x10]
182a1cf30: a8c567fa    	ldp	x26, x25, [sp], #0x50
182a1cf34: d65f0fff    	retab
