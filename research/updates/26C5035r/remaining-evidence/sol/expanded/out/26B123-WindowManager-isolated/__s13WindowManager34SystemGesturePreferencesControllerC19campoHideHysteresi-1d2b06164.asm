1d2b06164	pacibsp
1d2b06168	stp x20,x19,[sp, #-0x20]!
1d2b0616c	stp x29,x30,[sp, #0x10]
1d2b06170	add x29,sp,#0x10
1d2b06174	ldr x19,[x20, #0x10]
1d2b06178	cbz x19,0x1d2b061a8
1d2b0617c	bl 0x1d81124a0
1d2b06180	bl 0x1d2a35460
1d2b06184	bl 0x1d8042c50
1d2b06188	mov x0,x20
1d2b0618c	ldp x29,x30,[sp, #0x10]
1d2b06190	ldp x20,x19,[sp], #0x20
1d2b06194	autibsp
1d2b06198	eor x16,x30,x30, LSL #0x1
1d2b0619c	tbz x16,#0x3e,0x1d2b061a4
1d2b061a0	brk #0xc471
1d2b061a4	b 0x1d8108370
1d2b061a8	ldp x29,x30,[sp, #0x10]
1d2b061ac	ldp x20,x19,[sp], #0x20
1d2b061b0	retab
