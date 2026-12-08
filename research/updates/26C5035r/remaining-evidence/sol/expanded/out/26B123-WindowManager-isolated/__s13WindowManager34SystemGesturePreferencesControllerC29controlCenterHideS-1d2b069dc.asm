1d2b069dc	pacibsp
1d2b069e0	stp x20,x19,[sp, #-0x20]!
1d2b069e4	stp x29,x30,[sp, #0x10]
1d2b069e8	add x29,sp,#0x10
1d2b069ec	ldr x19,[x20, #0x10]
1d2b069f0	cbz x19,0x1d2b06a20
1d2b069f4	bl 0x1d81124a0
1d2b069f8	bl 0x1d2a35460
1d2b069fc	bl 0x1d8042ce0
1d2b06a00	mov x0,x20
1d2b06a04	ldp x29,x30,[sp, #0x10]
1d2b06a08	ldp x20,x19,[sp], #0x20
1d2b06a0c	autibsp
1d2b06a10	eor x16,x30,x30, LSL #0x1
1d2b06a14	tbz x16,#0x3e,0x1d2b06a1c
1d2b06a18	brk #0xc471
1d2b06a1c	b 0x1d8108370
1d2b06a20	ldp x29,x30,[sp, #0x10]
1d2b06a24	ldp x20,x19,[sp], #0x20
1d2b06a28	retab
