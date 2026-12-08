1d2a88604	pacibsp
1d2a88608	stp x20,x19,[sp, #-0x20]!
1d2a8860c	stp x29,x30,[sp, #0x10]
1d2a88610	add x29,sp,#0x10
1d2a88614	mov x19,x0
1d2a88618	bl 0x1d2a7853c
1d2a8861c	bl 0x1d2a2dfd8
1d2a88620	adrp x16,0x1d29f9000
1d2a88624	add x16,x16,#0x5a4
1d2a88628	mov x17,x19
1d2a8862c	movk x17,#0xf45, LSL #48
1d2a88630	pacia x16,x17
1d2a88634	bl 0x1d2a9dd14
1d2a88638	ldp x29,x30,[sp, #0x10]
1d2a8863c	ldp x20,x19,[sp], #0x20
1d2a88640	retab
