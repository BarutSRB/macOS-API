1d2b06ae0	pacibsp
1d2b06ae4	stp x20,x19,[sp, #-0x20]!
1d2b06ae8	stp x29,x30,[sp, #0x10]
1d2b06aec	add x29,sp,#0x10
1d2b06af0	bl 0x1d2a9dd20
1d2b06af4	bl 0x1d2b04f14
1d2b06af8	str d0,[x19]
1d2b06afc	adrp x16,0x1d2b06000
1d2b06b00	add x16,x16,#0xb20
1d2b06b04	mov x17,x19
1d2b06b08	movk x17,#0xf45, LSL #48
1d2b06b0c	pacia x16,x17
1d2b06b10	bl 0x1d2a9dd14
1d2b06b14	ldp x29,x30,[sp, #0x10]
1d2b06b18	ldp x20,x19,[sp], #0x20
1d2b06b1c	retab
