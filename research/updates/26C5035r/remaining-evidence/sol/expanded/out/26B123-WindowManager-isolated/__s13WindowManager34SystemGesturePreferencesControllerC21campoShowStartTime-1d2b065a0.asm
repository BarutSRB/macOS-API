1d2b065a0	pacibsp
1d2b065a4	stp x20,x19,[sp, #-0x20]!
1d2b065a8	stp x29,x30,[sp, #0x10]
1d2b065ac	add x29,sp,#0x10
1d2b065b0	ldr x19,[x20, #0x10]
1d2b065b4	cbz x19,0x1d2b065e4
1d2b065b8	bl 0x1d81124a0
1d2b065bc	bl 0x1d2a35460
1d2b065c0	bl 0x1d8042c90
1d2b065c4	mov x0,x20
1d2b065c8	ldp x29,x30,[sp, #0x10]
1d2b065cc	ldp x20,x19,[sp], #0x20
1d2b065d0	autibsp
1d2b065d4	eor x16,x30,x30, LSL #0x1
1d2b065d8	tbz x16,#0x3e,0x1d2b065e0
1d2b065dc	brk #0xc471
1d2b065e0	b 0x1d8108370
1d2b065e4	ldp x29,x30,[sp, #0x10]
1d2b065e8	ldp x20,x19,[sp], #0x20
1d2b065ec	retab
