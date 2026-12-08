1d310539c	pacibsp
1d31053a0	stp x20,x19,[sp, #-0x20]!
1d31053a4	stp x29,x30,[sp, #0x10]
1d31053a8	add x29,sp,#0x10
1d31053ac	mov x8,x0
1d31053b0	ldrb w0,[x20]
1d31053b4	mov x20,x8
1d31053b8	bl 0x1d80ebc40
1d31053bc	ldp x29,x30,[sp, #0x10]
1d31053c0	ldp x20,x19,[sp], #0x20
1d31053c4	retab
