1d2b08110	pacibsp
1d2b08114	stp x20,x19,[sp, #-0x20]!
1d2b08118	stp x29,x30,[sp, #0x10]
1d2b0811c	add x29,sp,#0x10
1d2b08120	bl 0x1d2a9dd20
1d2b08124	bl 0x1d2b0803c
1d2b08128	str d0,[x19]
1d2b0812c	adrp x16,0x1d2b08000
1d2b08130	add x16,x16,#0x150
1d2b08134	mov x17,x19
1d2b08138	movk x17,#0xf45, LSL #48
1d2b0813c	pacia x16,x17
1d2b08140	bl 0x1d2a9dd14
1d2b08144	ldp x29,x30,[sp, #0x10]
1d2b08148	ldp x20,x19,[sp], #0x20
1d2b0814c	retab
