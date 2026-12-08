1d2b079b0	pacibsp
1d2b079b4	stp x20,x19,[sp, #-0x20]!
1d2b079b8	stp x29,x30,[sp, #0x10]
1d2b079bc	add x29,sp,#0x10
1d2b079c0	bl 0x1d2a9dd20
1d2b079c4	bl 0x1d2b05804
1d2b079c8	str d0,[x19]
1d2b079cc	adrp x16,0x1d2b07000
1d2b079d0	add x16,x16,#0x9f0
1d2b079d4	mov x17,x19
1d2b079d8	movk x17,#0xf45, LSL #48
1d2b079dc	pacia x16,x17
1d2b079e0	bl 0x1d2a9dd14
1d2b079e4	ldp x29,x30,[sp, #0x10]
1d2b079e8	ldp x20,x19,[sp], #0x20
1d2b079ec	retab
