1d2b074c0	pacibsp
1d2b074c4	stp x20,x19,[sp, #-0x20]!
1d2b074c8	stp x29,x30,[sp, #0x10]
1d2b074cc	add x29,sp,#0x10
1d2b074d0	bl 0x1d2a9dd20
1d2b074d4	bl 0x1d2b056f0
1d2b074d8	str d0,[x19]
1d2b074dc	adrp x16,0x1d2b07000
1d2b074e0	add x16,x16,#0x500
1d2b074e4	mov x17,x19
1d2b074e8	movk x17,#0xf45, LSL #48
1d2b074ec	pacia x16,x17
1d2b074f0	bl 0x1d2a9dd14
1d2b074f4	ldp x29,x30,[sp, #0x10]
1d2b074f8	ldp x20,x19,[sp], #0x20
1d2b074fc	retab
