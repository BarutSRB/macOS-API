1d2b078ac	pacibsp
1d2b078b0	stp x20,x19,[sp, #-0x20]!
1d2b078b4	stp x29,x30,[sp, #0x10]
1d2b078b8	add x29,sp,#0x10
1d2b078bc	ldr x19,[x20, #0x10]
1d2b078c0	cbz x19,0x1d2b078f0
1d2b078c4	bl 0x1d81124a0
1d2b078c8	bl 0x1d2a35460
1d2b078cc	bl 0x1d80433b0
1d2b078d0	mov x0,x20
1d2b078d4	ldp x29,x30,[sp, #0x10]
1d2b078d8	ldp x20,x19,[sp], #0x20
1d2b078dc	autibsp
1d2b078e0	eor x16,x30,x30, LSL #0x1
1d2b078e4	tbz x16,#0x3e,0x1d2b078ec
1d2b078e8	brk #0xc471
1d2b078ec	b 0x1d8108370
1d2b078f0	ldp x29,x30,[sp, #0x10]
1d2b078f4	ldp x20,x19,[sp], #0x20
1d2b078f8	retab
