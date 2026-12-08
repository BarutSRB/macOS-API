1d2b06d60	pacibsp
1d2b06d64	stp x20,x19,[sp, #-0x20]!
1d2b06d68	stp x29,x30,[sp, #0x10]
1d2b06d6c	add x29,sp,#0x10
1d2b06d70	ldr x19,[x20, #0x10]
1d2b06d74	cbz x19,0x1d2b06da8
1d2b06d78	and w0,w0,#0x1
1d2b06d7c	bl 0x1d8112330
1d2b06d80	bl 0x1d2a35460
1d2b06d84	bl 0x1d8042d60
1d2b06d88	mov x0,x20
1d2b06d8c	ldp x29,x30,[sp, #0x10]
1d2b06d90	ldp x20,x19,[sp], #0x20
1d2b06d94	autibsp
1d2b06d98	eor x16,x30,x30, LSL #0x1
1d2b06d9c	tbz x16,#0x3e,0x1d2b06da4
1d2b06da0	brk #0xc471
1d2b06da4	b 0x1d8108370
1d2b06da8	ldp x29,x30,[sp, #0x10]
1d2b06dac	ldp x20,x19,[sp], #0x20
1d2b06db0	retab
