1d30f7470	pacibsp
1d30f7474	stp x20,x19,[sp, #-0x20]!
1d30f7478	stp x29,x30,[sp, #0x10]
1d30f747c	add x29,sp,#0x10
1d30f7480	mov x8,x0
1d30f7484	ldrb w0,[x20]
1d30f7488	mov x20,x8
1d30f748c	bl 0x1d80ebc40
1d30f7490	ldp x29,x30,[sp, #0x10]
1d30f7494	ldp x20,x19,[sp], #0x20
1d30f7498	retab
