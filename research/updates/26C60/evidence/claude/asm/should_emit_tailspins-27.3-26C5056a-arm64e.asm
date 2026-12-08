0000000182b12b0c <__ZL21should_emit_tailspinsv>:
182b12b0c:     	pacibsp
182b12b10:     	stp	x29, x30, [sp, #-0x10]!
182b12b14:     	mov	x29, sp
182b12b18:     	bl	0x18806c3b0 <_objc_msgSend$zeroingContainer+0x5338bb0>
182b12b1c:     	cbz	w0, 0x182b12b38 <__ZL21should_emit_tailspinsv+0x2c>
182b12b20:     	mov	w0, #0x64               ; =100
182b12b24:     	bl	0x18806c2a0 <_objc_msgSend$zeroingContainer+0x5338aa0>
182b12b28:     	cmp	w0, #0x55
182b12b2c:     	b.hs	0x182b12b38 <__ZL21should_emit_tailspinsv+0x2c>
182b12b30:     	mov	w0, #0x0                ; =0
182b12b34:     	b	0x182b12b60 <__ZL21should_emit_tailspinsv+0x54>
182b12b38:     	adrp	x8, 0x1eb1f1000 <_SLSSymbolicHotKeyName.name_bytes+0x2b0>
182b12b3c:     	ldr	x8, [x8, #0xe40]
182b12b40:     	cmn	x8, #0x1
182b12b44:     	b.ne	0x182b12b68 <__ZL21should_emit_tailspinsv+0x5c>
182b12b48:     	adrp	x8, 0x1eb1f1000 <_SLSSymbolicHotKeyName.name_bytes+0x2b0>
182b12b4c:     	ldrh	w8, [x8, #0xe48]
182b12b50:     	mov	w9, #0x1                ; =1
182b12b54:     	ubfx	w10, w8, #8, #1
182b12b58:     	tst	w8, #0x1
182b12b5c:     	csel	w0, w9, w10, eq
182b12b60:     	ldp	x29, x30, [sp], #0x10
182b12b64:     	retab
182b12b68:     	adrp	x0, 0x1eb1f1000 <_SLSSymbolicHotKeyName.name_bytes+0x2b0>
182b12b6c:     	add	x0, x0, #0xe40
182b12b70:     	adrp	x1, 0x1e226b000 <___block_literal_global.242.27355+0x18>
182b12b74:     	add	x1, x1, #0x548
182b12b78:     	bl	0x188076560 <_objc_msgSend$zeroingContainer+0x5342d60>
182b12b7c:     	b	0x182b12b48 <__ZL21should_emit_tailspinsv+0x3c>
