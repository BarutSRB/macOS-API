18e19e830	pacibsp
18e19e834	stp x22,x21,[sp, #-0x30]!
18e19e838	stp x20,x19,[sp, #0x10]
18e19e83c	stp x29,x30,[sp, #0x20]
18e19e840	add x29,sp,#0x20
18e19e844	mov x20,x0
18e19e848	mov x19,x8
18e19e84c	adrp x8,0x1ed9f8000
18e19e850	ldr x8,[x8, #0x1a0]
18e19e854	cmn x8,#0x1
18e19e858	b.ne 0x18e19e8f0
18e19e85c	adrp x8,0x1ed9f8000
18e19e860	ldr x0,[x8, #0x648]
18e19e864	mov w21,#0x1
18e19e868	mov w1,#0x1
18e19e86c	mov w2,#0x18
18e19e870	mov w3,#0x3011
18e19e874	movk w3,#0xdeec, LSL #16
18e19e878	bl 0x19011ab10
18e19e87c	cbz x0,0x18e19e8dc
18e19e880	str w21,[x0, #0x8]
18e19e884	mov w8,#0x14
18e19e888	str w8,[x0, #0xc]
18e19e88c	adrp x9,0x1ed9f3000
18e19e890	ldr w10,[x9, #0x358]
18e19e894	add w10,w10,#0x1
18e19e898	str w10,[x9, #0x358]
18e19e89c	adrp x16,0x1e2cf9000
18e19e8a0	add x16,x16,#0x6b8
18e19e8a4	add x16,x16,#0x10
18e19e8a8	mov x17,x0
18e19e8ac	movk x17,#0x660e, LSL #48
18e19e8b0	pacda x16,x17
18e19e8b4	str x16,[x0]
18e19e8b8	mov w9,#0x3f800000
18e19e8bc	str w9,[x0, #0x14]
18e19e8c0	ldrb w9,[x20, #0x10]
18e19e8c4	strb w9,[x0, #0x10]
18e19e8c8	ldr w9,[x20, #0xc]
18e19e8cc	bfxil w9,w8,#0x0,#0x8
18e19e8d0	str w9,[x0, #0xc]
18e19e8d4	ldr s0,[x20, #0x14]
18e19e8d8	str s0,[x0, #0x14]
18e19e8dc	str x0,[x19]
18e19e8e0	ldp x29,x30,[sp, #0x20]
18e19e8e4	ldp x20,x19,[sp, #0x10]
18e19e8e8	ldp x22,x21,[sp], #0x30
18e19e8ec	retab
18e19e8f0	adrp x0,0x1ed9f8000
18e19e8f4	add x0,x0,#0x1a0
18e19e8f8	adrp x16,0x18de26000
18e19e8fc	add x16,x16,#0x2bc
18e19e900	paciza x16
18e19e904	mov x2,x16
18e19e908	mov x1,#0x0
18e19e90c	bl 0x19010b900
18e19e910	b 0x18e19e85c
