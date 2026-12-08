1d2b063d4	pacibsp
1d2b063d8	stp x20,x19,[sp, #-0x20]!
1d2b063dc	stp x29,x30,[sp, #0x10]
1d2b063e0	add x29,sp,#0x10
1d2b063e4	bl 0x1d2a9dd70
1d2b063e8	bl 0x1d2b04728
1d2b063ec	bl 0x1d2a2df94
1d2b063f0	adrp x16,0x1d2b06000
1d2b063f4	add x16,x16,#0x414
1d2b063f8	mov x17,x19
1d2b063fc	movk x17,#0xf45, LSL #48
1d2b06400	pacia x16,x17
1d2b06404	mov x0,x16
1d2b06408	ldp x29,x30,[sp, #0x10]
1d2b0640c	ldp x20,x19,[sp], #0x20
1d2b06410	retab
