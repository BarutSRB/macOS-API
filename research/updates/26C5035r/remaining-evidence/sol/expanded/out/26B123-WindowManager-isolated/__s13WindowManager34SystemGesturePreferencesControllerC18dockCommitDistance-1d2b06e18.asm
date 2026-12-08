1d2b06e18	pacibsp
1d2b06e1c	stp x20,x19,[sp, #-0x20]!
1d2b06e20	stp x29,x30,[sp, #0x10]
1d2b06e24	add x29,sp,#0x10
1d2b06e28	ldr x19,[x20, #0x10]
1d2b06e2c	cbz x19,0x1d2b06e5c
1d2b06e30	bl 0x1d81124a0
1d2b06e34	bl 0x1d2a35460
1d2b06e38	bl 0x1d8042d50
1d2b06e3c	mov x0,x20
1d2b06e40	ldp x29,x30,[sp, #0x10]
1d2b06e44	ldp x20,x19,[sp], #0x20
1d2b06e48	autibsp
1d2b06e4c	eor x16,x30,x30, LSL #0x1
1d2b06e50	tbz x16,#0x3e,0x1d2b06e58
1d2b06e54	brk #0xc471
1d2b06e58	b 0x1d8108370
1d2b06e5c	ldp x29,x30,[sp, #0x10]
1d2b06e60	ldp x20,x19,[sp], #0x20
1d2b06e64	retab
