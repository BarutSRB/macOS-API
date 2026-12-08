1d2b067bc	pacibsp
1d2b067c0	stp x20,x19,[sp, #-0x20]!
1d2b067c4	stp x29,x30,[sp, #0x10]
1d2b067c8	add x29,sp,#0x10
1d2b067cc	ldr x19,[x20, #0x10]
1d2b067d0	cbz x19,0x1d2b06800
1d2b067d4	bl 0x1d8114860
1d2b067d8	bl 0x1d2a35460
1d2b067dc	bl 0x1d8042d00
1d2b067e0	mov x0,x20
1d2b067e4	ldp x29,x30,[sp, #0x10]
1d2b067e8	ldp x20,x19,[sp], #0x20
1d2b067ec	autibsp
1d2b067f0	eor x16,x30,x30, LSL #0x1
1d2b067f4	tbz x16,#0x3e,0x1d2b067fc
1d2b067f8	brk #0xc471
1d2b067fc	b 0x1d8108370
1d2b06800	ldp x29,x30,[sp, #0x10]
1d2b06804	ldp x20,x19,[sp], #0x20
1d2b06808	retab
