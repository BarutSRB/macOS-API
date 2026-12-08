1d2b06a90	pacibsp
1d2b06a94	stp x20,x19,[sp, #-0x20]!
1d2b06a98	stp x29,x30,[sp, #0x10]
1d2b06a9c	add x29,sp,#0x10
1d2b06aa0	ldr x19,[x20, #0x10]
1d2b06aa4	cbz x19,0x1d2b06ad4
1d2b06aa8	bl 0x1d81124a0
1d2b06aac	bl 0x1d2a35460
1d2b06ab0	bl 0x1d8042d70
1d2b06ab4	mov x0,x20
1d2b06ab8	ldp x29,x30,[sp, #0x10]
1d2b06abc	ldp x20,x19,[sp], #0x20
1d2b06ac0	autibsp
1d2b06ac4	eor x16,x30,x30, LSL #0x1
1d2b06ac8	tbz x16,#0x3e,0x1d2b06ad0
1d2b06acc	brk #0xc471
1d2b06ad0	b 0x1d8108370
1d2b06ad4	ldp x29,x30,[sp, #0x10]
1d2b06ad8	ldp x20,x19,[sp], #0x20
1d2b06adc	retab
