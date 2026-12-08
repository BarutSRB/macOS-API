1d2b06978	pacibsp
1d2b0697c	stp x20,x19,[sp, #-0x20]!
1d2b06980	stp x29,x30,[sp, #0x10]
1d2b06984	add x29,sp,#0x10
1d2b06988	bl 0x1d2a9dd20
1d2b0698c	bl 0x1d2b04a58
1d2b06990	str d0,[x19]
1d2b06994	adrp x16,0x1d2b06000
1d2b06998	add x16,x16,#0x9b8
1d2b0699c	mov x17,x19
1d2b069a0	movk x17,#0xf45, LSL #48
1d2b069a4	pacia x16,x17
1d2b069a8	bl 0x1d2a9dd14
1d2b069ac	ldp x29,x30,[sp, #0x10]
1d2b069b0	ldp x20,x19,[sp], #0x20
1d2b069b4	retab
