1d2b07628	pacibsp
1d2b0762c	stp x20,x19,[sp, #-0x20]!
1d2b07630	stp x29,x30,[sp, #0x10]
1d2b07634	add x29,sp,#0x10
1d2b07638	bl 0x1d2a9dd20
1d2b0763c	bl 0x1d2b05458
1d2b07640	str d0,[x19]
1d2b07644	adrp x16,0x1d2b07000
1d2b07648	add x16,x16,#0x668
1d2b0764c	mov x17,x19
1d2b07650	movk x17,#0xf45, LSL #48
1d2b07654	pacia x16,x17
1d2b07658	bl 0x1d2a9dd14
1d2b0765c	ldp x29,x30,[sp, #0x10]
1d2b07660	ldp x20,x19,[sp], #0x20
1d2b07664	retab
