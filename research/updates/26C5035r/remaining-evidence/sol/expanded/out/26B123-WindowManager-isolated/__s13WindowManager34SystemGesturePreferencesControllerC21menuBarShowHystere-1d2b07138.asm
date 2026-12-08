1d2b07138	pacibsp
1d2b0713c	stp x20,x19,[sp, #-0x20]!
1d2b07140	stp x29,x30,[sp, #0x10]
1d2b07144	add x29,sp,#0x10
1d2b07148	bl 0x1d2a9dd20
1d2b0714c	bl 0x1d2b051b8
1d2b07150	str d0,[x19]
1d2b07154	adrp x16,0x1d2b07000
1d2b07158	add x16,x16,#0x178
1d2b0715c	mov x17,x19
1d2b07160	movk x17,#0xf45, LSL #48
1d2b07164	pacia x16,x17
1d2b07168	bl 0x1d2a9dd14
1d2b0716c	ldp x29,x30,[sp, #0x10]
1d2b07170	ldp x20,x19,[sp], #0x20
1d2b07174	retab
