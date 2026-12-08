1d2b06488	pacibsp
1d2b0648c	stp x20,x19,[sp, #-0x20]!
1d2b06490	stp x29,x30,[sp, #0x10]
1d2b06494	add x29,sp,#0x10
1d2b06498	bl 0x1d2a9dd20
1d2b0649c	bl 0x1d2b046a4
1d2b064a0	str d0,[x19]
1d2b064a4	adrp x16,0x1d2b06000
1d2b064a8	add x16,x16,#0x4c8
1d2b064ac	mov x17,x19
1d2b064b0	movk x17,#0xf45, LSL #48
1d2b064b4	pacia x16,x17
1d2b064b8	bl 0x1d2a9dd14
1d2b064bc	ldp x29,x30,[sp, #0x10]
1d2b064c0	ldp x20,x19,[sp], #0x20
1d2b064c4	retab
