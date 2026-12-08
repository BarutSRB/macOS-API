1d2b07084	pacibsp
1d2b07088	stp x20,x19,[sp, #-0x20]!
1d2b0708c	stp x29,x30,[sp, #0x10]
1d2b07090	add x29,sp,#0x10
1d2b07094	bl 0x1d2a9dd20
1d2b07098	bl 0x1d2b05344
1d2b0709c	str d0,[x19]
1d2b070a0	adrp x16,0x1d2b07000
1d2b070a4	add x16,x16,#0xc4
1d2b070a8	mov x17,x19
1d2b070ac	movk x17,#0xf45, LSL #48
1d2b070b0	pacia x16,x17
1d2b070b4	bl 0x1d2a9dd14
1d2b070b8	ldp x29,x30,[sp, #0x10]
1d2b070bc	ldp x20,x19,[sp], #0x20
1d2b070c0	retab
