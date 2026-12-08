1d2b0719c	pacibsp
1d2b071a0	stp x20,x19,[sp, #-0x20]!
1d2b071a4	stp x29,x30,[sp, #0x10]
1d2b071a8	add x29,sp,#0x10
1d2b071ac	ldr x19,[x20, #0x10]
1d2b071b0	cbz x19,0x1d2b071e0
1d2b071b4	bl 0x1d8114860
1d2b071b8	bl 0x1d2a35460
1d2b071bc	bl 0x1d80432c0
1d2b071c0	mov x0,x20
1d2b071c4	ldp x29,x30,[sp, #0x10]
1d2b071c8	ldp x20,x19,[sp], #0x20
1d2b071cc	autibsp
1d2b071d0	eor x16,x30,x30, LSL #0x1
1d2b071d4	tbz x16,#0x3e,0x1d2b071dc
1d2b071d8	brk #0xc471
1d2b071dc	b 0x1d8108370
1d2b071e0	ldp x29,x30,[sp, #0x10]
1d2b071e4	ldp x20,x19,[sp], #0x20
1d2b071e8	retab
