1d30f805c	pacibsp
1d30f8060	stp x28,x27,[sp, #-0x60]!
1d30f8064	stp x26,x25,[sp, #0x10]
1d30f8068	stp x24,x23,[sp, #0x20]
1d30f806c	stp x22,x21,[sp, #0x30]
1d30f8070	stp x20,x19,[sp, #0x40]
1d30f8074	stp x29,x30,[sp, #0x50]
1d30f8078	add x29,sp,#0x50
1d30f807c	sub sp,sp,#0xc0
1d30f8080	mov x25,x0
1d30f8084	mov x0,#0x0
1d30f8088	bl 0x1d8100b40
1d30f808c	mov x22,x0
1d30f8090	bl 0x1d30eca84
1d30f8094	movk x17,#0x2e3f, LSL #48
1d30f8098	autda x16,x17
1d30f809c	mov x17,x16
1d30f80a0	xpacd x17
1d30f80a4	cmp x16,x17
1d30f80a8	b.eq 0x1d30f80b0
1d30f80ac	brk #0xc472
1d30f80b0	mov x23,x16
1d30f80b4	mov x16,x8
1d30f80b8	mov x17,x9
1d30f80bc	movk x17,#0x2e3f, LSL #48
1d30f80c0	autda x16,x17
1d30f80c4	ldr x8,[x16, #0x40]
1d30f80c8	mov x9,x8
1d30f80cc	adrp x17,0x1e2111000
1d30f80d0	add x17,x17,#0x118
1d30f80d4	ldr x16,[x17]
1d30f80d8	blraa x16,x17
1d30f80dc	mov x9,sp
1d30f80e0	add x8,x8,#0xf
1d30f80e4	and x8,x8,#-0x10
1d30f80e8	sub x28,x9,x8
1d30f80ec	mov sp,x28
1d30f80f0	adrp x0,0x1ed255000
1d30f80f4	add x0,x0,#0xc60
1d30f80f8	adrp x1,0x1d3201000
1d30f80fc	add x1,x1,#0xe00
1d30f8100	bl 0x1d30ebb40
1d30f8104	ldr x16,[x0, #-0x8]!
1d30f8108	mov x17,x0
1d30f810c	movk x17,#0x2e3f, LSL #48
1d30f8110	autda x16,x17
1d30f8114	ldr x9,[x16, #0x40]
1d30f8118	add x8,x9,#0xf
1d30f811c	and x8,x8,#-0x10
1d30f8120	adrp x17,0x1e2111000
1d30f8124	add x17,x17,#0x118
1d30f8128	ldr x16,[x17]
1d30f812c	blraa x16,x17
1d30f8130	mov x9,sp
1d30f8134	sub x21,x9,x8
1d30f8138	mov sp,x21
1d30f813c	adrp x0,0x1ed255000
1d30f8140	add x0,x0,#0xc68
1d30f8144	adrp x1,0x1d3203000
1d30f8148	add x1,x1,#0x2d0
1d30f814c	bl 0x1d30ebb40
1d30f8150	mov x26,x0
1d30f8154	bl 0x1d30eca84
1d30f8158	movk x17,#0x2e3f, LSL #48
1d30f815c	autda x16,x17
1d30f8160	mov x17,x16
1d30f8164	xpacd x17
1d30f8168	cmp x16,x17
1d30f816c	b.eq 0x1d30f8174
1d30f8170	brk #0xc472
1d30f8174	mov x27,x16
1d30f8178	mov x16,x8
1d30f817c	mov x17,x9
1d30f8180	movk x17,#0x2e3f, LSL #48
1d30f8184	autda x16,x17
1d30f8188	ldr x9,[x16, #0x40]
1d30f818c	add x8,x9,#0xf
1d30f8190	and x8,x8,#-0x10
1d30f8194	adrp x17,0x1e2111000
1d30f8198	add x17,x17,#0x118
1d30f819c	ldr x16,[x17]
1d30f81a0	blraa x16,x17
1d30f81a4	mov x9,sp
1d30f81a8	sub x24,x9,x8
1d30f81ac	mov sp,x24
1d30f81b0	ldr x19,[x25, #0x8]
1d30f81b4	ldr q0,[x25]
1d30f81b8	stur q0,[x29, #-0xf0]
1d30f81bc	ldr w25,[x25, #0x10]
1d30f81c0	ldp q1,q0,[x20]
1d30f81c4	stp q1,q0,[x29, #-0xa0]
1d30f81c8	ldr q0,[x20, #0x20]
1d30f81cc	stur q0,[x29, #-0x80]
1d30f81d0	ldur q0,[x20, #0x29]
1d30f81d4	stur q0,[x29, #-0x77]
1d30f81d8	ldurb w8,[x29, #-0x90]
1d30f81dc	cbz w8,0x1d30f8260
1d30f81e0	cmp w8,#0x1
1d30f81e4	b.ne 0x1d30f82ec
1d30f81e8	adrp x0,0x1ed255000
1d30f81ec	add x0,x0,#0xc70
1d30f81f0	adrp x1,0x1d3201000
1d30f81f4	add x1,x1,#0xe10
1d30f81f8	bl 0x1d30ebb40
1d30f81fc	mov x21,x0
1d30f8200	mov w8,#0x1
1d30f8204	sturb w8,[x29, #-0xe0]
1d30f8208	bl 0x1d30eca64
1d30f820c	mov x8,x28
1d30f8210	bl 0x1d30f9994
1d30f8214	ldur q0,[x29, #-0xf0]
1d30f8218	fmov x20,d0
1d30f821c	adrp x0,0x1e8330000
1d30f8220	add x0,x0,#0x6d0
1d30f8224	bl 0x1d30ecbd0
1d30f8228	bl 0x1d80ea210
1d30f822c	bl 0x1d30ecbbc
1d30f8230	str w25,[x0, #0x20]
1d30f8234	bl 0x1d30eca98
1d30f8238	sub x0,x29,#0xa0
1d30f823c	sub x1,x29,#0xe0
1d30f8240	bl 0x1d30fad9c
1d30f8244	adrp x16,0x1d30fa000
1d30f8248	add x16,x16,#0xd8c
1d30f824c	mov x17,#0x18ca
1d30f8250	pacia x16,x17
1d30f8254	mov x3,x16
1d30f8258	mov x0,x28
1d30f825c	b 0x1d30f82d8
1d30f8260	adrp x0,0x1ed255000
1d30f8264	add x0,x0,#0xc98
1d30f8268	adrp x1,0x1d3203000
1d30f826c	add x1,x1,#0x2f0
1d30f8270	bl 0x1d30ebb40
1d30f8274	mov x21,x0
1d30f8278	sturb wzr,[x29, #-0xe0]
1d30f827c	bl 0x1d30eca64
1d30f8280	mov x8,x24
1d30f8284	bl 0x1d30f9278
1d30f8288	ldur q0,[x29, #-0xf0]
1d30f828c	fmov x20,d0
1d30f8290	adrp x0,0x1e8330000
1d30f8294	add x0,x0,#0x720
1d30f8298	bl 0x1d30ecbd0
1d30f829c	bl 0x1d80ea210
1d30f82a0	mov x22,x0
1d30f82a4	ldur q0,[x29, #-0xf0]
1d30f82a8	str q0,[x0, #0x10]
1d30f82ac	str w25,[x0, #0x20]
1d30f82b0	bl 0x1d30eca98
1d30f82b4	sub x0,x29,#0xa0
1d30f82b8	sub x1,x29,#0xe0
1d30f82bc	bl 0x1d30fad9c
1d30f82c0	adrp x16,0x1d30fa000
1d30f82c4	add x16,x16,#0xde4
1d30f82c8	mov x17,#0x18ca
1d30f82cc	pacia x16,x17
1d30f82d0	mov x3,x16
1d30f82d4	mov x0,x24
1d30f82d8	mov x1,x20
1d30f82dc	mov x2,x19
1d30f82e0	mov x4,x22
1d30f82e4	mov x20,x21
1d30f82e8	b 0x1d30f84b8
1d30f82ec	adrp x0,0x1ed255000
1d30f82f0	add x0,x0,#0xc78
1d30f82f4	adrp x1,0x1d3203000
1d30f82f8	add x1,x1,#0x2e0
1d30f82fc	bl 0x1d30ebb40
1d30f8300	stur x0,[x29, #-0xf8]
1d30f8304	stur w25,[x29, #-0xfc]
1d30f8308	mov w25,#0x2
1d30f830c	sturb w25,[x29, #-0xe0]
1d30f8310	bl 0x1d30eca64
1d30f8314	mov x8,x28
1d30f8318	bl 0x1d30f9994
1d30f831c	sturb w25,[x29, #-0xe0]
1d30f8320	bl 0x1d30eca64
1d30f8324	mov x8,x24
1d30f8328	bl 0x1d30f9278
1d30f832c	adrp x0,0x1ed255000
1d30f8330	add x0,x0,#0xc80
1d30f8334	adrp x16,0x1e019d000
1d30f8338	ldr x16,[x16, #0xdb0]
1d30f833c	mov x17,#0x371c
1d30f8340	pacia x16,x17
1d30f8344	mov x1,x16
1d30f8348	adrp x16,0x1e019d000
1d30f834c	ldr x16,[x16, #0xda8]
1d30f8350	mov x17,#0xc6eb
1d30f8354	pacda x16,x17
1d30f8358	mov x2,x16
1d30f835c	bl 0x1d30fadfc
1d30f8360	sub x8,x29,#0x8
1d30f8364	stur x0,[x8, #-0x100]
1d30f8368	adrp x0,0x1ed255000
1d30f836c	add x0,x0,#0xc88
1d30f8370	adrp x1,0x1d3201000
1d30f8374	add x1,x1,#0xe20
1d30f8378	bl 0x1d30ec3c0
1d30f837c	mov x25,x0
1d30f8380	mov w0,#0xff
1d30f8384	bl 0x1d81008c0
1d30f8388	mov x20,x0
1d30f838c	adrp x0,0x1ed255000
1d30f8390	add x0,x0,#0xc90
1d30f8394	adrp x16,0x1e019d000
1d30f8398	ldr x16,[x16, #0xcb8]
1d30f839c	mov x17,#0x371c
1d30f83a0	pacia x16,x17
1d30f83a4	mov x1,x16
1d30f83a8	adrp x16,0x1e019d000
1d30f83ac	ldr x16,[x16, #0xcb0]
1d30f83b0	mov x17,#0xc6eb
1d30f83b4	pacda x16,x17
1d30f83b8	mov x2,x16
1d30f83bc	bl 0x1d30fadfc
1d30f83c0	stp x20,x0,[x29, #-0xe0]
1d30f83c4	adrp x16,0x1e019d000
1d30f83c8	ldr x16,[x16, #0xba0]
1d30f83cc	mov x17,#0xbdd1
1d30f83d0	pacda x16,x17
1d30f83d4	mov x1,x16
1d30f83d8	sub x0,x29,#0xe0
1d30f83dc	mov w2,#0x1
1d30f83e0	bl 0x1d80f7710
1d30f83e4	stp x25,x0,[x29, #-0xe0]
1d30f83e8	adrp x16,0x1e019d000
1d30f83ec	ldr x16,[x16, #0xba8]
1d30f83f0	mov x17,#0xbdd1
1d30f83f4	pacda x16,x17
1d30f83f8	mov x1,x16
1d30f83fc	sub x0,x29,#0xe0
1d30f8400	mov w2,#0x1
1d30f8404	bl 0x1d80f7710
1d30f8408	mov x5,x0
1d30f840c	mov x8,x21
1d30f8410	mov x0,x28
1d30f8414	mov x1,x24
1d30f8418	mov x2,x22
1d30f841c	mov x3,x26
1d30f8420	sub x9,x29,#0x8
1d30f8424	ldur x4,[x9, #-0x100]
1d30f8428	bl 0x1d8100be0
1d30f842c	ldr x8,[x27, #0x8]!
1d30f8430	mov x0,x24
1d30f8434	mov x1,x26
1d30f8438	mov x17,x27
1d30f843c	movk x17,#0x4f8, LSL #48
1d30f8440	blraa x8,x17
1d30f8444	ldr x8,[x23, #0x8]!
1d30f8448	mov x0,x28
1d30f844c	mov x1,x22
1d30f8450	mov x17,x23
1d30f8454	movk x17,#0x4f8, LSL #48
1d30f8458	blraa x8,x17
1d30f845c	ldur q0,[x29, #-0xf0]
1d30f8460	fmov x20,d0
1d30f8464	adrp x0,0x1e8330000
1d30f8468	add x0,x0,#0x6f8
1d30f846c	bl 0x1d30ecbd0
1d30f8470	bl 0x1d80ea210
1d30f8474	bl 0x1d30ecbbc
1d30f8478	ldur w8,[x29, #-0xfc]
1d30f847c	str w8,[x0, #0x20]
1d30f8480	bl 0x1d30eca98
1d30f8484	sub x0,x29,#0xa0
1d30f8488	sub x1,x29,#0xe0
1d30f848c	bl 0x1d30fad9c
1d30f8490	adrp x16,0x1d30fa000
1d30f8494	add x16,x16,#0xdd4
1d30f8498	mov x17,#0x18ca
1d30f849c	pacia x16,x17
1d30f84a0	mov x3,x16
1d30f84a4	mov x0,x21
1d30f84a8	mov x1,x20
1d30f84ac	mov x2,x19
1d30f84b0	mov x4,x22
1d30f84b4	ldur x20,[x29, #-0xf8]
1d30f84b8	bl 0x1d8100830
1d30f84bc	sub sp,x29,#0x50
1d30f84c0	ldp x29,x30,[sp, #0x50]
1d30f84c4	ldp x20,x19,[sp, #0x40]
1d30f84c8	ldp x22,x21,[sp, #0x30]
1d30f84cc	ldp x24,x23,[sp, #0x20]
1d30f84d0	ldp x26,x25,[sp, #0x10]
1d30f84d4	ldp x28,x27,[sp], #0x60
1d30f84d8	retab
