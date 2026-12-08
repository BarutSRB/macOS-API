1d2b075d8	pacibsp
1d2b075dc	stp x20,x19,[sp, #-0x20]!
1d2b075e0	stp x29,x30,[sp, #0x10]
1d2b075e4	add x29,sp,#0x10
1d2b075e8	ldr x19,[x20, #0x10]
1d2b075ec	cbz x19,0x1d2b0761c
1d2b075f0	bl 0x1d8114860
1d2b075f4	bl 0x1d2a35460
1d2b075f8	bl 0x1d80433e0
1d2b075fc	mov x0,x20
1d2b07600	ldp x29,x30,[sp, #0x10]
1d2b07604	ldp x20,x19,[sp], #0x20
1d2b07608	autibsp
1d2b0760c	eor x16,x30,x30, LSL #0x1
1d2b07610	tbz x16,#0x3e,0x1d2b07618
1d2b07614	brk #0xc471
1d2b07618	b 0x1d8108370
1d2b0761c	ldp x29,x30,[sp, #0x10]
1d2b07620	ldp x20,x19,[sp], #0x20
1d2b07624	retab
