1d2b065f0	pacibsp
1d2b065f4	stp x20,x19,[sp, #-0x20]!
1d2b065f8	stp x29,x30,[sp, #0x10]
1d2b065fc	add x29,sp,#0x10
1d2b06600	bl 0x1d2a9dd20
1d2b06604	bl 0x1d2b047ac
1d2b06608	str d0,[x19]
1d2b0660c	adrp x16,0x1d2b06000
1d2b06610	add x16,x16,#0x630
1d2b06614	mov x17,x19
1d2b06618	movk x17,#0xf45, LSL #48
1d2b0661c	pacia x16,x17
1d2b06620	bl 0x1d2a9dd14
1d2b06624	ldp x29,x30,[sp, #0x10]
1d2b06628	ldp x20,x19,[sp], #0x20
1d2b0662c	retab
