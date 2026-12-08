1d2b06fd0	pacibsp
1d2b06fd4	stp x20,x19,[sp, #-0x20]!
1d2b06fd8	stp x29,x30,[sp, #0x10]
1d2b06fdc	add x29,sp,#0x10
1d2b06fe0	bl 0x1d2a9dd20
1d2b06fe4	bl 0x1d2b05028
1d2b06fe8	str d0,[x19]
1d2b06fec	adrp x16,0x1d2b07000
1d2b06ff0	add x16,x16,#0x10
1d2b06ff4	mov x17,x19
1d2b06ff8	movk x17,#0xf45, LSL #48
1d2b06ffc	pacia x16,x17
1d2b07000	bl 0x1d2a9dd14
1d2b07004	ldp x29,x30,[sp, #0x10]
1d2b07008	ldp x20,x19,[sp], #0x20
1d2b0700c	retab
