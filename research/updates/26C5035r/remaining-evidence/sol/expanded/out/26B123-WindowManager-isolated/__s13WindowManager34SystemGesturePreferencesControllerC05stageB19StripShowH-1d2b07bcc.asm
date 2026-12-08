1d2b07bcc	pacibsp
1d2b07bd0	stp x20,x19,[sp, #-0x20]!
1d2b07bd4	stp x29,x30,[sp, #0x10]
1d2b07bd8	add x29,sp,#0x10
1d2b07bdc	bl 0x1d2a9dd20
1d2b07be0	bl 0x1d2b05a20
1d2b07be4	str d0,[x19]
1d2b07be8	adrp x16,0x1d2b07000
1d2b07bec	add x16,x16,#0xc0c
1d2b07bf0	mov x17,x19
1d2b07bf4	movk x17,#0xf45, LSL #48
1d2b07bf8	pacia x16,x17
1d2b07bfc	bl 0x1d2a9dd14
1d2b07c00	ldp x29,x30,[sp, #0x10]
1d2b07c04	ldp x20,x19,[sp], #0x20
1d2b07c08	retab
