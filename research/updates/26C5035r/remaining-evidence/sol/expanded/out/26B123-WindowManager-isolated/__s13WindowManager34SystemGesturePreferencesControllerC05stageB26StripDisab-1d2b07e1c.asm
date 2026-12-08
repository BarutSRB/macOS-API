1d2b07e1c	pacibsp
1d2b07e20	stp x20,x19,[sp, #-0x20]!
1d2b07e24	stp x29,x30,[sp, #0x10]
1d2b07e28	add x29,sp,#0x10
1d2b07e2c	ldr x19,[x20, #0x10]
1d2b07e30	cbz x19,0x1d2b07e64
1d2b07e34	and w0,w0,#0x1
1d2b07e38	bl 0x1d8112330
1d2b07e3c	bl 0x1d2a35460
1d2b07e40	bl 0x1d80435d0
1d2b07e44	mov x0,x20
1d2b07e48	ldp x29,x30,[sp, #0x10]
1d2b07e4c	ldp x20,x19,[sp], #0x20
1d2b07e50	autibsp
1d2b07e54	eor x16,x30,x30, LSL #0x1
1d2b07e58	tbz x16,#0x3e,0x1d2b07e60
1d2b07e5c	brk #0xc471
1d2b07e60	b 0x1d8108370
1d2b07e64	ldp x29,x30,[sp, #0x10]
1d2b07e68	ldp x20,x19,[sp], #0x20
1d2b07e6c	retab
