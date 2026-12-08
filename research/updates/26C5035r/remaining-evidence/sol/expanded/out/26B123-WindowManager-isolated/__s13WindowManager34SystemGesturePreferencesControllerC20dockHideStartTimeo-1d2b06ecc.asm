1d2b06ecc	pacibsp
1d2b06ed0	stp x20,x19,[sp, #-0x20]!
1d2b06ed4	stp x29,x30,[sp, #0x10]
1d2b06ed8	add x29,sp,#0x10
1d2b06edc	ldr x19,[x20, #0x10]
1d2b06ee0	cbz x19,0x1d2b06f10
1d2b06ee4	bl 0x1d81124a0
1d2b06ee8	bl 0x1d2a35460
1d2b06eec	bl 0x1d8042d80
1d2b06ef0	mov x0,x20
1d2b06ef4	ldp x29,x30,[sp, #0x10]
1d2b06ef8	ldp x20,x19,[sp], #0x20
1d2b06efc	autibsp
1d2b06f00	eor x16,x30,x30, LSL #0x1
1d2b06f04	tbz x16,#0x3e,0x1d2b06f0c
1d2b06f08	brk #0xc471
1d2b06f0c	b 0x1d8108370
1d2b06f10	ldp x29,x30,[sp, #0x10]
1d2b06f14	ldp x20,x19,[sp], #0x20
1d2b06f18	retab
