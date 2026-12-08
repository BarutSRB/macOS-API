1d2b0653c	pacibsp
1d2b06540	stp x20,x19,[sp, #-0x20]!
1d2b06544	stp x29,x30,[sp, #0x10]
1d2b06548	add x29,sp,#0x10
1d2b0654c	bl 0x1d2a9dd20
1d2b06550	bl 0x1d2b048c0
1d2b06554	str d0,[x19]
1d2b06558	adrp x16,0x1d2b06000
1d2b0655c	add x16,x16,#0x57c
1d2b06560	mov x17,x19
1d2b06564	movk x17,#0xf45, LSL #48
1d2b06568	pacia x16,x17
1d2b0656c	bl 0x1d2a9dd14
1d2b06570	ldp x29,x30,[sp, #0x10]
1d2b06574	ldp x20,x19,[sp], #0x20
1d2b06578	retab
