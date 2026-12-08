1d2b07ac8	pacibsp
1d2b07acc	stp x20,x19,[sp, #-0x20]!
1d2b07ad0	stp x29,x30,[sp, #0x10]
1d2b07ad4	add x29,sp,#0x10
1d2b07ad8	ldr x19,[x20, #0x10]
1d2b07adc	cbz x19,0x1d2b07b0c
1d2b07ae0	bl 0x1d81124a0
1d2b07ae4	bl 0x1d2a35460
1d2b07ae8	bl 0x1d80435e0
1d2b07aec	mov x0,x20
1d2b07af0	ldp x29,x30,[sp, #0x10]
1d2b07af4	ldp x20,x19,[sp], #0x20
1d2b07af8	autibsp
1d2b07afc	eor x16,x30,x30, LSL #0x1
1d2b07b00	tbz x16,#0x3e,0x1d2b07b08
1d2b07b04	brk #0xc471
1d2b07b08	b 0x1d8108370
1d2b07b0c	ldp x29,x30,[sp, #0x10]
1d2b07b10	ldp x20,x19,[sp], #0x20
1d2b07b14	retab
