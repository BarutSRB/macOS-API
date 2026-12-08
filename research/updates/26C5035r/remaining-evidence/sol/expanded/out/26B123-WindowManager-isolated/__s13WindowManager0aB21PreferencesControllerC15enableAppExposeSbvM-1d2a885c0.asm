1d2a885c0	pacibsp
1d2a885c4	stp x20,x19,[sp, #-0x20]!
1d2a885c8	stp x29,x30,[sp, #0x10]
1d2a885cc	add x29,sp,#0x10
1d2a885d0	mov x19,x0
1d2a885d4	bl 0x1d2a7853c
1d2a885d8	bl 0x1d2a2dfd8
1d2a885dc	adrp x16,0x1d29f9000
1d2a885e0	add x16,x16,#0x5a4
1d2a885e4	mov x17,x19
1d2a885e8	movk x17,#0xf45, LSL #48
1d2a885ec	pacia x16,x17
1d2a885f0	bl 0x1d2a9dd14
1d2a885f4	ldp x29,x30,[sp, #0x10]
1d2a885f8	ldp x20,x19,[sp], #0x20
1d2a885fc	retab
