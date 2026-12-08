18e19e93c	pacibsp
18e19e940	stp x20,x19,[sp, #-0x20]!
18e19e944	stp x29,x30,[sp, #0x10]
18e19e948	add x29,sp,#0x10
18e19e94c	mov x19,x0
18e19e950	adrp x8,0x1ed9f3000
18e19e954	ldr w9,[x8, #0x35c]
18e19e958	sub w9,w9,#0x1
18e19e95c	str w9,[x8, #0x35c]
18e19e960	adrp x16,0x1e2cef000
18e19e964	add x16,x16,#0x98
18e19e968	add x16,x16,#0x10
18e19e96c	mov x17,x0
18e19e970	movk x17,#0x660e, LSL #48
18e19e974	pacda x16,x17
18e19e978	str x16,[x0]
18e19e97c	ldr w8,[x0, #0xc]
18e19e980	tbz w8,#0x1f,0x18e19e98c
18e19e984	mov x0,x19
18e19e988	bl 0x18de9e844
18e19e98c	mov x0,x19
18e19e990	ldp x29,x30,[sp, #0x10]
18e19e994	ldp x20,x19,[sp], #0x20
18e19e998	retab
