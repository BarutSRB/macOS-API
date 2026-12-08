1d2b07fd8	pacibsp
1d2b07fdc	stp x20,x19,[sp, #-0x20]!
1d2b07fe0	stp x29,x30,[sp, #0x10]
1d2b07fe4	add x29,sp,#0x10
1d2b07fe8	bl 0x1d2a9dd20
1d2b07fec	bl 0x1d2b05cc0
1d2b07ff0	str d0,[x19]
1d2b07ff4	adrp x16,0x1d2b08000
1d2b07ff8	add x16,x16,#0x18
1d2b07ffc	mov x17,x19
1d2b08000	movk x17,#0xf45, LSL #48
1d2b08004	pacia x16,x17
1d2b08008	bl 0x1d2a9dd14
1d2b0800c	ldp x29,x30,[sp, #0x10]
1d2b08010	ldp x20,x19,[sp], #0x20
1d2b08014	retab
