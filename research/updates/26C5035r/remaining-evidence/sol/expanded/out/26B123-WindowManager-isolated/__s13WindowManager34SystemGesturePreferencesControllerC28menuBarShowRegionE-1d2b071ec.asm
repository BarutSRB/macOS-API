1d2b071ec	pacibsp
1d2b071f0	stp x20,x19,[sp, #-0x20]!
1d2b071f4	stp x29,x30,[sp, #0x10]
1d2b071f8	add x29,sp,#0x10
1d2b071fc	bl 0x1d2a9dd20
1d2b07200	bl 0x1d2b05134
1d2b07204	str d0,[x19]
1d2b07208	adrp x16,0x1d2b07000
1d2b0720c	add x16,x16,#0x22c
1d2b07210	mov x17,x19
1d2b07214	movk x17,#0xf45, LSL #48
1d2b07218	pacia x16,x17
1d2b0721c	bl 0x1d2a9dd14
1d2b07220	ldp x29,x30,[sp, #0x10]
1d2b07224	ldp x20,x19,[sp], #0x20
1d2b07228	retab
