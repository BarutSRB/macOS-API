1d2b073bc	pacibsp
1d2b073c0	stp x20,x19,[sp, #-0x20]!
1d2b073c4	stp x29,x30,[sp, #0x10]
1d2b073c8	add x29,sp,#0x10
1d2b073cc	ldr x19,[x20, #0x10]
1d2b073d0	cbz x19,0x1d2b07400
1d2b073d4	bl 0x1d81124a0
1d2b073d8	bl 0x1d2a35460
1d2b073dc	bl 0x1d80432a0
1d2b073e0	mov x0,x20
1d2b073e4	ldp x29,x30,[sp, #0x10]
1d2b073e8	ldp x20,x19,[sp], #0x20
1d2b073ec	autibsp
1d2b073f0	eor x16,x30,x30, LSL #0x1
1d2b073f4	tbz x16,#0x3e,0x1d2b073fc
1d2b073f8	brk #0xc471
1d2b073fc	b 0x1d8108370
1d2b07400	ldp x29,x30,[sp, #0x10]
1d2b07404	ldp x20,x19,[sp], #0x20
1d2b07408	retab
