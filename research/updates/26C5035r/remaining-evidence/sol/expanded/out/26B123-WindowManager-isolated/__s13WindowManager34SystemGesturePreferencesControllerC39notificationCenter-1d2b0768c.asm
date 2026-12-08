1d2b0768c	pacibsp
1d2b07690	stp x20,x19,[sp, #-0x20]!
1d2b07694	stp x29,x30,[sp, #0x10]
1d2b07698	add x29,sp,#0x10
1d2b0769c	ldr x19,[x20, #0x10]
1d2b076a0	cbz x19,0x1d2b076d4
1d2b076a4	and w0,w0,#0x1
1d2b076a8	bl 0x1d8112330
1d2b076ac	bl 0x1d2a35460
1d2b076b0	bl 0x1d8043390
1d2b076b4	mov x0,x20
1d2b076b8	ldp x29,x30,[sp, #0x10]
1d2b076bc	ldp x20,x19,[sp], #0x20
1d2b076c0	autibsp
1d2b076c4	eor x16,x30,x30, LSL #0x1
1d2b076c8	tbz x16,#0x3e,0x1d2b076d0
1d2b076cc	brk #0xc471
1d2b076d0	b 0x1d8108370
1d2b076d4	ldp x29,x30,[sp, #0x10]
1d2b076d8	ldp x20,x19,[sp], #0x20
1d2b076dc	retab
