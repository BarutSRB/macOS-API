1d2b061b4	pacibsp
1d2b061b8	stp x20,x19,[sp, #-0x20]!
1d2b061bc	stp x29,x30,[sp, #0x10]
1d2b061c0	add x29,sp,#0x10
1d2b061c4	bl 0x1d2a9dd20
1d2b061c8	bl 0x1d2b0483c
1d2b061cc	str d0,[x19]
1d2b061d0	adrp x16,0x1d2b06000
1d2b061d4	add x16,x16,#0x1f4
1d2b061d8	mov x17,x19
1d2b061dc	movk x17,#0xf45, LSL #48
1d2b061e0	pacia x16,x17
1d2b061e4	bl 0x1d2a9dd14
1d2b061e8	ldp x29,x30,[sp, #0x10]
1d2b061ec	ldp x20,x19,[sp], #0x20
1d2b061f0	retab
