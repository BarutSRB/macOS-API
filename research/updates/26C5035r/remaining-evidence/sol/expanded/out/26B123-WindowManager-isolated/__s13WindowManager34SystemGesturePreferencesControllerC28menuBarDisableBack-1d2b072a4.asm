1d2b072a4	pacibsp
1d2b072a8	stp x20,x19,[sp, #-0x20]!
1d2b072ac	stp x29,x30,[sp, #0x10]
1d2b072b0	add x29,sp,#0x10
1d2b072b4	bl 0x1d2a9dd70
1d2b072b8	bl 0x1d2b052c0
1d2b072bc	bl 0x1d2a2df94
1d2b072c0	adrp x16,0x1d2b07000
1d2b072c4	add x16,x16,#0x2e4
1d2b072c8	mov x17,x19
1d2b072cc	movk x17,#0xf45, LSL #48
1d2b072d0	pacia x16,x17
1d2b072d4	mov x0,x16
1d2b072d8	ldp x29,x30,[sp, #0x10]
1d2b072dc	ldp x20,x19,[sp], #0x20
1d2b072e0	retab
