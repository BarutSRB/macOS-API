1d2b07ed4	pacibsp
1d2b07ed8	stp x20,x19,[sp, #-0x20]!
1d2b07edc	stp x29,x30,[sp, #0x10]
1d2b07ee0	add x29,sp,#0x10
1d2b07ee4	ldr x19,[x20, #0x10]
1d2b07ee8	cbz x19,0x1d2b07f18
1d2b07eec	bl 0x1d81124a0
1d2b07ef0	bl 0x1d2a35460
1d2b07ef4	bl 0x1d80435c0
1d2b07ef8	mov x0,x20
1d2b07efc	ldp x29,x30,[sp, #0x10]
1d2b07f00	ldp x20,x19,[sp], #0x20
1d2b07f04	autibsp
1d2b07f08	eor x16,x30,x30, LSL #0x1
1d2b07f0c	tbz x16,#0x3e,0x1d2b07f14
1d2b07f10	brk #0xc471
1d2b07f14	b 0x1d8108370
1d2b07f18	ldp x29,x30,[sp, #0x10]
1d2b07f1c	ldp x20,x19,[sp], #0x20
1d2b07f20	retab
