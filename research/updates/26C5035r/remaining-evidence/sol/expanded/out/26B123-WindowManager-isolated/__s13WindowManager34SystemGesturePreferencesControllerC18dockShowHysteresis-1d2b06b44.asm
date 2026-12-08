1d2b06b44	pacibsp
1d2b06b48	stp x20,x19,[sp, #-0x20]!
1d2b06b4c	stp x29,x30,[sp, #0x10]
1d2b06b50	add x29,sp,#0x10
1d2b06b54	ldr x19,[x20, #0x10]
1d2b06b58	cbz x19,0x1d2b06b88
1d2b06b5c	bl 0x1d81124a0
1d2b06b60	bl 0x1d2a35460
1d2b06b64	bl 0x1d8042d90
1d2b06b68	mov x0,x20
1d2b06b6c	ldp x29,x30,[sp, #0x10]
1d2b06b70	ldp x20,x19,[sp], #0x20
1d2b06b74	autibsp
1d2b06b78	eor x16,x30,x30, LSL #0x1
1d2b06b7c	tbz x16,#0x3e,0x1d2b06b84
1d2b06b80	brk #0xc471
1d2b06b84	b 0x1d8108370
1d2b06b88	ldp x29,x30,[sp, #0x10]
1d2b06b8c	ldp x20,x19,[sp], #0x20
1d2b06b90	retab
