0000000182b13b0c <__ZL21should_emit_tailspinsv>:
182b13b0c:     	pacibsp
182b13b10:     	stp	x29, x30, [sp, #-0x10]!
182b13b14:     	mov	x29, sp
182b13b18:     	bl	0x18806c3b0 <_objc_msgSend$zeroingContainer+0x5337b70>
182b13b1c:     	cbz	w0, 0x182b13b38 <__ZL21should_emit_tailspinsv+0x2c>
182b13b20:     	mov	w0, #0x64               ; =100
182b13b24:     	bl	0x18806c2a0 <_objc_msgSend$zeroingContainer+0x5337a60>
182b13b28:     	cmp	w0, #0x55
182b13b2c:     	b.hs	0x182b13b38 <__ZL21should_emit_tailspinsv+0x2c>
182b13b30:     	mov	w8, #0x0                ; =0
182b13b34:     	b	0x182b13b74 <__ZL21should_emit_tailspinsv+0x68>
182b13b38:     	adrp	x8, 0x1eb1ed000 <_SLSSymbolicHotKeyName.name_bytes+0x2b0>
182b13b3c:     	ldr	x8, [x8, #0xe40]
182b13b40:     	cmn	x8, #0x1
182b13b44:     	b.ne	0x182b13b80 <__ZL21should_emit_tailspinsv+0x74>
182b13b48:     	adrp	x8, 0x1eb1ed000 <_SLSSymbolicHotKeyName.name_bytes+0x2b0>
182b13b4c:     	ldrh	w8, [x8, #0xe48]
182b13b50:     	tbz	w8, #0x0, 0x182b13b5c <__ZL21should_emit_tailspinsv+0x50>
182b13b54:     	ubfx	w8, w8, #8, #1
182b13b58:     	b	0x182b13b74 <__ZL21should_emit_tailspinsv+0x68>
182b13b5c:     	adrp	x8, 0x1eb1ec000 <__ZN6LegacyL20update_signpost_dataE+0x280>
182b13b60:     	ldr	x8, [x8, #0xb18]
182b13b64:     	cmn	x8, #0x1
182b13b68:     	b.ne	0x182b13b98 <__ZL21should_emit_tailspinsv+0x8c>
182b13b6c:     	adrp	x8, 0x1eb1ec000 <__ZN6LegacyL20update_signpost_dataE+0x280>
182b13b70:     	ldrb	w8, [x8, #0xb20]
182b13b74:     	and	w0, w8, #0x1
182b13b78:     	ldp	x29, x30, [sp], #0x10
182b13b7c:     	retab
182b13b80:     	adrp	x0, 0x1eb1ed000 <_SLSSymbolicHotKeyName.name_bytes+0x2b0>
182b13b84:     	add	x0, x0, #0xe40
182b13b88:     	adrp	x1, 0x1e226b000 <___block_literal_global.27725+0x8>
182b13b8c:     	add	x1, x1, #0x518
182b13b90:     	bl	0x188076560 <_objc_msgSend$zeroingContainer+0x5341d20>
182b13b94:     	b	0x182b13b48 <__ZL21should_emit_tailspinsv+0x3c>
182b13b98:     	adrp	x0, 0x1eb1ec000 <__ZN6LegacyL20update_signpost_dataE+0x280>
182b13b9c:     	add	x0, x0, #0xb18
182b13ba0:     	adrp	x1, 0x1e226a000 <___block_descriptor_tmp.26.17905+0x28>
182b13ba4:     	add	x1, x1, #0x7c8
182b13ba8:     	bl	0x188076560 <_objc_msgSend$zeroingContainer+0x5341d20>
182b13bac:     	b	0x182b13b6c <__ZL21should_emit_tailspinsv+0x60>
