1d2b05ee4	pacibsp
1d2b05ee8	stp x20,x19,[sp, #-0x20]!
1d2b05eec	stp x29,x30,[sp, #0x10]
1d2b05ef0	add x29,sp,#0x10
1d2b05ef4	bl 0x1d2a9dd20
1d2b05ef8	bl 0x1d2b050b0
1d2b05efc	str d0,[x19]
1d2b05f00	adrp x16,0x1d2b05000
1d2b05f04	add x16,x16,#0xf24
1d2b05f08	mov x17,x19
1d2b05f0c	movk x17,#0xf45, LSL #48
1d2b05f10	pacia x16,x17
1d2b05f14	bl 0x1d2a9dd14
1d2b05f18	ldp x29,x30,[sp, #0x10]
1d2b05f1c	ldp x20,x19,[sp], #0x20
1d2b05f20	retab
