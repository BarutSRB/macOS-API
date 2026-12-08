1d2b08174	pacibsp
1d2b08178	stp x20,x19,[sp, #-0x20]!
1d2b0817c	stp x29,x30,[sp, #0x10]
1d2b08180	add x29,sp,#0x10
1d2b08184	ldr x19,[x20, #0x10]
1d2b08188	cbz x19,0x1d2b081b8
1d2b0818c	bl 0x1d81124a0
1d2b08190	bl 0x1d2a35460
1d2b08194	bl 0x1d8043600
1d2b08198	mov x0,x20
1d2b0819c	ldp x29,x30,[sp, #0x10]
1d2b081a0	ldp x20,x19,[sp], #0x20
1d2b081a4	autibsp
1d2b081a8	eor x16,x30,x30, LSL #0x1
1d2b081ac	tbz x16,#0x3e,0x1d2b081b4
1d2b081b0	brk #0xc471
1d2b081b4	b 0x1d8108370
1d2b081b8	ldp x29,x30,[sp, #0x10]
1d2b081bc	ldp x20,x19,[sp], #0x20
1d2b081c0	retab
