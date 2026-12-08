1d2b080c0	pacibsp
1d2b080c4	stp x20,x19,[sp, #-0x20]!
1d2b080c8	stp x29,x30,[sp, #0x10]
1d2b080cc	add x29,sp,#0x10
1d2b080d0	ldr x19,[x20, #0x10]
1d2b080d4	cbz x19,0x1d2b08104
1d2b080d8	bl 0x1d81124a0
1d2b080dc	bl 0x1d2a35460
1d2b080e0	bl 0x1d8043620
1d2b080e4	mov x0,x20
1d2b080e8	ldp x29,x30,[sp, #0x10]
1d2b080ec	ldp x20,x19,[sp], #0x20
1d2b080f0	autibsp
1d2b080f4	eor x16,x30,x30, LSL #0x1
1d2b080f8	tbz x16,#0x3e,0x1d2b08100
1d2b080fc	brk #0xc471
1d2b08100	b 0x1d8108370
1d2b08104	ldp x29,x30,[sp, #0x10]
1d2b08108	ldp x20,x19,[sp], #0x20
1d2b0810c	retab
