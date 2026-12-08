1d2b0740c	pacibsp
1d2b07410	stp x20,x19,[sp, #-0x20]!
1d2b07414	stp x29,x30,[sp, #0x10]
1d2b07418	add x29,sp,#0x10
1d2b0741c	bl 0x1d2a9dd20
1d2b07420	bl 0x1d2b053c8
1d2b07424	str d0,[x19]
1d2b07428	adrp x16,0x1d2b07000
1d2b0742c	add x16,x16,#0x44c
1d2b07430	mov x17,x19
1d2b07434	movk x17,#0xf45, LSL #48
1d2b07438	pacia x16,x17
1d2b0743c	bl 0x1d2a9dd14
1d2b07440	ldp x29,x30,[sp, #0x10]
1d2b07444	ldp x20,x19,[sp], #0x20
1d2b07448	retab
