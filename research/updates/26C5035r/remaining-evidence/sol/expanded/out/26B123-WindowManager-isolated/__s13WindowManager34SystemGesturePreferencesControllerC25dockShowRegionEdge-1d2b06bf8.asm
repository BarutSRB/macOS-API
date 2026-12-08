1d2b06bf8	pacibsp
1d2b06bfc	stp x20,x19,[sp, #-0x20]!
1d2b06c00	stp x29,x30,[sp, #0x10]
1d2b06c04	add x29,sp,#0x10
1d2b06c08	ldr x19,[x20, #0x10]
1d2b06c0c	cbz x19,0x1d2b06c3c
1d2b06c10	bl 0x1d8114860
1d2b06c14	bl 0x1d2a35460
1d2b06c18	bl 0x1d8042da0
1d2b06c1c	mov x0,x20
1d2b06c20	ldp x29,x30,[sp, #0x10]
1d2b06c24	ldp x20,x19,[sp], #0x20
1d2b06c28	autibsp
1d2b06c2c	eor x16,x30,x30, LSL #0x1
1d2b06c30	tbz x16,#0x3e,0x1d2b06c38
1d2b06c34	brk #0xc471
1d2b06c38	b 0x1d8108370
1d2b06c3c	ldp x29,x30,[sp, #0x10]
1d2b06c40	ldp x20,x19,[sp], #0x20
1d2b06c44	retab
