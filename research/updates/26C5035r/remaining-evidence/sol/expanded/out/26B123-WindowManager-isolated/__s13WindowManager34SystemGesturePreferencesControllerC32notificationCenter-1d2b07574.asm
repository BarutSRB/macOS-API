1d2b07574	pacibsp
1d2b07578	stp x20,x19,[sp, #-0x20]!
1d2b0757c	stp x29,x30,[sp, #0x10]
1d2b07580	add x29,sp,#0x10
1d2b07584	bl 0x1d2a9dd20
1d2b07588	bl 0x1d2b054dc
1d2b0758c	str d0,[x19]
1d2b07590	adrp x16,0x1d2b07000
1d2b07594	add x16,x16,#0x5b4
1d2b07598	mov x17,x19
1d2b0759c	movk x17,#0xf45, LSL #48
1d2b075a0	pacia x16,x17
1d2b075a4	bl 0x1d2a9dd14
1d2b075a8	ldp x29,x30,[sp, #0x10]
1d2b075ac	ldp x20,x19,[sp], #0x20
1d2b075b0	retab
