1d2b06cfc	pacibsp
1d2b06d00	stp x20,x19,[sp, #-0x20]!
1d2b06d04	stp x29,x30,[sp, #0x10]
1d2b06d08	add x29,sp,#0x10
1d2b06d0c	bl 0x1d2a9dd20
1d2b06d10	bl 0x1d2b04c74
1d2b06d14	str d0,[x19]
1d2b06d18	adrp x16,0x1d2b06000
1d2b06d1c	add x16,x16,#0xd3c
1d2b06d20	mov x17,x19
1d2b06d24	movk x17,#0xf45, LSL #48
1d2b06d28	pacia x16,x17
1d2b06d2c	bl 0x1d2a9dd14
1d2b06d30	ldp x29,x30,[sp, #0x10]
1d2b06d34	ldp x20,x19,[sp], #0x20
1d2b06d38	retab
