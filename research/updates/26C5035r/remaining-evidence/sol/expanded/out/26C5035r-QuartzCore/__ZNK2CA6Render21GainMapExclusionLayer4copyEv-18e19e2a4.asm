18e19e2a4	pacibsp
18e19e2a8	stp x22,x21,[sp, #-0x30]!
18e19e2ac	stp x20,x19,[sp, #0x10]
18e19e2b0	stp x29,x30,[sp, #0x20]
18e19e2b4	add x29,sp,#0x20
18e19e2b8	mov x20,x0
18e19e2bc	mov x19,x8
18e19e2c0	adrp x8,0x1ed9f8000
18e19e2c4	ldr x8,[x8, #0x1a0]
18e19e2c8	cmn x8,#0x1
18e19e2cc	b.ne 0x18e19e358
18e19e2d0	adrp x8,0x1ed9f8000
18e19e2d4	ldr x0,[x8, #0x648]
18e19e2d8	mov w21,#0x1
18e19e2dc	mov w1,#0x1
18e19e2e0	mov w2,#0x20
18e19e2e4	mov w3,#0x3011
18e19e2e8	movk w3,#0xdeec, LSL #16
18e19e2ec	bl 0x19011ab10
18e19e2f0	cbz x0,0x18e19e344
18e19e2f4	str w21,[x0, #0x8]
18e19e2f8	mov w8,#0x15
18e19e2fc	str w8,[x0, #0xc]
18e19e300	adrp x8,0x1ed9f3000
18e19e304	ldr w9,[x8, #0x35c]
18e19e308	add w9,w9,#0x1
18e19e30c	str w9,[x8, #0x35c]
18e19e310	adrp x16,0x1e2cf9000
18e19e314	add x16,x16,#0x7c8
18e19e318	add x16,x16,#0x10
18e19e31c	mov x17,x0
18e19e320	movk x17,#0x660e, LSL #48
18e19e324	pacda x16,x17
18e19e328	str x16,[x0]
18e19e32c	ldrb w8,[x20, #0x10]
18e19e330	strb w8,[x0, #0x10]
18e19e334	ldr s0,[x20, #0x14]
18e19e338	str s0,[x0, #0x14]
18e19e33c	ldr w8,[x20, #0x18]
18e19e340	str w8,[x0, #0x18]
18e19e344	str x0,[x19]
18e19e348	ldp x29,x30,[sp, #0x20]
18e19e34c	ldp x20,x19,[sp, #0x10]
18e19e350	ldp x22,x21,[sp], #0x30
18e19e354	retab
18e19e358	adrp x0,0x1ed9f8000
18e19e35c	add x0,x0,#0x1a0
18e19e360	adrp x16,0x18de26000
18e19e364	add x16,x16,#0x2bc
18e19e368	paciza x16
18e19e36c	mov x2,x16
18e19e370	mov x1,#0x0
18e19e374	bl 0x19010b900
18e19e378	b 0x18e19e2d0
