1d2b07e70	pacibsp
1d2b07e74	stp x20,x19,[sp, #-0x20]!
1d2b07e78	stp x29,x30,[sp, #0x10]
1d2b07e7c	add x29,sp,#0x10
1d2b07e80	bl 0x1d2a9dd70
1d2b07e84	bl 0x1d2b05b28
1d2b07e88	bl 0x1d2a2df94
1d2b07e8c	adrp x16,0x1d2b07000
1d2b07e90	add x16,x16,#0xeb0
1d2b07e94	mov x17,x19
1d2b07e98	movk x17,#0xf45, LSL #48
1d2b07e9c	pacia x16,x17
1d2b07ea0	mov x0,x16
1d2b07ea4	ldp x29,x30,[sp, #0x10]
1d2b07ea8	ldp x20,x19,[sp], #0x20
1d2b07eac	retab
