1d2b06380	pacibsp
1d2b06384	stp x20,x19,[sp, #-0x20]!
1d2b06388	stp x29,x30,[sp, #0x10]
1d2b0638c	add x29,sp,#0x10
1d2b06390	ldr x19,[x20, #0x10]
1d2b06394	cbz x19,0x1d2b063c8
1d2b06398	and w0,w0,#0x1
1d2b0639c	bl 0x1d8112330
1d2b063a0	bl 0x1d2a35460
1d2b063a4	bl 0x1d8042c40
1d2b063a8	mov x0,x20
1d2b063ac	ldp x29,x30,[sp, #0x10]
1d2b063b0	ldp x20,x19,[sp], #0x20
1d2b063b4	autibsp
1d2b063b8	eor x16,x30,x30, LSL #0x1
1d2b063bc	tbz x16,#0x3e,0x1d2b063c4
1d2b063c0	brk #0xc471
1d2b063c4	b 0x1d8108370
1d2b063c8	ldp x29,x30,[sp, #0x10]
1d2b063cc	ldp x20,x19,[sp], #0x20
1d2b063d0	retab
