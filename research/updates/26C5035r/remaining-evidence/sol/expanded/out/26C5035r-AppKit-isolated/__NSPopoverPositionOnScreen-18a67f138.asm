18a67f138	cbz x0,0x18a67f480
18a67f13c	pacibsp
18a67f140	sub sp,sp,#0x110
18a67f144	stp d15,d14,[sp, #0x80]
18a67f148	stp d13,d12,[sp, #0x90]
18a67f14c	stp d11,d10,[sp, #0xa0]
18a67f150	stp d9,d8,[sp, #0xb0]
18a67f154	stp x26,x25,[sp, #0xc0]
18a67f158	stp x24,x23,[sp, #0xd0]
18a67f15c	stp x22,x21,[sp, #0xe0]
18a67f160	stp x20,x19,[sp, #0xf0]
18a67f164	stp x29,x30,[sp, #0x100]
18a67f168	add x29,sp,#0x100
18a67f16c	mov x19,x0
18a67f170	adrp x8,0x1eb4ae000
18a67f174	ldrsw x8,[x8, #0x67c]
18a67f178	add x8,x0,x8
18a67f17c	ldrb w8,[x8, #0x1]
18a67f180	tbnz w8,#0x6,0x18a67f454
18a67f184	mov v8.16B,v3.16B
18a67f188	mov v9.16B,v2.16B
18a67f18c	mov v10.16B,v1.16B
18a67f190	mov v11.16B,v0.16B
18a67f194	mov x0,x19
18a67f198	bl 0x190023ae0
18a67f19c	mov x20,x0
18a67f1a0	mov v0.16B,v11.16B
18a67f1a4	mov v1.16B,v10.16B
18a67f1a8	mov v2.16B,v9.16B
18a67f1ac	mov v3.16B,v8.16B
18a67f1b0	bl 0x190104fa0
18a67f1b4	cbz w0,0x18a67f1d0
18a67f1b8	mov x0,x20
18a67f1bc	bl 0x190054710
18a67f1c0	mov v11.16B,v0.16B
18a67f1c4	mov v10.16B,v1.16B
18a67f1c8	mov v9.16B,v2.16B
18a67f1cc	mov v8.16B,v3.16B
18a67f1d0	str d10,[sp, #0x58]
18a67f1d4	adrp x21,0x1eb4ae000
18a67f1d8	ldrsw x8,[x21, #0x69c]
18a67f1dc	add x8,x19,x8
18a67f1e0	ldr x0,[x8]
18a67f1e4	bl 0x19008eb40
18a67f1e8	adrp x8,0x1eb4ae000
18a67f1ec	ldrsw x8,[x8, #0x690]
18a67f1f0	add x8,x19,x8
18a67f1f4	ldr x8,[x8]
18a67f1f8	cmp x0,x8
18a67f1fc	b.ne 0x18a67f278
18a67f200	adrp x8,0x1eb4ae000
18a67f204	ldrsw x8,[x8, #0x6a0]
18a67f208	add x22,x19,x8
18a67f20c	adrp x8,0x1eb4ae000
18a67f210	ldrsw x8,[x8, #0x6ac]
18a67f214	add x23,x19,x8
18a67f218	adrp x8,0x1eb4ae000
18a67f21c	ldrsw x8,[x8, #0x6b0]
18a67f220	add x24,x19,x8
18a67f224	ldrsw x8,[x21, #0x69c]
18a67f228	add x8,x19,x8
18a67f22c	ldr x0,[x8]
18a67f230	bl 0x1900457e0
18a67f234	adrp x8,0x1eb4ae000
18a67f238	ldrsw x8,[x8, #0x6a4]
18a67f23c	add x8,x19,x8
18a67f240	ldr x0,[x8]
18a67f244	ldp d16,d17,[x23]
18a67f248	ldp d18,d19,[x23, #0x10]
18a67f24c	ldp d4,d5,[x24]
18a67f250	ldp d6,d7,[x24, #0x10]
18a67f254	stp d2,d3,[sp, #0x10]
18a67f258	stp d0,d1,[sp]
18a67f25c	mov v0.16B,v16.16B
18a67f260	mov v1.16B,v17.16B
18a67f264	mov v2.16B,v18.16B
18a67f268	mov v3.16B,v19.16B
18a67f26c	bl 0x18b0f357c
18a67f270	stp d0,d1,[x22]
18a67f274	stp d2,d3,[x22, #0x10]
18a67f278	str xzr,[sp, #0x78]
18a67f27c	adrp x8,0x1eb4ae000
18a67f280	ldrsw x8,[x8, #0x684]
18a67f284	add x8,x19,x8
18a67f288	ldp d0,d1,[x8]
18a67f28c	add x2,sp,#0x78
18a67f290	mov x0,x19
18a67f294	bl 0x19000d0c0
18a67f298	mov v12.16B,v0.16B
18a67f29c	mov v13.16B,v1.16B
18a67f2a0	mov v14.16B,v2.16B
18a67f2a4	mov v15.16B,v3.16B
18a67f2a8	adrp x8,0x1e0171000
18a67f2ac	ldr x8,[x8, #0x968]
18a67f2b0	ldr q0,[x8]
18a67f2b4	str q0,[sp, #0x60]
18a67f2b8	ldr x1,[sp, #0x78]
18a67f2bc	add x2,sp,#0x60
18a67f2c0	mov x0,x19
18a67f2c4	mov v0.16B,v12.16B
18a67f2c8	bl 0x18a67feb8
18a67f2cc	mov v0.16B,v9.16B
18a67f2d0	mov v1.16B,v8.16B
18a67f2d4	mov v2.16B,v14.16B
18a67f2d8	mov v3.16B,v15.16B
18a67f2dc	bl 0x190104e20
18a67f2e0	mov x21,x0
18a67f2e4	mov x0,x19
18a67f2e8	bl 0x190023ae0
18a67f2ec	bl 0x1900425a0
18a67f2f0	ldr q2,[sp, #0x60]
18a67f2f4	ldr d10,[sp, #0x68]
18a67f2f8	stp q1,q0,[sp, #0x20]
18a67f2fc	str q2,[sp, #0x40]
18a67f300	mov v3.16B,v10.16B
18a67f304	bl 0x190104e00
18a67f308	mov x23,x0
18a67f30c	mov x0,x19
18a67f310	bl 0x190042570
18a67f314	mov x22,x0
18a67f318	ldr x24,[sp, #0x78]
18a67f31c	cmp x0,x24
18a67f320	b.eq 0x18a67f348
18a67f324	cmn x24,#0x1
18a67f328	b.eq 0x18a67f384
18a67f32c	mov x0,x19
18a67f330	bl 0x190042570
18a67f334	cmn x0,#0x1
18a67f338	cset w25,eq
18a67f33c	orr w8,w25,w23
18a67f340	tbz w8,#0x0,0x18a67f354
18a67f344	b 0x18a67f388
18a67f348	tbz w23,#0x0,0x18a67f354
18a67f34c	mov w25,#0x0
18a67f350	b 0x18a67f388
18a67f354	ldp q0,q1,[sp, #0x20]
18a67f358	mov v1.D[0x1],v0.D[0x0]
18a67f35c	mov x8,#0x7fefffffffffffff
18a67f360	dup v0.2D,x8
18a67f364	fcmeq v1.2D,v1.2D,v0.2D
18a67f368	ldr q2,[sp, #0x40]
18a67f36c	fcmeq v0.2D,v2.2D,v0.2D
18a67f370	uzp1 v0.4S,v0.4S,v1.4S
18a67f374	umaxv s0,v0.4S
18a67f378	fmov w8,s0
18a67f37c	and w25,w8,#0x1
18a67f380	b 0x18a67f388
18a67f384	mov w25,#0x1
18a67f388	mov x0,x20
18a67f38c	mov v0.16B,v12.16B
18a67f390	mov v1.16B,v13.16B
18a67f394	mov v2.16B,v14.16B
18a67f398	mov v3.16B,v15.16B
18a67f39c	mov w2,#0x0
18a67f3a0	bl 0x190077ef0
18a67f3a4	cmp x22,x24
18a67f3a8	b.ne 0x18a67f3b4
18a67f3ac	and w8,w21,w23
18a67f3b0	cbnz w8,0x18a67f3f8
18a67f3b4	eor w21,w21,#0x1
18a67f3b8	ldr x2,[sp, #0x78]
18a67f3bc	mov x0,x19
18a67f3c0	bl 0x190073600
18a67f3c4	mov x0,x19
18a67f3c8	bl 0x190023ae0
18a67f3cc	ldr q0,[sp, #0x40]
18a67f3d0	mov v1.16B,v10.16B
18a67f3d4	bl 0x190073620
18a67f3d8	cmp x22,x24
18a67f3dc	eor w8,w21,#0x1
18a67f3e0	csel w8,wzr,w8,ne
18a67f3e4	tbnz w8,#0x0,0x18a67f3f8
18a67f3e8	mov x0,x20
18a67f3ec	bl 0x190006b40
18a67f3f0	mov w2,#0x0
18a67f3f4	bl 0x190088f90
18a67f3f8	cbz w25,0x18a67f408
18a67f3fc	mov x0,x19
18a67f400	bl 0x190023ae0
18a67f404	bl 0x190039e80
18a67f408	mov v0.16B,v11.16B
18a67f40c	ldr d1,[sp, #0x58]
18a67f410	mov v2.16B,v9.16B
18a67f414	mov v3.16B,v8.16B
18a67f418	mov v4.16B,v12.16B
18a67f41c	mov v5.16B,v13.16B
18a67f420	mov v6.16B,v14.16B
18a67f424	mov v7.16B,v15.16B
18a67f428	bl 0x190104e10
18a67f42c	tbnz w0,#0x0,0x18a67f44c
18a67f430	mov x0,x19
18a67f434	bl 0x190044fe0
18a67f438	cmp x0,#0x2
18a67f43c	b.ne 0x18a67f44c
18a67f440	mov w8,#0x1
18a67f444	adrp x9,0x1eb50d000
18a67f448	strb w8,[x9, #0x638]
18a67f44c	mov x0,x20
18a67f450	bl 0x18b0dfadc
18a67f454	ldp x29,x30,[sp, #0x100]
18a67f458	ldp x20,x19,[sp, #0xf0]
18a67f45c	ldp x22,x21,[sp, #0xe0]
18a67f460	ldp x24,x23,[sp, #0xd0]
18a67f464	ldp x26,x25,[sp, #0xc0]
18a67f468	ldp d9,d8,[sp, #0xb0]
18a67f46c	ldp d11,d10,[sp, #0xa0]
18a67f470	ldp d13,d12,[sp, #0x90]
18a67f474	ldp d15,d14,[sp, #0x80]
18a67f478	add sp,sp,#0x110
18a67f47c	autibsp
18a67f480	ret
