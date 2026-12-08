18e19e724	pacibsp
18e19e728	stp x20,x19,[sp, #-0x20]!
18e19e72c	stp x29,x30,[sp, #0x10]
18e19e730	add x29,sp,#0x10
18e19e734	mov x19,x0
18e19e738	adrp x8,0x1ed9f3000
18e19e73c	ldr w9,[x8, #0x358]
18e19e740	sub w9,w9,#0x1
18e19e744	str w9,[x8, #0x358]
18e19e748	adrp x16,0x1e2cef000
18e19e74c	add x16,x16,#0x98
18e19e750	add x16,x16,#0x10
18e19e754	mov x17,x0
18e19e758	movk x17,#0x660e, LSL #48
18e19e75c	pacda x16,x17
18e19e760	str x16,[x0]
18e19e764	ldr w8,[x0, #0xc]
18e19e768	tbz w8,#0x1f,0x18e19e774
18e19e76c	mov x0,x19
18e19e770	bl 0x18de9e844
18e19e774	mov x0,x19
18e19e778	ldp x29,x30,[sp, #0x10]
18e19e77c	ldp x20,x19,[sp], #0x20
18e19e780	retab
