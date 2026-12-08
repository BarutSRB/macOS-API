1d2b0631c	pacibsp
1d2b06320	stp x20,x19,[sp, #-0x20]!
1d2b06324	stp x29,x30,[sp, #0x10]
1d2b06328	add x29,sp,#0x10
1d2b0632c	bl 0x1d2a9dd20
1d2b06330	bl 0x1d2b0459c
1d2b06334	str d0,[x19]
1d2b06338	adrp x16,0x1d2b06000
1d2b0633c	add x16,x16,#0x35c
1d2b06340	mov x17,x19
1d2b06344	movk x17,#0xf45, LSL #48
1d2b06348	pacia x16,x17
1d2b0634c	bl 0x1d2a9dd14
1d2b06350	ldp x29,x30,[sp, #0x10]
1d2b06354	ldp x20,x19,[sp], #0x20
1d2b06358	retab
