18e1f4f74	pacibsp
18e1f4f78	stp d15,d14,[sp, #-0xa0]!
18e1f4f7c	stp d13,d12,[sp, #0x10]
18e1f4f80	stp d11,d10,[sp, #0x20]
18e1f4f84	stp d9,d8,[sp, #0x30]
18e1f4f88	stp x28,x27,[sp, #0x40]
18e1f4f8c	stp x26,x25,[sp, #0x50]
18e1f4f90	stp x24,x23,[sp, #0x60]
18e1f4f94	stp x22,x21,[sp, #0x70]
18e1f4f98	stp x20,x19,[sp, #0x80]
18e1f4f9c	stp x29,x30,[sp, #0x90]
18e1f4fa0	add x29,sp,#0x90
18e1f4fa4	sub sp,sp,#0x950
18e1f4fa8	mov x22,x1
18e1f4fac	adrp x8,0x1e01cb000
18e1f4fb0	ldr x8,[x8, #0xd68]
18e1f4fb4	ldr x8,[x8]
18e1f4fb8	stur x8,[x29, #-0xa8]
18e1f4fbc	adrp x19,0x1eb690000
18e1f4fc0	ldr x8,[x19, #0x9b8]
18e1f4fc4	cmn x8,#0x1
18e1f4fc8	str x0,[sp, #0x78]
18e1f4fcc	b.ne 0x18e1f52b0
18e1f4fd0	mov x9,x0
18e1f4fd4	adrp x20,0x1eb690000
18e1f4fd8	ldrb w8,[x20, #0x9c0]
18e1f4fdc	cmp w8,#0x1
18e1f4fe0	b.ne 0x18e1f9bb4
18e1f4fe4	ldr x24,[x22, #0x530]
18e1f4fe8	adrp x28,0x1ed9f8000
18e1f4fec	ldrb w8,[x28, #0x627]
18e1f4ff0	cmp w8,#0x1
18e1f4ff4	str x22,[sp, #0x90]
18e1f4ff8	b.eq 0x18e1f52cc
18e1f4ffc	ldr x27,[x9, #0x6538]
18e1f5000	adrp x8,0x1eb68e000
18e1f5004	ldr x8,[x8, #0x288]
18e1f5008	cmn x8,#0x1
18e1f500c	b.ne 0x18e1f54f0
18e1f5010	adrp x8,0x1eb690000
18e1f5014	ldrb w8,[x8, #0xb30]
18e1f5018	cmp w8,#0x1
18e1f501c	b.ne 0x18e1f5048
18e1f5020	ldr x8,[x19, #0x9b8]
18e1f5024	cmn x8,#0x1
18e1f5028	b.ne 0x18e1f9d90
18e1f502c	ldrb w8,[x20, #0x9c0]
18e1f5030	cmp w8,#0x1
18e1f5034	b.ne 0x18e1f5048
18e1f5038	ldr x8,[x9, #0x6538]
18e1f503c	cbz x8,0x18e1f51e8
18e1f5040	ldrb w20,[x8, #0x1d1]
18e1f5044	b 0x18e1f504c
18e1f5048	mov w20,#0x0
18e1f504c	add x0,sp,#0x200
18e1f5050	mov w1,#0x700
18e1f5054	bl 0x1900f5c30
18e1f5058	adrp x19,0x1ed9f8000
18e1f505c	ldrb w8,[x19, #0x598]
18e1f5060	mov w0,#0x1
18e1f5064	cbz x24,0x18e1f509c
18e1f5068	ldr x14,[sp, #0x78]
18e1f506c	tbnz w8,#0x0,0x18e1f50a0
18e1f5070	ldr x16,[x14]
18e1f5074	mov x17,x14
18e1f5078	movk x17,#0x27e3, LSL #48
18e1f507c	autda x16,x17
18e1f5080	ldr x8,[x16, #0x68]!
18e1f5084	mov x0,x14
18e1f5088	movk x16,#0xa738, LSL #48
18e1f508c	blraa x8,x16
18e1f5090	ldr x14,[sp, #0x78]
18e1f5094	ldrb w8,[x19, #0x598]
18e1f5098	b 0x18e1f50a0
18e1f509c	ldr x14,[sp, #0x78]
18e1f50a0	add x23,x14,#0x6, LSL #12
18e1f50a4	tbnz w8,#0x0,0x18e1f550c
18e1f50a8	adrp x8,0x1ed9f8000
18e1f50ac	ldrb w8,[x8, #0x597]
18e1f50b0	tbnz w8,#0x0,0x18e1f550c
18e1f50b4	cbz w0,0x18e1f5514
18e1f50b8	ldrb w19,[x22, #0x540]
18e1f50bc	and w8,w19,#0x2
18e1f50c0	orr w8,w20,w8, LSR #0x1
18e1f50c4	tbz w8,#0x0,0x18e1f5178
18e1f50c8	ldr w9,[x23, #0xf18]
18e1f50cc	cmp x9,#0x0
18e1f50d0	cset w8,eq
18e1f50d4	and w8,w20,w8
18e1f50d8	cmp w8,#0x1
18e1f50dc	b.ne 0x18e1f51a0
18e1f50e0	ldr x8,[x22, #0x518]
18e1f50e4	ldr x9,[x22, #0x520]
18e1f50e8	cmp x8,x9
18e1f50ec	b.eq 0x18e1f5158
18e1f50f0	adrp x8,0x1eb68e000
18e1f50f4	ldr x8,[x8, #0x248]
18e1f50f8	cmn x8,#0x1
18e1f50fc	b.ne 0x18e1fa098
18e1f5100	adrp x8,0x1eb68e000
18e1f5104	ldr x21,[x8, #0x250]
18e1f5108	mov x0,x21
18e1f510c	mov w1,#0x0
18e1f5110	bl 0x1900f60c0
18e1f5114	ldr x14,[sp, #0x78]
18e1f5118	cbz w0,0x18e1f5158
18e1f511c	ldr w8,[x23, #0xef8]
18e1f5120	adrp x9,0x18e25d000
18e1f5124	ldr d0,[x9, #0xa20]
18e1f5128	str s0,[sp, #0x140]
18e1f512c	str w8,[sp, #0x144]
18e1f5130	adrp x0,0x18de24000
18e1f5134	add x0,x0,#0x0
18e1f5138	adrp x3,0x18e2a7000
18e1f513c	add x3,x3,#0x5d6
18e1f5140	add x4,sp,#0x140
18e1f5144	mov x1,x21
18e1f5148	mov w2,#0x0
18e1f514c	mov w5,#0x8
18e1f5150	bl 0x1900f5b70
18e1f5154	ldr x14,[sp, #0x78]
18e1f5158	ldr w9,[x23, #0xef8]
18e1f515c	sub x8,x9,#0x11
18e1f5160	cmn x8,#0x10
18e1f5164	b.cc 0x18e1f9bac
18e1f5168	mov x21,x20
18e1f516c	ldr x1,[x14, #0x6ef0]
18e1f5170	mov w26,#0x1
18e1f5174	b 0x18e1f51b0
18e1f5178	ldr w9,[x23, #0xef8]
18e1f517c	sub x8,x9,#0x11
18e1f5180	cmn x8,#0x10
18e1f5184	b.cc 0x18e1f9bac
18e1f5188	mov x21,x20
18e1f518c	ldr x1,[x14, #0x6ef0]
18e1f5190	ldr x8,[x22, #0x538]
18e1f5194	cmp x8,#0x0
18e1f5198	cset w26,eq
18e1f519c	b 0x18e1f51b0
18e1f51a0	cbz x9,0x18e1f51f0
18e1f51a4	mov x21,x20
18e1f51a8	mov w26,#0x0
18e1f51ac	ldr x1,[x14, #0x6f10]
18e1f51b0	tst w19,#0x2
18e1f51b4	cset w20,eq
18e1f51b8	lsl x8,x9,#0x7
18e1f51bc	str x9,[sp, #0xf8]
18e1f51c0	sub x2,x8,x9, LSL #0x4
18e1f51c4	add x0,sp,#0x200
18e1f51c8	bl 0x1900f5ff0
18e1f51cc	mov w19,#0x0
18e1f51d0	orr w8,w21,w20
18e1f51d4	mov x20,x21
18e1f51d8	fmov s8,0x3f800000
18e1f51dc	fmov d9,0x3ff0000000000000
18e1f51e0	ldr x14,[sp, #0x78]
18e1f51e4	b 0x18e1f5a14
18e1f51e8	mov w20,#0x1
18e1f51ec	b 0x18e1f504c
18e1f51f0	ldr w8,[x23, #0xef8]
18e1f51f4	cmp w8,#0x0
18e1f51f8	cset w8,eq
18e1f51fc	orr w8,w8,w20
18e1f5200	tbnz w8,#0x0,0x18e1f9bac
18e1f5204	add x0,sp,#0x140
18e1f5208	mov x19,x14
18e1f520c	bl 0x18e1def14
18e1f5210	mov w8,#0x6f20
18e1f5214	ldr x1,[sp, #0x140]
18e1f5218	str xzr,[sp, #0x140]
18e1f521c	add x0,x19,x8
18e1f5220	bl 0x18e2150d0
18e1f5224	add x0,sp,#0x140
18e1f5228	mov x1,#0x0
18e1f522c	bl 0x18e2150d0
18e1f5230	adrp x8,0x1eb68e000
18e1f5234	ldr x8,[x8, #0x248]
18e1f5238	cmn x8,#0x1
18e1f523c	b.ne 0x18e1fa0c4
18e1f5240	adrp x8,0x1eb68e000
18e1f5244	ldr x20,[x8, #0x250]
18e1f5248	mov x0,x20
18e1f524c	mov w1,#0x0
18e1f5250	bl 0x1900f60c0
18e1f5254	cbz w0,0x18e1f5280
18e1f5258	strh wzr,[sp, #0x140]
18e1f525c	adrp x0,0x18de24000
18e1f5260	add x0,x0,#0x0
18e1f5264	adrp x3,0x18e2a7000
18e1f5268	add x3,x3,#0x624
18e1f526c	add x4,sp,#0x140
18e1f5270	mov x1,x20
18e1f5274	mov w2,#0x0
18e1f5278	mov w5,#0x2
18e1f527c	bl 0x1900f5b70
18e1f5280	mov x8,#0x3f80000000000000
18e1f5284	str x8,[x23, #0xef8]
18e1f5288	movi v0.2D,#0x0
18e1f528c	ldr x19,[sp, #0x78]
18e1f5290	str q0,[x19, #0x6f00]
18e1f5294	ldr x0,[x19, #0x64f8]
18e1f5298	mov x1,#0x0
18e1f529c	bl 0x19011a1d0
18e1f52a0	ldr x0,[x19, #0x64f8]
18e1f52a4	fmov s0,0x3f800000
18e1f52a8	bl 0x18e140b48
18e1f52ac	b 0x18e1f9bac
18e1f52b0	adrp x0,0x1eb690000
18e1f52b4	add x0,x0,#0x9b8
18e1f52b8	adrp x1,0x1e2cf7000
18e1f52bc	add x1,x1,#0x1e8
18e1f52c0	bl 0x190108470
18e1f52c4	ldr x9,[sp, #0x78]
18e1f52c8	b 0x18e1f4fd4
18e1f52cc	cbz x24,0x18e1f9d24
18e1f52d0	mov w25,#0x0
18e1f52d4	adrp x8,0x18e25e000
18e1f52d8	ldr d0,[x8, #0xb10]
18e1f52dc	str q0,[sp, #0x120]
18e1f52e0	mov w26,#0x400
18e1f52e4	mov w22,#0x800
18e1f52e8	movi v8.2D,#0x0
18e1f52ec	fmov d9,0x3fe0000000000000
18e1f52f0	mov x28,x24
18e1f52f4	ldr x8,[x28, #0x8]
18e1f52f8	cbz x8,0x18e1f5338
18e1f52fc	ldp d10,d11,[x8, #0x58]
18e1f5300	ldr x9,[x8, #0x88]
18e1f5304	cbz x9,0x18e1f5358
18e1f5308	ldr s0,[x9, #0x100]
18e1f530c	fcmp s0,s0
18e1f5310	b.vc 0x18e1f535c
18e1f5314	fmov w9,s0
18e1f5318	fcmp d10,d11
18e1f531c	fcsel d0,d10,d11,mi
18e1f5320	fmul d0,d0,d9
18e1f5324	fcvt s0,d0
18e1f5328	mov w10,#0x7fe00000
18e1f532c	cmp w9,w10
18e1f5330	fcsel s0,s8,s0,ne
18e1f5334	b 0x18e1f535c
18e1f5338	mov x23,#0x0
18e1f533c	mov x21,#0x0
18e1f5340	movi v12.2D,#0x0
18e1f5344	movi v14.2D,#0x0
18e1f5348	movi v10.2D,#0x0
18e1f534c	movi v11.2D,#0x0
18e1f5350	movi v13.2D,#0x0
18e1f5354	b 0x18e1f538c
18e1f5358	movi v0.2D,#0x0
18e1f535c	ldp d12,d14,[x8, #0x48]
18e1f5360	fcvt d13,s0
18e1f5364	ldr w9,[x8, #0x2c]
18e1f5368	and x23,x9,#0x3
18e1f536c	ldr x8,[x8, #0x80]
18e1f5370	cbz x8,0x18e1f5388
18e1f5374	ldr w9,[x8, #0x18]
18e1f5378	add x8,x8,#0x1c
18e1f537c	cmp w9,#0x0
18e1f5380	csel x21,xzr,x8,eq
18e1f5384	b 0x18e1f538c
18e1f5388	mov x21,#0x0
18e1f538c	adrp x8,0x1eb68e000
18e1f5390	ldr x8,[x8, #0x248]
18e1f5394	cmn x8,#0x1
18e1f5398	b.ne 0x18e1f54d8
18e1f539c	adrp x8,0x1eb68e000
18e1f53a0	ldr x27,[x8, #0x250]
18e1f53a4	mov x0,x27
18e1f53a8	mov w1,#0x0
18e1f53ac	bl 0x1900f60c0
18e1f53b0	cbz w0,0x18e1f54c4
18e1f53b4	cmp x21,#0x0
18e1f53b8	adrp x8,0x18e28a000
18e1f53bc	add x8,x8,#0x546
18e1f53c0	csel x8,x8,x21,eq
18e1f53c4	ldrb w10,[x28, #0xa8]
18e1f53c8	adrp x9,0x18e280000
18e1f53cc	add x9,x9,#0x1f9
18e1f53d0	cmp x10,#0x3
18e1f53d4	ldr x11,[sp, #0x78]
18e1f53d8	b.hi 0x18e1f53e8
18e1f53dc	adrp x9,0x1e081d000
18e1f53e0	add x9,x9,#0x338
18e1f53e4	ldr x9,[x9, x10, LSL #0x3]
18e1f53e8	ldr w10,[x11, #0x18]
18e1f53ec	adrp x11,0x1e081d000
18e1f53f0	add x11,x11,#0x358
18e1f53f4	ldr x11,[x11, x23, LSL #0x3]
18e1f53f8	ldrb w12,[x28, #0xaa]
18e1f53fc	ldr s0,[x28, #0xb0]
18e1f5400	fcvt d0,s0
18e1f5404	ldrb w13,[x28, #0xab]
18e1f5408	ldrb w14,[x28, #0xac]
18e1f540c	ldrb w15,[x28, #0xad]
18e1f5410	ldrb w16,[x28, #0xa9]
18e1f5414	ldr q1,[sp, #0x120]
18e1f5418	str s1,[sp, #0x200]
18e1f541c	str w10,[sp, #0x204]
18e1f5420	strh w26,[sp, #0x208]
18e1f5424	add x10,sp,#0x1a0
18e1f5428	stur w25,[x10, #0x6a]
18e1f542c	mov w17,#0x820
18e1f5430	strh w17,[sp, #0x20e]
18e1f5434	str x8,[sp, #0x210]
18e1f5438	strh w17,[sp, #0x218]
18e1f543c	stur x9,[x10, #0x7a]
18e1f5440	strh w22,[sp, #0x222]
18e1f5444	stur d12,[x10, #0x84]
18e1f5448	strh w22,[sp, #0x22c]
18e1f544c	stur d14,[x10, #0x8e]
18e1f5450	strh w22,[sp, #0x236]
18e1f5454	str d10,[sp, #0x238]
18e1f5458	strh w22,[sp, #0x240]
18e1f545c	stur d11,[x10, #0xa2]
18e1f5460	strh w22,[sp, #0x24a]
18e1f5464	stur d13,[x10, #0xac]
18e1f5468	strh w17,[sp, #0x254]
18e1f546c	stur x11,[x10, #0xb6]
18e1f5470	strh w26,[sp, #0x25e]
18e1f5474	str w12,[sp, #0x260]
18e1f5478	strh w22,[sp, #0x264]
18e1f547c	stur d0,[x10, #0xc6]
18e1f5480	strh w26,[sp, #0x26e]
18e1f5484	str w13,[sp, #0x270]
18e1f5488	strh w26,[sp, #0x274]
18e1f548c	stur w14,[x10, #0xd6]
18e1f5490	strh w26,[sp, #0x27a]
18e1f5494	str w15,[sp, #0x27c]
18e1f5498	strh w26,[sp, #0x280]
18e1f549c	stur w16,[x10, #0xe2]
18e1f54a0	add x4,sp,#0x200
18e1f54a4	adrp x0,0x18de24000
18e1f54a8	add x0,x0,#0x0
18e1f54ac	mov x1,x27
18e1f54b0	mov w2,#0x0
18e1f54b4	adrp x3,0x18e2a7000
18e1f54b8	add x3,x3,#0x4e5
18e1f54bc	mov w5,#0x86
18e1f54c0	bl 0x1900f5b70
18e1f54c4	ldr x28,[x28]
18e1f54c8	add w25,w25,#0x1
18e1f54cc	ldr x9,[sp, #0x78]
18e1f54d0	cbnz x28,0x18e1f52f4
18e1f54d4	b 0x18e1f9d18
18e1f54d8	adrp x0,0x1eb68e000
18e1f54dc	add x0,x0,#0x248
18e1f54e0	adrp x1,0x1e2d01000
18e1f54e4	add x1,x1,#0x418
18e1f54e8	bl 0x190108470
18e1f54ec	b 0x18e1f539c
18e1f54f0	adrp x0,0x1eb68e000
18e1f54f4	add x0,x0,#0x288
18e1f54f8	adrp x1,0x1e2cf7000
18e1f54fc	add x1,x1,#0x4e8
18e1f5500	bl 0x190108470
18e1f5504	ldr x9,[sp, #0x78]
18e1f5508	b 0x18e1f5010
18e1f550c	str wzr,[x23, #0xf18]
18e1f5510	cbnz w0,0x18e1f50b8
18e1f5514	str wzr,[x23, #0xf18]
18e1f5518	cbz x24,0x18e1f59fc
18e1f551c	str w20,[sp, #0x80]
18e1f5520	str x27,[sp]
18e1f5524	mov x19,#0x0
18e1f5528	mov w21,#0x0
18e1f552c	add x8,x14,#0xb0
18e1f5530	str x8,[sp, #0xb0]
18e1f5534	add x8,x14,#0xb4
18e1f5538	str x8,[sp, #0xa0]
18e1f553c	add x26,x14,#0x68
18e1f5540	add x27,x14,#0x6c
18e1f5544	adrp x8,0x1ed9f8000
18e1f5548	ldrb w28,[x8, #0x599]
18e1f554c	fmov d9,0x3ff0000000000000
18e1f5550	mov x8,#0x7fefffffffffffff
18e1f5554	fmov d10,x8
18e1f5558	fmov v0.2D,#0x3fe0000000000000
18e1f555c	str q0,[sp, #0x100]
18e1f5560	adrp x8,0x18e25e000
18e1f5564	ldr d0,[x8, #0xb18]
18e1f5568	str d0,[sp, #0xf8]
18e1f556c	mov w8,#0xf46
18e1f5570	movk w8,#0x4039, LSL #16
18e1f5574	dup v0.2S,w8
18e1f5578	str d0,[sp, #0xe0]
18e1f557c	fmov v0.2S,#0x3f800000
18e1f5580	str d0,[sp, #0xd0]
18e1f5584	adrp x8,0x18e25f000
18e1f5588	ldr q0,[x8, #0xa20]
18e1f558c	str q0,[sp, #0xc0]
18e1f5590	add x20,sp,#0x200
18e1f5594	fmov s15,0x3f800000
18e1f5598	ldr x8,[x24, #0x8]
18e1f559c	ldur q0,[x8, #0x48]
18e1f55a0	ldur q1,[x8, #0x58]
18e1f55a4	stp q0,q1,[sp, #0x140]
18e1f55a8	ldr x9,[x8, #0x88]
18e1f55ac	movi v14.2D,#0x0
18e1f55b0	cbz x9,0x18e1f55c0
18e1f55b4	ldr s14,[x9, #0x100]
18e1f55b8	fcmp s14,s14
18e1f55bc	b.vs 0x18e1f5960
18e1f55c0	ldrb w25,[x24, #0xaa]
18e1f55c4	ldr s0,[x24, #0xb0]
18e1f55c8	fcmp s0,s15
18e1f55cc	fcsel s15,s0,s15,mi
18e1f55d0	ldrb w9,[x24, #0xa8]
18e1f55d4	cbz w9,0x18e1f5948
18e1f55d8	ldrb w9,[x24, #0xa9]
18e1f55dc	movi v3.2D,#0x0
18e1f55e0	mov x10,x27
18e1f55e4	mov x11,x26
18e1f55e8	tbnz w9,#0x0,0x18e1f5600
18e1f55ec	ldr d0,[x14, #0xa8]
18e1f55f0	sxtl v0.2D,v0.2S
18e1f55f4	scvtf v3.2D,v0.2D
18e1f55f8	ldr x10,[sp, #0xa0]
18e1f55fc	ldr x11,[sp, #0xb0]
18e1f5600	ldr s0,[x11]
18e1f5604	ld1 {v0.S}[1],[x10]
18e1f5608	sxtl v0.2D,v0.2S
18e1f560c	scvtf v0.2D,v0.2D
18e1f5610	ldr d1,[x14, #0xe0]
18e1f5614	sxtl v1.2D,v1.2S
18e1f5618	scvtf v1.2D,v1.2D
18e1f561c	fdiv v4.2D,v0.2D,v1.2D
18e1f5620	dup d11,v4.D[0x1]
18e1f5624	fcmp d4,d11
18e1f5628	cset w10,mi
18e1f562c	tst w9,w10
18e1f5630	fcsel d8,d11,d4,ne
18e1f5634	ldrb w9,[x24, #0xa0]
18e1f5638	stp q4,q3,[sp, #0x110]
18e1f563c	tbnz w9,#0x4,0x18e1f5648
18e1f5640	ldr d12,[x24, #0x90]
18e1f5644	b 0x18e1f5698
18e1f5648	ldr q1,[x24, #0x10]
18e1f564c	ldr q2,[x24, #0x30]
18e1f5650	zip1 v0.2D,v2.2D,v1.2D
18e1f5654	fmul v0.2D,v0.2D,v0.2D
18e1f5658	zip2 v1.2D,v2.2D,v1.2D
18e1f565c	fmla v0.2D,v1.2D,v1.2D
18e1f5660	ldr d1,[x24, #0x88]
18e1f5664	fcmp d1,d9
18e1f5668	b.eq 0x18e1f5678
18e1f566c	fmul d1,d1,d1
18e1f5670	fdiv d1,d9,d1
18e1f5674	fmul v0.2D,v0.2D,v1.D[0x0]
18e1f5678	dup d1,v0.D[0x1]
18e1f567c	fcmp d0,d9
18e1f5680	fccmp d1,d9,#0x0,eq
18e1f5684	fsqrt v0.2D,v0.2D
18e1f5688	faddp d0,v0.2D
18e1f568c	fmov d1,0x3fe0000000000000
18e1f5690	fmul d0,d0,d1
18e1f5694	fcsel d12,d0,d9,ne
18e1f5698	ldrb w22,[x8, #0x2c]
18e1f569c	ldr d13,[x14, #0xd8]
18e1f56a0	add x0,x24,#0x10
18e1f56a4	add x1,sp,#0x140
18e1f56a8	bl 0x18de6cad4
18e1f56ac	ldr q4,[sp, #0x110]
18e1f56b0	fcmp d4,d9
18e1f56b4	b.eq 0x18e1f56d8
18e1f56b8	ldr d0,[sp, #0x150]
18e1f56bc	fcmp d0,d10
18e1f56c0	b.pl 0x18e1f56d8
18e1f56c4	ldr d1,[sp, #0x140]
18e1f56c8	fmul d1,d1,d4
18e1f56cc	fmul d0,d0,d4
18e1f56d0	str d1,[sp, #0x140]
18e1f56d4	str d0,[sp, #0x150]
18e1f56d8	ldr d2,[sp, #0x158]
18e1f56dc	fcmp d11,d9
18e1f56e0	fccmp d2,d10,#0x0,ne
18e1f56e4	b.pl 0x18e1f56fc
18e1f56e8	ldr d0,[sp, #0x148]
18e1f56ec	fmul d0,d0,d11
18e1f56f0	fmul d2,d2,d11
18e1f56f4	str d0,[sp, #0x148]
18e1f56f8	str d2,[sp, #0x158]
18e1f56fc	ldr x14,[sp, #0x78]
18e1f5700	fcvt d0,s14
18e1f5704	sxtl v1.2D,v13.2S
18e1f5708	scvtf v1.2D,v1.2D
18e1f570c	ldr q3,[sp, #0x120]
18e1f5710	fmls v3.2D,v1.2D,v4.2D
18e1f5714	fmul d0,d12,d0
18e1f5718	fmul d1,d0,d8
18e1f571c	ldr q0,[sp, #0x140]
18e1f5720	fadd v0.2D,v3.2D,v0.2D
18e1f5724	str q0,[sp, #0x140]
18e1f5728	fadd d3,d1,d9
18e1f572c	fcmp d1,#0.0
18e1f5730	fcsel d1,d3,d1,ne
18e1f5734	ldr d3,[sp, #0x150]
18e1f5738	fcmp d3,d2
18e1f573c	fcsel d4,d3,d2,gt
18e1f5740	fcmp d4,d10
18e1f5744	b.pl 0x18e1f578c
18e1f5748	fcmp d3,d2
18e1f574c	fcsel d4,d3,d2,mi
18e1f5750	fcmp d4,#0.0
18e1f5754	b.le 0x18e1f578c
18e1f5758	fmov v4.2D,#-0x4010000000000000
18e1f575c	fadd v0.2D,v0.2D,v4.2D
18e1f5760	str q0,[sp, #0x140]
18e1f5764	fmov d4,0x4000000000000000
18e1f5768	fadd d3,d3,d4
18e1f576c	fadd d2,d2,d4
18e1f5770	stp d3,d2,[sp, #0x150]
18e1f5774	fcmp d3,#0.0
18e1f5778	b.ls 0x18e1f5784
18e1f577c	fcmp d2,#0.0
18e1f5780	b.hi 0x18e1f578c
18e1f5784	add x8,sp,#0x140
18e1f5788	stp xzr,xzr,[x8, #0x10]
18e1f578c	cbnz w28,0x18e1f5990
18e1f5790	ldrb w8,[x24, #0xa9]
18e1f5794	movi v2.2D,#0x0
18e1f5798	tbnz w8,#0x0,0x18e1f57b0
18e1f579c	ldrb w8,[x24, #0xa8]
18e1f57a0	cmp w8,#0x2
18e1f57a4	fmov s2,0x3f800000
18e1f57a8	movi v3.2D,#0x0
18e1f57ac	fcsel s2,s3,s2,eq
18e1f57b0	and w9,w22,#0x3
18e1f57b4	ldrb w8,[x24, #0xab]
18e1f57b8	ldr q4,[sp, #0x150]
18e1f57bc	ldr q3,[sp, #0xc0]
18e1f57c0	str q3,[sp, #0x1a0]
18e1f57c4	mov w10,#0x3f800000
18e1f57c8	str w10,[sp, #0x1b0]
18e1f57cc	cmp w9,#0x3
18e1f57d0	b.eq 0x18e1f5804
18e1f57d4	cmp w9,#0x2
18e1f57d8	b.ne 0x18e1f5830
18e1f57dc	mov w9,#0x0
18e1f57e0	adrp x10,0x18e25f000
18e1f57e4	ldr q3,[x10, #0xa50]
18e1f57e8	str q3,[sp, #0x1a0]
18e1f57ec	mov w10,#0x961b
18e1f57f0	movk w10,#0x3f40, LSL #16
18e1f57f4	str w10,[sp, #0x1b0]
18e1f57f8	adrp x10,0x18e25f000
18e1f57fc	ldr q3,[x10, #0xa60]
18e1f5800	b 0x18e1f583c
18e1f5804	adrp x9,0x18e25e000
18e1f5808	ldr d3,[x9, #0xb20]
18e1f580c	str d3,[sp, #0x1a0]
18e1f5810	adrp x9,0x18e25e000
18e1f5814	ldr d3,[x9, #0xb28]
18e1f5818	add x9,sp,#0xad
18e1f581c	stur d3,[x9, #0xff]
18e1f5820	adrp x9,0x18e25f000
18e1f5824	ldr q3,[x9, #0xa40]
18e1f5828	mov w9,#0x1
18e1f582c	b 0x18e1f583c
18e1f5830	mov w9,#0x0
18e1f5834	adrp x10,0x18e25f000
18e1f5838	ldr q3,[x10, #0xa30]
18e1f583c	ldr q5,[sp, #0x100]
18e1f5840	fmul v6.2D,v4.2D,v5.2D
18e1f5844	fadd v0.2D,v6.2D,v0.2D
18e1f5848	fcvtn v4.2S,v0.2D
18e1f584c	fcvt s0,d1
18e1f5850	ldr d5,[sp, #0xf8]
18e1f5854	fmul d1,d1,d5
18e1f5858	fcvt s5,d1
18e1f585c	fmov s1,0x3f800000
18e1f5860	fdiv s1,s1,s5
18e1f5864	fcvtn v6.2S,v6.2D
18e1f5868	ldr d17,[sp, #0xe0]
18e1f586c	fmul v7.2S,v6.2S,v17.2S
18e1f5870	dup v16.2S,v5.S[0x0]
18e1f5874	fdiv v7.2S,v7.2S,v16.2S
18e1f5878	fsub v7.2S,v17.2S,v7.2S
18e1f587c	ldr d17,[sp, #0xd0]
18e1f5880	fcmgt v16.2S,v7.2S,v17.2S
18e1f5884	bit v7.8B,v17.8B,v16.8B
18e1f5888	fcmlt v16.2S,v7.2S,#0.0
18e1f588c	bic v7.8B,v7.8B,v16.8B
18e1f5890	lsl x10,x19,#0x7
18e1f5894	sub x10,x10,x19, LSL #0x4
18e1f5898	add x11,x20,x10
18e1f589c	ldp q16,q17,[sp, #0x140]
18e1f58a0	stp q16,q17,[x11]
18e1f58a4	stp d4,d6,[x11, #0x20]
18e1f58a8	stp s0,s5,[x11, #0x30]
18e1f58ac	str s1,[x11, #0x38]
18e1f58b0	stur d7,[x11, #0x3c]
18e1f58b4	str s2,[x11, #0x44]
18e1f58b8	stur q3,[x11, #0x48]
18e1f58bc	ldr q16,[sp, #0x1a0]
18e1f58c0	stur q16,[x11, #0x58]
18e1f58c4	ldr w10,[sp, #0x1b0]
18e1f58c8	str w10,[x11, #0x68]
18e1f58cc	strb w9,[x11, #0x6c]
18e1f58d0	strb w8,[x11, #0x6d]
18e1f58d4	strh wzr,[x11, #0x6e]
18e1f58d8	ldrb w10,[x24, #0xad]
18e1f58dc	cmp w10,#0x1
18e1f58e0	b.ne 0x18e1f5944
18e1f58e4	ldr x10,[x14, #0x6f10]
18e1f58e8	ldr w11,[x23, #0xf18]
18e1f58ec	add w12,w11,#0x1
18e1f58f0	str w12,[x23, #0xf18]
18e1f58f4	lsl x12,x11,#0x7
18e1f58f8	sub x11,x12,x11, LSL #0x4
18e1f58fc	add x12,x10,x11
18e1f5900	ldr q16,[sp, #0x140]
18e1f5904	str q16,[x12]
18e1f5908	ldr q16,[sp, #0x150]
18e1f590c	str q16,[x12, #0x10]
18e1f5910	stp d4,d6,[x12, #0x20]
18e1f5914	stp s0,s5,[x12, #0x30]
18e1f5918	str s1,[x12, #0x38]
18e1f591c	stur d7,[x12, #0x3c]
18e1f5920	str s2,[x12, #0x44]
18e1f5924	stur q3,[x12, #0x48]
18e1f5928	ldr q0,[sp, #0x1a0]
18e1f592c	stur q0,[x12, #0x58]
18e1f5930	ldr w10,[sp, #0x1b0]
18e1f5934	str w10,[x12, #0x68]
18e1f5938	strb w9,[x12, #0x6c]
18e1f593c	strb w8,[x12, #0x6d]
18e1f5940	strh wzr,[x12, #0x6e]
18e1f5944	add x19,x19,#0x1
18e1f5948	orr w21,w25,w21
18e1f594c	ldr x24,[x24]
18e1f5950	cmp x24,#0x0
18e1f5954	ccmp x19,#0x10,#0x2,ne
18e1f5958	b.cc 0x18e1f5598
18e1f595c	b 0x18e1f59d0
18e1f5960	fmov w9,s14
18e1f5964	mov w10,#0x7fe00000
18e1f5968	cmp w9,w10
18e1f596c	movi v14.2D,#0x0
18e1f5970	b.ne 0x18e1f55c0
18e1f5974	ldp d0,d1,[x8, #0x58]
18e1f5978	fcmp d0,d1
18e1f597c	fcsel d0,d0,d1,mi
18e1f5980	fmov d1,0x3fe0000000000000
18e1f5984	fmul d0,d0,d1
18e1f5988	fcvt s14,d0
18e1f598c	b 0x18e1f55c0
18e1f5990	ldr q2,[sp, #0x150]
18e1f5994	dup d3,v2.D[0x1]
18e1f5998	fcmp d2,d3
18e1f599c	fcsel d4,d2,d3,gt
18e1f59a0	fcmp d4,d10
18e1f59a4	b.pl 0x18e1f5790
18e1f59a8	fcmp d2,d3
18e1f59ac	fcsel d3,d2,d3,mi
18e1f59b0	fcmp d3,#0.0
18e1f59b4	b.le 0x18e1f5790
18e1f59b8	fadd v2.2D,v0.2D,v2.2D
18e1f59bc	frinta v0.2D,v0.2D
18e1f59c0	frinta v2.2D,v2.2D
18e1f59c4	fsub v2.2D,v2.2D,v0.2D
18e1f59c8	stp q0,q2,[sp, #0x140]
18e1f59cc	b 0x18e1f5790
18e1f59d0	str x19,[sp, #0xf8]
18e1f59d4	mov w26,#0x0
18e1f59d8	mov w8,#0x0
18e1f59dc	ands w19,w21,#0x1
18e1f59e0	movi v0.2D,#0x0
18e1f59e4	fcsel s8,s0,s15,ne
18e1f59e8	fcvt d9,s15
18e1f59ec	ldr x27,[sp]
18e1f59f0	adrp x28,0x1ed9f8000
18e1f59f4	ldr w20,[sp, #0x80]
18e1f59f8	b 0x18e1f5a14
18e1f59fc	str xzr,[sp, #0xf8]
18e1f5a00	mov w19,#0x0
18e1f5a04	mov w26,#0x0
18e1f5a08	mov w8,#0x0
18e1f5a0c	fmov s8,0x3f800000
18e1f5a10	fmov d9,0x3ff0000000000000
18e1f5a14	ldr s0,[x23, #0xefc]
18e1f5a18	fcmp s8,s0
18e1f5a1c	b.eq 0x18e1f5b1c
18e1f5a20	tbnz w8,#0x0,0x18e1f5b1c
18e1f5a24	ldr x0,[x14, #0x64f8]
18e1f5a28	mov v0.16B,v8.16B
18e1f5a2c	bl 0x18e140b48
18e1f5a30	mov x22,x0
18e1f5a34	str s8,[x23, #0xefc]
18e1f5a38	adrp x8,0x1eb68e000
18e1f5a3c	ldr x8,[x8, #0x248]
18e1f5a40	cmn x8,#0x1
18e1f5a44	b.ne 0x18e1f9ffc
18e1f5a48	adrp x8,0x1eb68e000
18e1f5a4c	ldr x21,[x8, #0x250]
18e1f5a50	mov x0,x21
18e1f5a54	mov w1,#0x0
18e1f5a58	bl 0x1900f60c0
18e1f5a5c	cbz w22,0x18e1f5ab0
18e1f5a60	ldr x14,[sp, #0x78]
18e1f5a64	cbz w0,0x18e1f5b1c
18e1f5a68	ldr w8,[x14, #0x18]
18e1f5a6c	adrp x9,0x18e25d000
18e1f5a70	ldr d0,[x9, #0xa30]
18e1f5a74	str s0,[sp, #0x140]
18e1f5a78	str w8,[sp, #0x144]
18e1f5a7c	mov w8,#0x400
18e1f5a80	strh w8,[sp, #0x148]
18e1f5a84	add x8,sp,#0x4b
18e1f5a88	stur w22,[x8, #0xff]
18e1f5a8c	adrp x0,0x18de24000
18e1f5a90	add x0,x0,#0x0
18e1f5a94	adrp x3,0x18e2a7000
18e1f5a98	add x3,x3,#0x676
18e1f5a9c	add x4,sp,#0x140
18e1f5aa0	mov x1,x21
18e1f5aa4	mov w2,#0x0
18e1f5aa8	mov w5,#0xe
18e1f5aac	b 0x18e1f5b14
18e1f5ab0	ldr x14,[sp, #0x78]
18e1f5ab4	cbz w0,0x18e1f5b1c
18e1f5ab8	ldr w8,[x14, #0x18]
18e1f5abc	fcvt d0,s8
18e1f5ac0	movi v1.4H,#0x4, LSL #8
18e1f5ac4	str s1,[sp, #0x140]
18e1f5ac8	str w8,[sp, #0x144]
18e1f5acc	mov w8,#0x800
18e1f5ad0	strh w8,[sp, #0x148]
18e1f5ad4	add x9,sp,#0x4b
18e1f5ad8	stur d0,[x9, #0xff]
18e1f5adc	mov w9,#0x400
18e1f5ae0	strh w9,[sp, #0x152]
18e1f5ae4	str w19,[sp, #0x154]
18e1f5ae8	strh w8,[sp, #0x158]
18e1f5aec	add x8,sp,#0x5b
18e1f5af0	stur d9,[x8, #0xff]
18e1f5af4	adrp x0,0x18de24000
18e1f5af8	add x0,x0,#0x0
18e1f5afc	adrp x3,0x18e2a7000
18e1f5b00	add x3,x3,#0x631
18e1f5b04	add x4,sp,#0x140
18e1f5b08	mov x1,x21
18e1f5b0c	mov w2,#0x0
18e1f5b10	mov w5,#0x22
18e1f5b14	bl 0x1900f5b70
18e1f5b18	ldr x14,[sp, #0x78]
18e1f5b1c	movi v6.2D,#0x0
18e1f5b20	movi v0.2D,#0x0
18e1f5b24	movi v1.2D,#0x0
18e1f5b28	ldr x10,[sp, #0xf8]
18e1f5b2c	cbz x10,0x18e1f5ba4
18e1f5b30	mov x8,#0x0
18e1f5b34	add x9,sp,#0x200
18e1f5b38	lsl x11,x8,#0x7
18e1f5b3c	sub x12,x11,x8, LSL #0x4
18e1f5b40	add x11,x9,x12
18e1f5b44	ldr q2,[x11, #0x10]
18e1f5b48	fcmle v3.2D,v0.2D,#0.0
18e1f5b4c	fcmle v4.2D,v2.2D,#0.0
18e1f5b50	zip1 v5.2D,v4.2D,v3.2D
18e1f5b54	zip2 v3.2D,v4.2D,v3.2D
18e1f5b58	orr v3.16B,v5.16B,v3.16B
18e1f5b5c	xtn v3.2S,v3.2D
18e1f5b60	mov w13,v3.S[0x1]
18e1f5b64	fmov w12,s3
18e1f5b68	tbz w13,#0x0,0x18e1f5b7c
18e1f5b6c	tbnz w12,#0x0,0x18e1f5b98
18e1f5b70	ldr q1,[x11]
18e1f5b74	mov v0.16B,v2.16B
18e1f5b78	b 0x18e1f5b98
18e1f5b7c	tbnz w12,#0x0,0x18e1f5b98
18e1f5b80	ldr q3,[x11]
18e1f5b84	fadd v0.2D,v1.2D,v0.2D
18e1f5b88	fadd v2.2D,v3.2D,v2.2D
18e1f5b8c	fminnm v1.2D,v1.2D,v3.2D
18e1f5b90	fmaxnm v0.2D,v0.2D,v2.2D
18e1f5b94	fsub v0.2D,v0.2D,v1.2D
18e1f5b98	add x8,x8,#0x1
18e1f5b9c	subs x10,x10,#0x1
18e1f5ba0	b.ne 0x18e1f5b38
18e1f5ba4	fcmeq v2.2D,v0.2D,#0.0
18e1f5ba8	dup v3.2D,v2.D[0x1]
18e1f5bac	orr v2.16B,v3.16B,v2.16B
18e1f5bb0	fmov x8,d2
18e1f5bb4	tbnz x8,#0x3f,0x18e1f5c00
18e1f5bb8	fcmeq v2.2D,v0.2D,v0.2D
18e1f5bbc	mvn v3.16B,v2.16B
18e1f5bc0	dup v3.2D,v3.D[0x1]
18e1f5bc4	orn v2.16B,v3.16B,v2.16B
18e1f5bc8	fmov x8,d2
18e1f5bcc	tbnz x8,#0x3f,0x18e1f5c00
18e1f5bd0	orr x8,xzr,#0xffffff000000
18e1f5bd4	movk x8,#0xc1bf, LSL #48
18e1f5bd8	dup v2.2D,x8
18e1f5bdc	fmaxnm v2.2D,v1.2D,v2.2D
18e1f5be0	fadd v0.2D,v1.2D,v0.2D
18e1f5be4	mov x8,#0x41c0000000000000
18e1f5be8	dup v1.2D,x8
18e1f5bec	fminnm v0.2D,v0.2D,v1.2D
18e1f5bf0	fcvtms v1.2D,v2.2D
18e1f5bf4	fcvtps v0.2D,v0.2D
18e1f5bf8	sub v0.2D,v0.2D,v1.2D
18e1f5bfc	uzp1 v6.4S,v1.4S,v0.4S
18e1f5c00	ldr w8,[x14, #0x68]
18e1f5c04	cmp w8,#0x0
18e1f5c08	b.le 0x18e1f5c70
18e1f5c0c	ldr w9,[x14, #0x6c]
18e1f5c10	cmp w9,#0x1
18e1f5c14	b.lt 0x18e1f5c70
18e1f5c18	ext v0.16B,v6.16B,v6.16B,0x8
18e1f5c1c	cmle v1.2S,v0.2S,#0
18e1f5c20	umaxp v1.2S,v1.2S,v1.2S
18e1f5c24	fmov w10,s1
18e1f5c28	tbnz w10,#0x0,0x18e1f5cc8
18e1f5c2c	fmov s1,w8
18e1f5c30	mov v1.S[0x1],w9
18e1f5c34	cmle v2.2S,v1.2S,#0
18e1f5c38	umaxp v2.2S,v2.2S,v2.2S
18e1f5c3c	fmov w8,s2
18e1f5c40	tbnz w8,#0x0,0x18e1f5cc0
18e1f5c44	add v3.2S,v6.2S,v0.2S
18e1f5c48	movi v2.2D,#0x0
18e1f5c4c	smax v0.2S,v6.2S,v2.2S
18e1f5c50	smin v1.2S,v3.2S,v1.2S
18e1f5c54	sub v1.2S,v1.2S,v0.2S
18e1f5c58	cmle v3.2S,v1.2S,#0
18e1f5c5c	umaxp v3.2S,v3.2S,v3.2S
18e1f5c60	fmov w8,s3
18e1f5c64	tbz w8,#0x0,0x18e1f5f80
18e1f5c68	mov v6.D[0x1],v2.D[0x1]
18e1f5c6c	b 0x18e1f5cc8
18e1f5c70	ext v0.16B,v6.16B,v6.16B,0x8
18e1f5c74	cmle v1.2S,v0.2S,#0
18e1f5c78	umaxp v1.2S,v1.2S,v1.2S
18e1f5c7c	fmov w8,s1
18e1f5c80	tbnz w8,#0x0,0x18e1f5cc8
18e1f5c84	ldr d1,[x14, #0xb0]
18e1f5c88	cmle v2.2S,v1.2S,#0
18e1f5c8c	umaxp v2.2S,v2.2S,v2.2S
18e1f5c90	fmov w8,s2
18e1f5c94	tbnz w8,#0x0,0x18e1f5cc0
18e1f5c98	ldr d2,[x14, #0xa8]
18e1f5c9c	add v3.2S,v6.2S,v0.2S
18e1f5ca0	add v1.2S,v2.2S,v1.2S
18e1f5ca4	smax v0.2S,v6.2S,v2.2S
18e1f5ca8	smin v1.2S,v3.2S,v1.2S
18e1f5cac	sub v1.2S,v1.2S,v0.2S
18e1f5cb0	cmle v2.2S,v1.2S,#0
18e1f5cb4	umaxp v2.2S,v2.2S,v2.2S
18e1f5cb8	fmov w8,s2
18e1f5cbc	tbz w8,#0x0,0x18e1f5f80
18e1f5cc0	movi v0.2D,#0x0
18e1f5cc4	mov v6.D[0x1],v0.D[0x1]
18e1f5cc8	mov w8,v6.S[0x2]
18e1f5ccc	mov w24,v6.S[0x3]
18e1f5cd0	str w8,[sp, #0x30]
18e1f5cd4	cmp w8,w24
18e1f5cd8	csel w8,w8,w24,lt
18e1f5cdc	cmp w8,#0x0
18e1f5ce0	b.le 0x18e1f5e70
18e1f5ce4	str q6,[sp, #0x120]
18e1f5ce8	ldr x8,[sp, #0x90]
18e1f5cec	ldr x19,[x8, #0x538]
18e1f5cf0	movi v0.2D,#0x0
18e1f5cf4	stp q0,q0,[sp, #0x180]
18e1f5cf8	stp q0,q0,[sp, #0x160]
18e1f5cfc	stp q0,q0,[sp, #0x140]
18e1f5d00	add x0,sp,#0x140
18e1f5d04	mov x1,#0x0
18e1f5d08	mov x2,#0x0
18e1f5d0c	bl 0x18e1fa814
18e1f5d10	cbz x19,0x18e1f5e8c
18e1f5d14	ldr x8,[x19, #0x8]
18e1f5d18	ldr x9,[sp, #0x78]
18e1f5d1c	ldp d0,d1,[x9, #0xa8]
18e1f5d20	sxtl v0.2D,v0.2S
18e1f5d24	scvtf v3.2D,v0.2D
18e1f5d28	sxtl v0.2D,v1.2S
18e1f5d2c	scvtf v0.2D,v0.2D
18e1f5d30	ldp d2,d1,[x9, #0xd8]
18e1f5d34	sxtl v1.2D,v1.2S
18e1f5d38	scvtf v1.2D,v1.2D
18e1f5d3c	fdiv v0.2D,v0.2D,v1.2D
18e1f5d40	str q0,[sp, #0xe0]
18e1f5d44	sxtl v0.2D,v2.2S
18e1f5d48	scvtf v0.2D,v0.2D
18e1f5d4c	stp q0,q3,[sp, #0x100]
18e1f5d50	ldur q0,[x8, #0x48]
18e1f5d54	ldur q1,[x8, #0x58]
18e1f5d58	stp q0,q1,[x29, #-0xe0]
18e1f5d5c	add x0,x19,#0x10
18e1f5d60	sub x1,x29,#0xe0
18e1f5d64	bl 0x18de6cad4
18e1f5d68	ldr q4,[sp, #0xe0]
18e1f5d6c	dup d0,v4.D[0x1]
18e1f5d70	fmov d1,0x3ff0000000000000
18e1f5d74	fcmp d4,d1
18e1f5d78	b.eq 0x18e1f5da4
18e1f5d7c	ldur d2,[x29, #-0xd0]
18e1f5d80	mov x8,#0x7fefffffffffffff
18e1f5d84	fmov d3,x8
18e1f5d88	fcmp d2,d3
18e1f5d8c	b.pl 0x18e1f5da4
18e1f5d90	ldur d3,[x29, #-0xe0]
18e1f5d94	fmul d3,d3,d4
18e1f5d98	fmul d2,d2,d4
18e1f5d9c	stur d3,[x29, #-0xe0]
18e1f5da0	stur d2,[x29, #-0xd0]
18e1f5da4	ldp q2,q3,[sp, #0x100]
18e1f5da8	fmls v3.2D,v2.2D,v4.2D
18e1f5dac	fcmp d0,d1
18e1f5db0	b.eq 0x18e1f5ddc
18e1f5db4	ldur d1,[x29, #-0xc8]
18e1f5db8	mov x8,#0x7fefffffffffffff
18e1f5dbc	fmov d2,x8
18e1f5dc0	fcmp d1,d2
18e1f5dc4	b.pl 0x18e1f5ddc
18e1f5dc8	ldur d2,[x29, #-0xd8]
18e1f5dcc	fmul d2,d2,d0
18e1f5dd0	fmul d0,d1,d0
18e1f5dd4	stur d2,[x29, #-0xd8]
18e1f5dd8	stur d0,[x29, #-0xc8]
18e1f5ddc	ldur q0,[x29, #-0xe0]
18e1f5de0	fadd v1.2D,v3.2D,v0.2D
18e1f5de4	adrp x8,0x1ed9f8000
18e1f5de8	ldrb w8,[x8, #0x623]
18e1f5dec	tbnz w8,#0x0,0x18e1f5e30
18e1f5df0	adrp x8,0x1eb690000
18e1f5df4	ldr x8,[x8, #0xbf8]
18e1f5df8	cmn x8,#0x1
18e1f5dfc	b.ne 0x18e1fa014
18e1f5e00	adrp x8,0x1eb690000
18e1f5e04	ldrb w8,[x8, #0xc00]
18e1f5e08	cmp w8,#0x1
18e1f5e0c	b.ne 0x18e1f5e30
18e1f5e10	adrp x8,0x1eb690000
18e1f5e14	add x8,x8,#0xc08
18e1f5e18	adrp x9,0x1eb690000
18e1f5e1c	ldr s0,[x9, #0xc04]
18e1f5e20	ld1 {v0.S}[1],[x8]
18e1f5e24	fcvtl v0.2D,v0.2S
18e1f5e28	fadd v1.2D,v1.2D,v0.2D
18e1f5e2c	stur q1,[x29, #-0xe0]
18e1f5e30	frintm v0.2D,v1.2D
18e1f5e34	ldur q1,[x29, #-0xd0]
18e1f5e38	frintp v1.2D,v1.2D
18e1f5e3c	fcmle v2.2D,v1.2D,#0.0
18e1f5e40	dup v3.2D,v2.D[0x1]
18e1f5e44	orr v2.16B,v2.16B,v3.16B
18e1f5e48	xtn v2.2S,v2.2D
18e1f5e4c	fmov w8,s2
18e1f5e50	movi v2.2D,#0x0
18e1f5e54	movi v5.2D,#0x0
18e1f5e58	mov w9,#0x1
18e1f5e5c	cbz w9,0x18e1f5ea0
18e1f5e60	tbnz w8,#0x0,0x18e1f5eb8
18e1f5e64	mov v2.16B,v1.16B
18e1f5e68	mov v5.16B,v0.16B
18e1f5e6c	b 0x18e1f5eb8
18e1f5e70	tbnz w20,#0x0,0x18e1f9bac
18e1f5e74	mov w8,#0xffffffff
18e1f5e78	str w8,[x23, #0xef8]
18e1f5e7c	ldr x0,[x14, #0x64f8]
18e1f5e80	mov x1,#0x0
18e1f5e84	bl 0x19011a1d0
18e1f5e88	b 0x18e1f9bac
18e1f5e8c	mov x21,#0x0
18e1f5e90	movi v2.2D,#0x0
18e1f5e94	movi v5.2D,#0x0
18e1f5e98	ldr x3,[sp, #0x78]
18e1f5e9c	b 0x18e1f6104
18e1f5ea0	tbnz w8,#0x0,0x18e1f5eb8
18e1f5ea4	fadd v2.2D,v0.2D,v1.2D
18e1f5ea8	movi v3.2D,#0x0
18e1f5eac	fminnm v5.2D,v0.2D,v3.2D
18e1f5eb0	fmaxnm v2.2D,v2.2D,v3.2D
18e1f5eb4	fsub v2.2D,v2.2D,v5.2D
18e1f5eb8	str q2,[sp, #0x110]
18e1f5ebc	fcmeq v2.2D,v1.2D,#0.0
18e1f5ec0	dup v3.2D,v2.D[0x1]
18e1f5ec4	orr v2.16B,v3.16B,v2.16B
18e1f5ec8	fmov x8,d2
18e1f5ecc	movi v2.2D,#0x0
18e1f5ed0	movi v3.2D,#0x0
18e1f5ed4	tbnz x8,#0x3f,0x18e1f5f24
18e1f5ed8	fcmeq v3.2D,v1.2D,v1.2D
18e1f5edc	mvn v4.16B,v3.16B
18e1f5ee0	dup v4.2D,v4.D[0x1]
18e1f5ee4	orn v3.16B,v4.16B,v3.16B
18e1f5ee8	fmov x8,d3
18e1f5eec	movi v3.2D,#0x0
18e1f5ef0	tbnz x8,#0x3f,0x18e1f5f24
18e1f5ef4	orr x8,xzr,#0xffffff000000
18e1f5ef8	movk x8,#0xc1bf, LSL #48
18e1f5efc	dup v3.2D,x8
18e1f5f00	fmaxnm v3.2D,v0.2D,v3.2D
18e1f5f04	fadd v0.2D,v0.2D,v1.2D
18e1f5f08	mov x8,#0x41c0000000000000
18e1f5f0c	dup v1.2D,x8
18e1f5f10	fminnm v0.2D,v0.2D,v1.2D
18e1f5f14	fcvtms v1.2D,v3.2D
18e1f5f18	fcvtps v0.2D,v0.2D
18e1f5f1c	sub v0.2D,v0.2D,v1.2D
18e1f5f20	uzp1 v3.4S,v1.4S,v0.4S
18e1f5f24	fmov x22,d3
18e1f5f28	mov x21,v3.D[0x1]
18e1f5f2c	stp q2,q2,[sp, #0x1b0]
18e1f5f30	ldr x8,[x19, #0x8]
18e1f5f34	str q5,[sp, #0x100]
18e1f5f38	cbz x8,0x18e1f5fa0
18e1f5f3c	ldr x8,[x8, #0x68]
18e1f5f40	cbz x8,0x18e1f5fa0
18e1f5f44	ldrb w20,[x19, #0xa8]
18e1f5f48	adrp x8,0x1ed9f8000
18e1f5f4c	ldr x8,[x8, #0x378]
18e1f5f50	cmn x8,#0x1
18e1f5f54	b.ne 0x18e1fa074
18e1f5f58	adrp x8,0x1ed9f8000
18e1f5f5c	ldr s0,[x8, #0x354]
18e1f5f60	fcvtzu w8,s0
18e1f5f64	cbz w8,0x18e1f5f94
18e1f5f68	cmp w8,#0x1
18e1f5f6c	b.eq 0x18e1f5f8c
18e1f5f70	cmp w8,#0x2
18e1f5f74	b.ne 0x18e1f5fa0
18e1f5f78	mov w20,#0x2
18e1f5f7c	b 0x18e1f5fb8
18e1f5f80	mov v0.D[0x1],v1.D[0x0]
18e1f5f84	mov v6.16B,v0.16B
18e1f5f88	b 0x18e1f5cc8
18e1f5f8c	mov x20,x8
18e1f5f90	b 0x18e1f5fb8
18e1f5f94	sub w8,w20,#0x3
18e1f5f98	cmn w8,#0x3
18e1f5f9c	b.hi 0x18e1f5fb8
18e1f5fa0	add x0,sp,#0x1a0
18e1f5fa4	mov x1,x22
18e1f5fa8	mov x2,x21
18e1f5fac	bl 0x18e1fa814
18e1f5fb0	mov x21,#0x0
18e1f5fb4	b 0x18e1f60d8
18e1f5fb8	mov x25,x23
18e1f5fbc	ldr x8,[x19, #0x8]
18e1f5fc0	ldr x0,[x8, #0x68]
18e1f5fc4	cbz x0,0x18e1f60c0
18e1f5fc8	ldr x16,[x0]
18e1f5fcc	mov x17,x0
18e1f5fd0	movk x17,#0x660e, LSL #48
18e1f5fd4	autda x16,x17
18e1f5fd8	ldr x8,[x16, #0x58]!
18e1f5fdc	movk x16,#0x60ad, LSL #48
18e1f5fe0	blraa x8,x16
18e1f5fe4	cbz x0,0x18e1f60c0
18e1f5fe8	mov x23,x0
18e1f5fec	ldrb w8,[x0, #0xc]
18e1f5ff0	cmp w8,#0x3c
18e1f5ff4	b.ne 0x18e1f60c0
18e1f5ff8	ldr x8,[x23, #0x98]
18e1f5ffc	cbz x8,0x18e1f60c0
18e1f6000	ldr x8,[x19, #0x8]
18e1f6004	ldr x9,[x8, #0x28]
18e1f6008	and x9,x9,#0xf000
18e1f600c	cmp x9,#0x5, LSL #12
18e1f6010	b.ne 0x18e1f60c0
18e1f6014	ldr x9,[x8, #0x88]
18e1f6018	cbz x9,0x18e1f6024
18e1f601c	ldr s0,[x9, #0x148]
18e1f6020	b 0x18e1f602c
18e1f6024	ldr b0,[x8, #0x26]
18e1f6028	ucvtf s0,s0
18e1f602c	fcmp s0,#0.0
18e1f6030	b.le 0x18e1f60c0
18e1f6034	ldur q0,[x8, #0x58]
18e1f6038	str q0,[sp, #0xe0]
18e1f603c	ldr x16,[x23]
18e1f6040	mov x17,x23
18e1f6044	movk x17,#0x660e, LSL #48
18e1f6048	autda x16,x17
18e1f604c	ldr x8,[x16, #0x70]!
18e1f6050	mov x0,x23
18e1f6054	movk x16,#0x5dbf, LSL #48
18e1f6058	blraa x8,x16
18e1f605c	cmp w0,#0x1
18e1f6060	b.ne 0x18e1f60c0
18e1f6064	ldr w8,[x23, #0x10]
18e1f6068	cbz w8,0x18e1f60c0
18e1f606c	ldr w8,[x23, #0x14]
18e1f6070	cbz w8,0x18e1f60c0
18e1f6074	ldr q0,[sp, #0xe0]
18e1f6078	fcmp d0,#0.0
18e1f607c	b.le 0x18e1f60c0
18e1f6080	ldr q0,[sp, #0xe0]
18e1f6084	dup d0,v0.D[0x1]
18e1f6088	fcmp d0,#0.0
18e1f608c	b.le 0x18e1f60c0
18e1f6090	stp x22,x21,[sp, #0x1a0]
18e1f6094	movi v0.2D,#0x0
18e1f6098	stp q0,q0,[sp, #0x1b0]
18e1f609c	ldr w10,[x19, #0xb0]
18e1f60a0	ldr s0,[x19, #0xac]
18e1f60a4	ldr x8,[x19, #0x8]
18e1f60a8	ldr x9,[x8, #0x88]
18e1f60ac	str w10,[sp, #0x1d0]
18e1f60b0	str s0,[sp, #0x1d4]
18e1f60b4	cbz x9,0x18e1fa034
18e1f60b8	ldr s0,[x9, #0x148]
18e1f60bc	b 0x18e1fa03c
18e1f60c0	add x0,sp,#0x1a0
18e1f60c4	mov x1,x22
18e1f60c8	mov x2,x21
18e1f60cc	bl 0x18e1fa814
18e1f60d0	mov x21,#0x0
18e1f60d4	mov x23,x25
18e1f60d8	add x0,sp,#0x140
18e1f60dc	add x1,sp,#0x1a0
18e1f60e0	bl 0x18e1fa86c
18e1f60e4	ldr x0,[sp, #0x1c8]
18e1f60e8	cbz x0,0x18e1f60f0
18e1f60ec	bl 0x18e2156f4
18e1f60f0	ldr x0,[sp, #0x1b8]
18e1f60f4	cbz x0,0x18e1f60fc
18e1f60f8	bl 0x18e2156f4
18e1f60fc	ldr x3,[sp, #0x78]
18e1f6100	ldp q5,q2,[sp, #0x100]
18e1f6104	fcmeq v0.2D,v2.2D,#0.0
18e1f6108	dup v1.2D,v0.D[0x1]
18e1f610c	orr v0.16B,v1.16B,v0.16B
18e1f6110	fmov x8,d0
18e1f6114	ldr x10,[sp, #0xf8]
18e1f6118	ldr q3,[sp, #0x120]
18e1f611c	movi v4.2D,#0x0
18e1f6120	tbnz x8,#0x3f,0x18e1f616c
18e1f6124	fcmeq v0.2D,v2.2D,v2.2D
18e1f6128	mvn v1.16B,v0.16B
18e1f612c	dup v1.2D,v1.D[0x1]
18e1f6130	orn v0.16B,v1.16B,v0.16B
18e1f6134	fmov x8,d0
18e1f6138	tbnz x8,#0x3f,0x18e1f616c
18e1f613c	orr x8,xzr,#0xffffff000000
18e1f6140	movk x8,#0xc1bf, LSL #48
18e1f6144	dup v0.2D,x8
18e1f6148	fmaxnm v0.2D,v5.2D,v0.2D
18e1f614c	fadd v1.2D,v5.2D,v2.2D
18e1f6150	mov x8,#0x41c0000000000000
18e1f6154	dup v2.2D,x8
18e1f6158	fminnm v1.2D,v1.2D,v2.2D
18e1f615c	fcvtms v0.2D,v0.2D
18e1f6160	fcvtps v1.2D,v1.2D
18e1f6164	sub v1.2D,v1.2D,v0.2D
18e1f6168	uzp1 v4.4S,v0.4S,v1.4S
18e1f616c	ext v0.16B,v4.16B,v4.16B,0x8
18e1f6170	cmle v1.2S,v0.2S,#0
18e1f6174	umaxp v1.2S,v1.2S,v1.2S
18e1f6178	fmov w8,s1
18e1f617c	tbnz w8,#0x0,0x18e1f61c0
18e1f6180	ext v1.16B,v3.16B,v3.16B,0x8
18e1f6184	cmle v2.2S,v1.2S,#0
18e1f6188	umaxp v2.2S,v2.2S,v2.2S
18e1f618c	fmov w8,s2
18e1f6190	tbnz w8,#0x0,0x18e1f61b8
18e1f6194	add v2.2S,v4.2S,v0.2S
18e1f6198	add v1.2S,v3.2S,v1.2S
18e1f619c	smax v0.2S,v4.2S,v3.2S
18e1f61a0	smin v1.2S,v2.2S,v1.2S
18e1f61a4	sub v1.2S,v1.2S,v0.2S
18e1f61a8	cmle v2.2S,v1.2S,#0
18e1f61ac	umaxp v2.2S,v2.2S,v2.2S
18e1f61b0	fmov w8,s2
18e1f61b4	tbz w8,#0x0,0x18e1f682c
18e1f61b8	movi v0.2D,#0x0
18e1f61bc	mov v4.D[0x1],v0.D[0x1]
18e1f61c0	mov w8,v4.S[0x2]
18e1f61c4	mov w9,v4.S[0x3]
18e1f61c8	cmp w8,w9
18e1f61cc	csel w8,w8,w9,lt
18e1f61d0	cmp w8,#0x1
18e1f61d4	b.lt 0x18e1f61fc
18e1f61d8	adrp x8,0x1ed9f8000
18e1f61dc	add x8,x8,#0x598
18e1f61e0	ldrb w9,[x8]
18e1f61e4	tbnz w9,#0x0,0x18e1f61fc
18e1f61e8	ldrb w8,[x8, #0x7b]
18e1f61ec	tbnz w8,#0x0,0x18e1f61fc
18e1f61f0	cbz w26,0x18e1f6244
18e1f61f4	ldr x19,[x3, #0x6f20]
18e1f61f8	b 0x18e1f6248
18e1f61fc	stp xzr,xzr,[sp, #0x1b8]
18e1f6200	str xzr,[sp, #0x1c8]
18e1f6204	add x0,sp,#0x1a0
18e1f6208	mov x1,#0x0
18e1f620c	mov x2,#0x0
18e1f6210	bl 0x18e1fa814
18e1f6214	add x0,sp,#0x140
18e1f6218	add x1,sp,#0x1a0
18e1f621c	bl 0x18e1fa86c
18e1f6220	ldr x0,[sp, #0x1c8]
18e1f6224	cbz x0,0x18e1f622c
18e1f6228	bl 0x18e2156f4
18e1f622c	ldr x0,[sp, #0x1b8]
18e1f6230	cbz x0,0x18e1f6238
18e1f6234	bl 0x18e2156f4
18e1f6238	ldr x3,[sp, #0x78]
18e1f623c	ldr x10,[sp, #0xf8]
18e1f6240	cbnz w26,0x18e1f61f4
18e1f6244	add x19,sp,#0x140
18e1f6248	ldr w8,[x23, #0xef8]
18e1f624c	cmp x10,x8
18e1f6250	b.ne 0x18e1f6338
18e1f6254	lsl x8,x10,#0x7
18e1f6258	sub x2,x8,x10, LSL #0x4
18e1f625c	ldr x1,[x3, #0x6ef0]
18e1f6260	add x0,sp,#0x200
18e1f6264	mov x20,x3
18e1f6268	bl 0x1900f5fe0
18e1f626c	cbz w0,0x18e1f627c
18e1f6270	mov w8,#0x1
18e1f6274	mov x3,x20
18e1f6278	b 0x18e1f633c
18e1f627c	ldr x8,[x20, #0x6f20]
18e1f6280	ldr w9,[x19]
18e1f6284	ldr w10,[x8]
18e1f6288	cmp w9,w10
18e1f628c	mov x3,x20
18e1f6290	b.ne 0x18e1f6338
18e1f6294	ldr w9,[x19, #0x4]
18e1f6298	ldr w10,[x8, #0x4]
18e1f629c	cmp w9,w10
18e1f62a0	b.ne 0x18e1f6338
18e1f62a4	ldr w9,[x19, #0x8]
18e1f62a8	ldr w10,[x8, #0x8]
18e1f62ac	cmp w9,w10
18e1f62b0	b.ne 0x18e1f6338
18e1f62b4	ldr w9,[x19, #0xc]
18e1f62b8	ldr w10,[x8, #0xc]
18e1f62bc	cmp w9,w10
18e1f62c0	b.ne 0x18e1f6338
18e1f62c4	ldr d0,[x19, #0x38]
18e1f62c8	ldr d1,[x8, #0x38]
18e1f62cc	fcmp d0,d1
18e1f62d0	b.ne 0x18e1f6338
18e1f62d4	ldr d0,[x19, #0x40]
18e1f62d8	ldr d1,[x8, #0x40]
18e1f62dc	fcmp d0,d1
18e1f62e0	b.ne 0x18e1f6338
18e1f62e4	ldr d0,[x19, #0x48]
18e1f62e8	ldr d1,[x8, #0x48]
18e1f62ec	fcmp d0,d1
18e1f62f0	b.ne 0x18e1f6338
18e1f62f4	ldr d0,[x19, #0x50]
18e1f62f8	ldr d1,[x8, #0x50]
18e1f62fc	fcmp d0,d1
18e1f6300	b.ne 0x18e1f6338
18e1f6304	ldr w9,[x19, #0x30]
18e1f6308	ldr w10,[x8, #0x30]
18e1f630c	cmp w9,w10
18e1f6310	b.ne 0x18e1f6338
18e1f6314	ldrb w9,[x19, #0x58]
18e1f6318	ldrb w10,[x8, #0x58]
18e1f631c	cmp w9,w10
18e1f6320	b.ne 0x18e1f6338
18e1f6324	ldr s0,[x19, #0x34]
18e1f6328	ldr s1,[x8, #0x34]
18e1f632c	fcmp s0,s1
18e1f6330	cset w8,ne
18e1f6334	b 0x18e1f633c
18e1f6338	mov w8,#0x1
18e1f633c	ldr x10,[sp, #0x90]
18e1f6340	ldr x9,[x10, #0x520]
18e1f6344	ldr x10,[x10, #0x518]
18e1f6348	subs x9,x9,x10
18e1f634c	b.eq 0x18e1f63a8
18e1f6350	mov x11,#0x0
18e1f6354	asr x9,x9,#0x3
18e1f6358	mov x12,#0x6db7
18e1f635c	movk x12,#0xb6db, LSL #16
18e1f6360	movk x12,#0xdb6d, LSL #32
18e1f6364	movk x12,#0x6db6, LSL #48
18e1f6368	mul x9,x9,x12
18e1f636c	cmp x9,#0x4
18e1f6370	mov x12,#0x4
18e1f6374	csel x9,x9,x12,cc
18e1f6378	lsl x12,x11,#0x6
18e1f637c	sub x13,x12,x11, LSL #0x3
18e1f6380	add x12,x10,x13
18e1f6384	ldrb w13,[x12, #0x2f]
18e1f6388	cmp w13,#0x1
18e1f638c	b.ne 0x18e1f639c
18e1f6390	ldrb w12,[x12, #0x2e]
18e1f6394	cmp w12,#0x1
18e1f6398	b.ne 0x18e1f63ac
18e1f639c	add x11,x11,#0x1
18e1f63a0	cmp x9,x11
18e1f63a4	b.ne 0x18e1f6378
18e1f63a8	mov w11,#0xffffffff
18e1f63ac	ldrb w12,[x23, #0x540]
18e1f63b0	cmp w12,#0x4
18e1f63b4	mov w9,#0x1
18e1f63b8	lsl w9,w9,w12
18e1f63bc	mov w13,#0x19
18e1f63c0	and w9,w9,w13
18e1f63c4	ccmp w9,#0x0,#0x4,ls
18e1f63c8	b.eq 0x18e1f64a4
18e1f63cc	tbnz w11,#0x1f,0x18e1f642c
18e1f63d0	mov w9,#0x6c0c
18e1f63d4	add x9,x3,x9
18e1f63d8	mov w13,#0x3c
18e1f63dc	umull x13,w11,w13
18e1f63e0	ldrb w9,[x9, x13]
18e1f63e4	mov x13,x11
18e1f63e8	tbz w9,#0x0,0x18e1f642c
18e1f63ec	ldr x9,[sp, #0x90]
18e1f63f0	ldrb w9,[x9, #0x592]
18e1f63f4	ubfx w9,w9,#0x2,#0x1
18e1f63f8	tst w13,w11
18e1f63fc	b.lt 0x18e1f6478
18e1f6400	tbnz w13,#0x1f,0x18e1f64b4
18e1f6404	mov w10,#0x6c0c
18e1f6408	add x10,x3,x10
18e1f640c	mov w11,#0x3c
18e1f6410	umull x11,w13,w11
18e1f6414	add x12,x10,x11
18e1f6418	add x10,x12,#0x4
18e1f641c	ldr d4,[x12, #0x18]
18e1f6420	ldr s0,[x12, #0x20]
18e1f6424	mov v1.16B,v0.16B
18e1f6428	b 0x18e1f64f0
18e1f642c	mov x13,#0x0
18e1f6430	mov w9,#0x6c0c
18e1f6434	add x9,x3,x9
18e1f6438	lsl x14,x13,#0x6
18e1f643c	sub x15,x14,x13, LSL #0x2
18e1f6440	add x14,x9,x15
18e1f6444	ldrb w15,[x14]
18e1f6448	cmp w15,#0x1
18e1f644c	b.ne 0x18e1f645c
18e1f6450	ldr s0,[x14, #0x30]
18e1f6454	fcmp s0,#0.0
18e1f6458	b.gt 0x18e1f63ec
18e1f645c	add x13,x13,#0x1
18e1f6460	cmp x13,#0x4
18e1f6464	b.ne 0x18e1f6438
18e1f6468	ldr x9,[sp, #0x90]
18e1f646c	ldrb w9,[x9, #0x592]
18e1f6470	ubfx w9,w9,#0x2,#0x1
18e1f6474	tbz w11,#0x1f,0x18e1f64b4
18e1f6478	sub w10,w12,#0x3
18e1f647c	cmp w10,#0x1
18e1f6480	b.hi 0x18e1f6588
18e1f6484	ldr x10,[x3, #0x6f28]
18e1f6488	ldr w11,[x10]
18e1f648c	str w11,[sp, #0x24]
18e1f6490	ldur d4,[x10, #0x4]
18e1f6494	ldp s10,s9,[x10, #0xc]
18e1f6498	orr w8,w8,w9
18e1f649c	tbnz w8,#0x0,0x18e1f65bc
18e1f64a0	b 0x18e1f9b94
18e1f64a4	ldr x9,[sp, #0x90]
18e1f64a8	ldrb w9,[x9, #0x592]
18e1f64ac	ubfx w9,w9,#0x2,#0x1
18e1f64b0	tbnz w11,#0x1f,0x18e1f6588
18e1f64b4	mov w12,#0x38
18e1f64b8	smull x11,w11,w12
18e1f64bc	add x12,x10,x11
18e1f64c0	add x10,x12,#0x28
18e1f64c4	ldp d1,d0,[x12, #0x8]
18e1f64c8	ldr d2,[x3, #0xb0]
18e1f64cc	scvtf v2.2S,v2.2S
18e1f64d0	ldr d3,[x3, #0xe0]
18e1f64d4	scvtf v3.2S,v3.2S
18e1f64d8	fdiv v2.2S,v2.2S,v3.2S
18e1f64dc	fmul v0.2S,v2.2S,v0.2S
18e1f64e0	fmul v4.2S,v2.2S,v1.2S
18e1f64e4	movi v1.2S,#0x3f, LSL #24
18e1f64e8	fmla v4.2S,v1.2S,v0.2S
18e1f64ec	dup s1,v0.S[0x1]
18e1f64f0	ldr w12,[x10]
18e1f64f4	fcmp s0,s1
18e1f64f8	fcsel s0,s1,s0,mi
18e1f64fc	fmov s1,0x3f800000
18e1f6500	fmov s2,0x3f000000
18e1f6504	fmadd s1,s0,s2,s1
18e1f6508	fadd s0,s1,s1
18e1f650c	fmul s1,s1,s1
18e1f6510	cmp w12,#0x2
18e1f6514	movi v2.2D,#0x0
18e1f6518	fcsel s9,s0,s2,eq
18e1f651c	fcsel s10,s2,s1,eq
18e1f6520	ldr x10,[x3, #0x6f28]
18e1f6524	ldr w11,[x10]
18e1f6528	str w12,[sp, #0x24]
18e1f652c	cmp w11,w12
18e1f6530	b.ne 0x18e1f6574
18e1f6534	ldr s2,[x10, #0x4]
18e1f6538	fcmp s2,s4
18e1f653c	b.ne 0x18e1f6574
18e1f6540	ldr s2,[x10, #0x8]
18e1f6544	dup s3,v4.S[0x1]
18e1f6548	fcmp s2,s3
18e1f654c	b.ne 0x18e1f6574
18e1f6550	ldr w11,[sp, #0x24]
18e1f6554	cmp w11,#0x2
18e1f6558	mov w11,#0xc
18e1f655c	mov w12,#0x10
18e1f6560	csel x11,x12,x11,eq
18e1f6564	ldr s2,[x10,x11]
18e1f6568	fcsel s0,s0,s1,eq
18e1f656c	fcmp s2,s0
18e1f6570	b.eq 0x18e1f6498
18e1f6574	ldr w8,[sp, #0x24]
18e1f6578	str w8,[x10]
18e1f657c	stur d4,[x10, #0x4]
18e1f6580	stp s10,s9,[x10, #0xc]
18e1f6584	b 0x18e1f65bc
18e1f6588	ldr x10,[x3, #0x6f28]
18e1f658c	ldr s0,[x10, #0xc]
18e1f6590	fcmp s0,#0.0
18e1f6594	b.ne 0x18e1f65a4
18e1f6598	ldr s0,[x10, #0x10]
18e1f659c	fcmp s0,#0.0
18e1f65a0	b.eq 0x18e1f6838
18e1f65a4	str wzr,[sp, #0x24]
18e1f65a8	movi d4,#0x0
18e1f65ac	stp xzr,xzr,[x10]
18e1f65b0	movi v10.2D,#0x0
18e1f65b4	movi v9.2D,#0x0
18e1f65b8	str wzr,[x10, #0x10]
18e1f65bc	str q4,[sp, #0x10]
18e1f65c0	ldr x1,[x3, #0x6f20]
18e1f65c4	str x27,[sp]
18e1f65c8	cbz w26,0x18e1f65d8
18e1f65cc	add x0,sp,#0x140
18e1f65d0	bl 0x18e1fa86c
18e1f65d4	b 0x18e1f6980
18e1f65d8	ldrb w8,[sp, #0x198]
18e1f65dc	cbz w8,0x18e1f6660
18e1f65e0	ldr d0,[x1, #0x38]
18e1f65e4	ldr d1,[sp, #0x178]
18e1f65e8	fcmp d0,d1
18e1f65ec	b.ne 0x18e1f669c
18e1f65f0	ldr d1,[x1, #0x40]
18e1f65f4	ldr d2,[sp, #0x180]
18e1f65f8	fcmp d1,d2
18e1f65fc	b.ne 0x18e1f669c
18e1f6600	ldr d1,[x1, #0x48]
18e1f6604	ldr d2,[sp, #0x188]
18e1f6608	fcmp d1,d2
18e1f660c	b.ne 0x18e1f669c
18e1f6610	ldr d1,[x1, #0x50]
18e1f6614	ldr d2,[sp, #0x190]
18e1f6618	fcmp d1,d2
18e1f661c	b.ne 0x18e1f669c
18e1f6620	ldr w8,[x1, #0x8]
18e1f6624	ldr w9,[sp, #0x148]
18e1f6628	cmp w8,w9
18e1f662c	b.ne 0x18e1f669c
18e1f6630	ldr w8,[x1, #0xc]
18e1f6634	ldr w9,[sp, #0x14c]
18e1f6638	cmp w8,w9
18e1f663c	b.ne 0x18e1f669c
18e1f6640	ldr x8,[x1, #0x20]
18e1f6644	cbz x8,0x18e1f669c
18e1f6648	ldr w8,[x1, #0x30]
18e1f664c	ldr w9,[sp, #0x170]
18e1f6650	cmp w8,w9
18e1f6654	b.ne 0x18e1f669c
18e1f6658	ldrb w8,[x1, #0x58]
18e1f665c	cbz w8,0x18e1f669c
18e1f6660	ldr q0,[x1, #0x10]
18e1f6664	stp xzr,xzr,[x1, #0x10]
18e1f6668	ldr x0,[sp, #0x158]
18e1f666c	str q0,[sp, #0x150]
18e1f6670	cbz x0,0x18e1f667c
18e1f6674	bl 0x18e2156f4
18e1f6678	ldr x3,[sp, #0x78]
18e1f667c	ldr x8,[x3, #0x6f20]
18e1f6680	ldr q0,[x8, #0x20]
18e1f6684	stp xzr,xzr,[x8, #0x20]
18e1f6688	ldr x0,[sp, #0x168]
18e1f668c	str q0,[sp, #0x160]
18e1f6690	cbz x0,0x18e1f6984
18e1f6694	bl 0x18e2156f4
18e1f6698	b 0x18e1f6980
18e1f669c	ldr w8,[sp, #0x148]
18e1f66a0	ldr w9,[sp, #0x14c]
18e1f66a4	cmp w8,w9
18e1f66a8	csel w8,w8,w9,lt
18e1f66ac	cmp w8,#0x0
18e1f66b0	b.le 0x18e1f6974
18e1f66b4	add x8,sp,#0x79
18e1f66b8	ldur q2,[x8, #0xff]
18e1f66bc	add x8,sp,#0x89
18e1f66c0	ldur q1,[x8, #0xff]
18e1f66c4	fcmeq v3.2D,v1.2D,#0.0
18e1f66c8	dup v4.2D,v3.D[0x1]
18e1f66cc	orr v3.16B,v4.16B,v3.16B
18e1f66d0	fmov x8,d3
18e1f66d4	movi v5.2D,#0x0
18e1f66d8	tbnz x8,#0x3f,0x18e1f6724
18e1f66dc	fcmeq v3.2D,v1.2D,v1.2D
18e1f66e0	mvn v4.16B,v3.16B
18e1f66e4	dup v4.2D,v4.D[0x1]
18e1f66e8	orn v3.16B,v4.16B,v3.16B
18e1f66ec	fmov x8,d3
18e1f66f0	tbnz x8,#0x3f,0x18e1f6724
18e1f66f4	orr x8,xzr,#0xffffff000000
18e1f66f8	movk x8,#0xc1bf, LSL #48
18e1f66fc	dup v3.2D,x8
18e1f6700	fmaxnm v3.2D,v2.2D,v3.2D
18e1f6704	fadd v4.2D,v2.2D,v1.2D
18e1f6708	mov x8,#0x41c0000000000000
18e1f670c	dup v5.2D,x8
18e1f6710	fminnm v4.2D,v4.2D,v5.2D
18e1f6714	fcvtms v3.2D,v3.2D
18e1f6718	fcvtps v4.2D,v4.2D
18e1f671c	sub v4.2D,v4.2D,v3.2D
18e1f6720	uzp1 v5.4S,v3.4S,v4.4S
18e1f6724	ldr x8,[x1, #0x10]
18e1f6728	cbz x8,0x18e1f67a4
18e1f672c	fcmp d0,d2
18e1f6730	b.ne 0x18e1f67a4
18e1f6734	dup d0,v2.D[0x1]
18e1f6738	ldr d2,[x1, #0x40]
18e1f673c	fcmp d2,d0
18e1f6740	b.ne 0x18e1f67a4
18e1f6744	ldr d0,[x1, #0x48]
18e1f6748	fcmp d0,d1
18e1f674c	b.ne 0x18e1f67a4
18e1f6750	dup d0,v1.D[0x1]
18e1f6754	ldr d1,[x1, #0x50]
18e1f6758	fcmp d1,d0
18e1f675c	b.ne 0x18e1f67a4
18e1f6760	ldr w8,[x1, #0x30]
18e1f6764	ldr w9,[sp, #0x170]
18e1f6768	cmp w8,w9
18e1f676c	b.ne 0x18e1f67a4
18e1f6770	ldr x8,[x1, #0x18]
18e1f6774	ldr q0,[x1, #0x10]
18e1f6778	cbz x8,0x18e1f6788
18e1f677c	add x8,x8,#0x8
18e1f6780	mov w9,#0x1
18e1f6784	ldadd x9,x8,[x8]
18e1f6788	ldr x0,[sp, #0x158]
18e1f678c	str q0,[sp, #0x150]
18e1f6790	cbz x0,0x18e1f9c1c
18e1f6794	str q5,[sp, #0x110]
18e1f6798	bl 0x18e2156f4
18e1f679c	ldr q5,[sp, #0x110]
18e1f67a0	b 0x18e1f9c1c
18e1f67a4	cbz x21,0x18e1f6974
18e1f67a8	mov w19,v5.S[0x2]
18e1f67ac	mov w22,v5.S[0x3]
18e1f67b0	cmp w19,w22
18e1f67b4	csel w8,w19,w22,lt
18e1f67b8	cmp w8,#0x1
18e1f67bc	b.lt 0x18e1f6974
18e1f67c0	str q5,[sp, #0x110]
18e1f67c4	mov x0,x21
18e1f67c8	mov w1,#0x1
18e1f67cc	mov x2,#0x0
18e1f67d0	bl 0x190117230
18e1f67d4	cbz w0,0x18e1f684c
18e1f67d8	adrp x8,0x1eb68e000
18e1f67dc	ldr x8,[x8, #0x248]
18e1f67e0	cmn x8,#0x1
18e1f67e4	b.ne 0x18e1fa0dc
18e1f67e8	adrp x8,0x1eb68e000
18e1f67ec	ldr x20,[x8, #0x250]
18e1f67f0	mov x0,x20
18e1f67f4	mov w1,#0x10
18e1f67f8	bl 0x1900f60c0
18e1f67fc	cbz w0,0x18e1f6974
18e1f6800	strh wzr,[sp, #0x1a0]
18e1f6804	adrp x0,0x18de24000
18e1f6808	add x0,x0,#0x0
18e1f680c	adrp x3,0x18e2a7000
18e1f6810	add x3,x3,#0x444
18e1f6814	add x4,sp,#0x1a0
18e1f6818	mov x1,x20
18e1f681c	mov w2,#0x10
18e1f6820	mov w5,#0x2
18e1f6824	bl 0x1900f5b50
18e1f6828	b 0x18e1f6974
18e1f682c	mov v0.D[0x1],v1.D[0x0]
18e1f6830	mov v4.16B,v0.16B
18e1f6834	b 0x18e1f61c0
18e1f6838	str wzr,[sp, #0x24]
18e1f683c	movi d4,#0x0
18e1f6840	movi v9.2D,#0x0
18e1f6844	movi v10.2D,#0x0
18e1f6848	b 0x18e1f6498
18e1f684c	mov x26,x23
18e1f6850	mov x0,x21
18e1f6854	mov x1,#0x0
18e1f6858	bl 0x190117110
18e1f685c	mov x20,x0
18e1f6860	mov x0,x21
18e1f6864	mov x1,#0x0
18e1f6868	bl 0x1901170b0
18e1f686c	ldr q0,[sp, #0x110]
18e1f6870	smov x8,v0.S[0x1]
18e1f6874	mul x8,x20,x8
18e1f6878	add x9,x0,x8
18e1f687c	fmov w8,s0
18e1f6880	add x8,x9,w8, SXTW  #0x2
18e1f6884	sxtw x23,w22
18e1f6888	stp x8,x23,[sp, #0x1a0]
18e1f688c	sxtw x25,w19
18e1f6890	stp x25,x20,[sp, #0x1b0]
18e1f6894	mul w8,w19,w22
18e1f6898	sxtw x1,w8
18e1f689c	sub x0,x29,#0xc0
18e1f68a0	bl 0x18e215758
18e1f68a4	ldur x8,[x29, #-0xc0]
18e1f68a8	stp x8,x23,[x29, #-0xe0]
18e1f68ac	stp x25,x25,[x29, #-0xd0]
18e1f68b0	add x0,sp,#0x1a0
18e1f68b4	sub x1,x29,#0xe0
18e1f68b8	mov w2,#0x3
18e1f68bc	mov w3,#0x0
18e1f68c0	bl 0x190118890
18e1f68c4	mov x20,x0
18e1f68c8	mov x0,x21
18e1f68cc	mov w1,#0x1
18e1f68d0	mov x2,#0x0
18e1f68d4	bl 0x1901172a0
18e1f68d8	cbz x20,0x18e1f6944
18e1f68dc	adrp x8,0x1eb68e000
18e1f68e0	ldr x8,[x8, #0x248]
18e1f68e4	cmn x8,#0x1
18e1f68e8	b.ne 0x18e1fa0f4
18e1f68ec	mov x23,x26
18e1f68f0	adrp x8,0x1eb68e000
18e1f68f4	ldr x21,[x8, #0x250]
18e1f68f8	mov x0,x21
18e1f68fc	mov w1,#0x10
18e1f6900	bl 0x1900f60c0
18e1f6904	cbz w0,0x18e1f6960
18e1f6908	adrp x8,0x18e25d000
18e1f690c	ldr d0,[x8, #0xb90]
18e1f6910	str s0,[sp, #0x130]
18e1f6914	add x8,sp,#0x35
18e1f6918	stur x20,[x8, #0xff]
18e1f691c	adrp x0,0x18de24000
18e1f6920	add x0,x0,#0x0
18e1f6924	adrp x3,0x18e2a7000
18e1f6928	add x3,x3,#0x486
18e1f692c	add x4,sp,#0x130
18e1f6930	mov x1,x21
18e1f6934	mov w2,#0x10
18e1f6938	mov w5,#0xc
18e1f693c	bl 0x1900f5b50
18e1f6940	b 0x18e1f6960
18e1f6944	ldur q0,[x29, #-0xc0]
18e1f6948	stp xzr,xzr,[x29, #-0xc0]
18e1f694c	ldr x0,[sp, #0x158]
18e1f6950	str q0,[sp, #0x150]
18e1f6954	mov x23,x26
18e1f6958	cbz x0,0x18e1f6960
18e1f695c	bl 0x18e2156f4
18e1f6960	ldur x0,[x29, #-0xb8]
18e1f6964	cbz x0,0x18e1f696c
18e1f6968	bl 0x18e2156f4
18e1f696c	ldr q5,[sp, #0x110]
18e1f6970	cbz x20,0x18e1f9c1c
18e1f6974	ldp x1,x2,[sp, #0x140]
18e1f6978	add x0,sp,#0x140
18e1f697c	bl 0x18e1fa814
18e1f6980	ldr x3,[sp, #0x78]
18e1f6984	ldr x0,[x3, #0x6f20]
18e1f6988	add x1,sp,#0x140
18e1f698c	bl 0x18e1fa86c
18e1f6990	ldr x19,[sp, #0xf8]
18e1f6994	lsl x8,x19,#0x7
18e1f6998	sub x2,x8,x19, LSL #0x4
18e1f699c	ldr x8,[sp, #0x78]
18e1f69a0	ldr x0,[x8, #0x6ef0]
18e1f69a4	add x1,sp,#0x200
18e1f69a8	bl 0x1900f5ff0
18e1f69ac	ldr x0,[sp, #0x78]
18e1f69b0	str w19,[x23, #0xef8]
18e1f69b4	ldr q0,[sp, #0x120]
18e1f69b8	str q0,[x0, #0x6f00]
18e1f69bc	ldrb w8,[x28, #0x627]
18e1f69c0	cmp w8,#0x1
18e1f69c4	b.eq 0x18e1f9dac
18e1f69c8	ldr x16,[x0]
18e1f69cc	mov x17,x0
18e1f69d0	movk x17,#0x27e3, LSL #48
18e1f69d4	autda x16,x17
18e1f69d8	mov x17,#0x4b8
18e1f69dc	add x16,x16,x17
18e1f69e0	ldr x8,[x16]
18e1f69e4	movk x16,#0xaef0, LSL #48
18e1f69e8	blraa x8,x16
18e1f69ec	ldr q2,[sp, #0x120]
18e1f69f0	fmov s0,0x3f000000
18e1f69f4	cmp w0,#0x8
18e1f69f8	add x23,sp,#0x1a0
18e1f69fc	b.hi 0x18e1f6a38
18e1f6a00	mov w8,#0x1
18e1f6a04	lsl w8,w8,w0
18e1f6a08	tst w8,#0x18
18e1f6a0c	b.ne 0x18e1f6a54
18e1f6a10	tst w8,#0x60
18e1f6a14	b.ne 0x18e1f6a64
18e1f6a18	mov w8,#0x1
18e1f6a1c	lsl w8,w8,w0
18e1f6a20	tst w8,#0x180
18e1f6a24	b.eq 0x18e1f6a38
18e1f6a28	mov w19,#0x0
18e1f6a2c	adrp x8,0x18e25f000
18e1f6a30	ldr q1,[x8, #0xaa0]
18e1f6a34	b 0x18e1f6aa8
18e1f6a38	sub w8,w0,#0x1
18e1f6a3c	cmp w8,#0x2
18e1f6a40	b.cs 0x18e1f6a74
18e1f6a44	mov w19,#0x0
18e1f6a48	adrp x8,0x18e25f000
18e1f6a4c	ldr q1,[x8, #0xa70]
18e1f6a50	b 0x18e1f6aa8
18e1f6a54	mov w19,#0x0
18e1f6a58	adrp x8,0x18e25f000
18e1f6a5c	ldr q1,[x8, #0xac0]
18e1f6a60	b 0x18e1f6aa8
18e1f6a64	mov w19,#0x0
18e1f6a68	adrp x8,0x18e25f000
18e1f6a6c	ldr q1,[x8, #0xab0]
18e1f6a70	b 0x18e1f6aa8
18e1f6a74	cbnz w0,0x18e1f6aa0
18e1f6a78	adrp x8,0x1ed9f8000
18e1f6a7c	ldrb w8,[x8, #0x622]
18e1f6a80	cmp w8,#0x1
18e1f6a84	b.eq 0x18e1fa0b0
18e1f6a88	adrp x8,0x18e25f000
18e1f6a8c	ldr q1,[x8, #0xa80]
18e1f6a90	mov w19,#0x1
18e1f6a94	adrp x8,0x18e25f000
18e1f6a98	ldr s0,[x8, #0xe48]
18e1f6a9c	b 0x18e1f6aa8
18e1f6aa0	mov w19,#0x0
18e1f6aa4	movi v1.4S,#0x3f, LSL #24
18e1f6aa8	stur q1,[x29, #-0xe0]
18e1f6aac	stur s0,[x29, #-0xd0]
18e1f6ab0	mov w8,#0x3f000000
18e1f6ab4	stur w8,[x29, #-0xcc]
18e1f6ab8	str xzr,[sp, #0x130]
18e1f6abc	fmov w8,s2
18e1f6ac0	str w8,[sp, #0x28]
18e1f6ac4	scvtf d0,w8
18e1f6ac8	mov w22,v2.S[0x1]
18e1f6acc	scvtf d1,w22
18e1f6ad0	ldr w8,[sp, #0x30]
18e1f6ad4	scvtf d2,w8
18e1f6ad8	scvtf d3,w24
18e1f6adc	add x1,sp,#0x130
18e1f6ae0	bl 0x190119d00
18e1f6ae4	str xzr,[sp, #0x1f8]
18e1f6ae8	movi v0.2D,#0x0
18e1f6aec	stur q0,[x23, #0x48]
18e1f6af0	stur q0,[x23, #0x38]
18e1f6af4	stur q0,[x23, #0x28]
18e1f6af8	stur q0,[x23, #0x18]
18e1f6afc	ldr x12,[sp, #0x78]
18e1f6b00	ldr x20,[x12, #0x6f20]
18e1f6b04	add x21,sp,#0x1a0
18e1f6b08	ldrb w14,[x20, #0x58]
18e1f6b0c	cbz w14,0x18e1f6b48
18e1f6b10	ldr x9,[x20, #0x20]
18e1f6b14	mov x8,x20
18e1f6b18	ldr x13,[sp, #0xf8]
18e1f6b1c	ldr q2,[sp, #0x10]
18e1f6b20	cbnz x9,0x18e1f6b54
18e1f6b24	ldp x1,x2,[x20]
18e1f6b28	mov x0,x20
18e1f6b2c	bl 0x18e1fa814
18e1f6b30	ldr q2,[sp, #0x10]
18e1f6b34	ldr x13,[sp, #0xf8]
18e1f6b38	ldr x12,[sp, #0x78]
18e1f6b3c	ldrb w14,[x20, #0x58]
18e1f6b40	ldr x8,[x12, #0x6f20]
18e1f6b44	b 0x18e1f6b54
18e1f6b48	mov x8,x20
18e1f6b4c	ldr x13,[sp, #0xf8]
18e1f6b50	ldr q2,[sp, #0x10]
18e1f6b54	ldr s0,[x20, #0x34]
18e1f6b58	mov w9,#0x437f0000
18e1f6b5c	fmov s1,w9
18e1f6b60	fmul s0,s0,s1
18e1f6b64	fcmp s0,s1
18e1f6b68	cset w9,mi
18e1f6b6c	fcmp s0,#0.0
18e1f6b70	cset w10,mi
18e1f6b74	csel w9,wzr,w9,pl
18e1f6b78	fcmp s0,s1
18e1f6b7c	str xzr,[sp, #0x1e0]
18e1f6b80	ldr q1,[x20]
18e1f6b84	stur q1,[x21, #0x28]
18e1f6b88	strb w14,[sp, #0x1e0]
18e1f6b8c	ldr x15,[x20, #0x20]
18e1f6b90	csinc w10,w10,wzr,mi
18e1f6b94	sub w9,w9,#0x1
18e1f6b98	fcvtzs w11,s0
18e1f6b9c	cmp w10,#0x0
18e1f6ba0	csel w9,w9,w11,ne
18e1f6ba4	str w9,[sp, #0x90]
18e1f6ba8	strb w9,[sp, #0x1e1]
18e1f6bac	ldr w9,[sp, #0x30]
18e1f6bb0	ldr w10,[sp, #0x28]
18e1f6bb4	add w20,w9,w10
18e1f6bb8	str w10,[sp, #0x1a0]
18e1f6bbc	str w20,[sp, #0x1a4]
18e1f6bc0	add w9,w24,w22
18e1f6bc4	str w22,[sp, #0x1a8]
18e1f6bc8	str w9,[sp, #0x2c]
18e1f6bcc	str w9,[sp, #0x1ac]
18e1f6bd0	add x9,sp,#0x200
18e1f6bd4	str x9,[sp, #0x1b0]
18e1f6bd8	str w13,[sp, #0x1b8]
18e1f6bdc	sub x9,x29,#0xe0
18e1f6be0	str x15,[sp, #0xb0]
18e1f6be4	str x15,[sp, #0x1d8]
18e1f6be8	str x9,[sp, #0x1c0]
18e1f6bec	ldr w9,[sp, #0x24]
18e1f6bf0	str w9,[sp, #0x1e8]
18e1f6bf4	stur d2,[x23, #0x4c]
18e1f6bf8	str s10,[sp, #0x1f4]
18e1f6bfc	str s9,[sp, #0x1f8]
18e1f6c00	ldr w9,[x8, #0x8]
18e1f6c04	cbz w9,0x18e1f6c34
18e1f6c08	ldr w10,[x8, #0xc]
18e1f6c0c	cmp w10,#0x0
18e1f6c10	cset w9,ne
18e1f6c14	cbz w10,0x18e1f6c34
18e1f6c18	ldr x9,[x8, #0x20]
18e1f6c1c	cbz x9,0x18e1f6c3c
18e1f6c20	ldrb w8,[x8, #0x58]
18e1f6c24	sub w8,w8,#0x1
18e1f6c28	cmp w8,#0x2
18e1f6c2c	cset w8,cc
18e1f6c30	b 0x18e1f6c40
18e1f6c34	mov w8,#0x0
18e1f6c38	b 0x18e1f6c44
18e1f6c3c	mov w8,#0x0
18e1f6c40	mov w9,#0x1
18e1f6c44	fcmp s10,#0.0
18e1f6c48	b.ne 0x18e1f7644
18e1f6c4c	fcmp s9,#0.0
18e1f6c50	b.ne 0x18e1f7644
18e1f6c54	ldr x10,[x12, #0x6f28]
18e1f6c58	and w9,w19,w9
18e1f6c5c	and w8,w9,w8
18e1f6c60	stp xzr,xzr,[x10]
18e1f6c64	str wzr,[x10, #0x10]
18e1f6c68	tbz w8,#0x0,0x18e1f8c48
18e1f6c6c	cmp w24,#0x1
18e1f6c70	b.lt 0x18e1f9b58
18e1f6c74	ldr w19,[sp, #0x1c8]
18e1f6c78	ldr w21,[sp, #0x1cc]
18e1f6c7c	ldr x8,[sp, #0x1d8]
18e1f6c80	str x8,[sp, #0xe0]
18e1f6c84	ldrb w8,[sp, #0x1e0]
18e1f6c88	str w8,[sp, #0xd0]
18e1f6c8c	ldr w9,[sp, #0x1d0]
18e1f6c90	ldr w8,[sp, #0x1d4]
18e1f6c94	str w9,[sp, #0x100]
18e1f6c98	add w9,w9,w19
18e1f6c9c	str w9,[sp, #0xc0]
18e1f6ca0	add w27,w8,w21
18e1f6ca4	ldrb w8,[sp, #0x1e1]
18e1f6ca8	str w8,[sp, #0xb0]
18e1f6cac	fmov s8,0x3f800000
18e1f6cb0	add x25,sp,#0x200
18e1f6cb4	movi d9,#0x0
18e1f6cb8	movi v10.2D,#0x0
18e1f6cbc	adrp x24,0x18e25f000
18e1f6cc0	mov w28,#0x7fffffff
18e1f6cc4	ldr x0,[sp, #0x130]
18e1f6cc8	bl 0x190119d40
18e1f6ccc	ldr w8,[sp, #0x30]
18e1f6cd0	cmp w8,#0x1
18e1f6cd4	b.lt 0x18e1f760c
18e1f6cd8	mov w1,#0x0
18e1f6cdc	scvtf s0,w22
18e1f6ce0	ldur s1,[x29, #-0xdc]
18e1f6ce4	ldur s2,[x29, #-0xd4]
18e1f6ce8	fadd s14,s1,s0
18e1f6cec	fadd s15,s2,s0
18e1f6cf0	ldur s1,[x29, #-0xcc]
18e1f6cf4	fadd s0,s1,s0
18e1f6cf8	str q0,[sp, #0x110]
18e1f6cfc	sub w8,w22,w21
18e1f6d00	ldr w9,[sp, #0x100]
18e1f6d04	mul w8,w8,w9
18e1f6d08	ldr x4,[sp, #0xe0]
18e1f6d0c	add x8,x4,x8
18e1f6d10	str x8,[sp, #0x120]
18e1f6d14	fmov s0,0xbf800000
18e1f6d18	fmov s1,0xbf800000
18e1f6d1c	fmov s2,0xbf800000
18e1f6d20	ldr w23,[sp, #0x28]
18e1f6d24	ldr x3,[sp, #0xf8]
18e1f6d28	ldr w5,[sp, #0xd0]
18e1f6d2c	ldr w6,[sp, #0xc0]
18e1f6d30	ldr w7,[sp, #0xb0]
18e1f6d34	mov w30,#0x40
18e1f6d38	stp q15,q14,[sp, #0x90]
18e1f6d3c	sub w26,w20,w23
18e1f6d40	subs w9,w23,w19
18e1f6d44	ccmp w22,w21,#0x8,ge
18e1f6d48	ccmp w23,w6,#0x0,ge
18e1f6d4c	ccmp w22,w27,#0x0,lt
18e1f6d50	cset w8,lt
18e1f6d54	cbz x3,0x18e1f7538
18e1f6d58	mov x10,#0x0
18e1f6d5c	mov w13,#0x0
18e1f6d60	mov w12,#0x0
18e1f6d64	scvtf s5,w23
18e1f6d68	ldur s3,[x29, #-0xe0]
18e1f6d6c	ldur s4,[x29, #-0xd8]
18e1f6d70	fadd s3,s3,s5
18e1f6d74	fadd s4,s4,s5
18e1f6d78	ldur s6,[x29, #-0xd0]
18e1f6d7c	fadd s5,s6,s5
18e1f6d80	mov v6.16B,v4.16B
18e1f6d84	mov v6.S[0x1],v15.S[0x0]
18e1f6d88	mov v7.16B,v3.16B
18e1f6d8c	mov v7.S[0x1],v14.S[0x0]
18e1f6d90	mov v16.16B,v5.16B
18e1f6d94	ldr q17,[sp, #0x110]
18e1f6d98	mov v16.S[0x1],v17.S[0x0]
18e1f6d9c	fmov s11,0x3f800000
18e1f6da0	movi v17.2D,#0x0
18e1f6da4	mov x11,x3
18e1f6da8	fmov s12,0x3f800000
18e1f6dac	fmov s13,0x3f800000
18e1f6db0	lsl x14,x10,#0x7
18e1f6db4	sub x15,x14,x10, LSL #0x4
18e1f6db8	add x14,x25,x15
18e1f6dbc	ldp d19,d21,[x14, #0x20]
18e1f6dc0	fabd v18.2S,v6.2S,v19.2S
18e1f6dc4	fsub v25.2S,v18.2S,v21.2S
18e1f6dc8	dup s24,v25.S[0x1]
18e1f6dcc	fcmp s24,#0.0
18e1f6dd0	b.ge 0x18e1f6e24
18e1f6dd4	fcmp s25,#0.0
18e1f6dd8	b.ge 0x18e1f6e2c
18e1f6ddc	ldr s22,[x14, #0x30]
18e1f6de0	dup v20.2S,v22.S[0x0]
18e1f6de4	fadd v23.2S,v20.2S,v25.2S
18e1f6de8	fmaxnm v20.2S,v23.2S,v9.2S
18e1f6dec	dup s26,v23.S[0x1]
18e1f6df0	fcmp s23,s26
18e1f6df4	fcsel s23,s26,s23,mi
18e1f6df8	fcmp s23,#0.0
18e1f6dfc	fcsel s23,s10,s23,gt
18e1f6e00	fmul v26.2S,v20.2S,v20.2S
18e1f6e04	faddp s26,v26.2S
18e1f6e08	fsqrt s26,s26
18e1f6e0c	fsub s26,s26,s22
18e1f6e10	fadd s23,s23,s26
18e1f6e14	fcmp s23,#0.0
18e1f6e18	b.le 0x18e1f6f48
18e1f6e1c	fcmp s4,s19
18e1f6e20	b.le 0x18e1f7068
18e1f6e24	mov w15,#0x7fffffff
18e1f6e28	b 0x18e1f6e38
18e1f6e2c	fcvtzs w15,s25
18e1f6e30	fcmp s4,s19
18e1f6e34	csel w15,w15,w28,mi
18e1f6e38	fmov s18,0x3f800000
18e1f6e3c	fabd v22.2S,v7.2S,v19.2S
18e1f6e40	fsub v27.2S,v22.2S,v21.2S
18e1f6e44	dup s26,v27.S[0x1]
18e1f6e48	fmov s20,0x3f800000
18e1f6e4c	fcmp s26,#0.0
18e1f6e50	b.ge 0x18e1f6ea4
18e1f6e54	fcmp s27,#0.0
18e1f6e58	b.ge 0x18e1f6eac
18e1f6e5c	ldr s24,[x14, #0x30]
18e1f6e60	dup v23.2S,v24.S[0x0]
18e1f6e64	fadd v25.2S,v23.2S,v27.2S
18e1f6e68	fmaxnm v23.2S,v25.2S,v9.2S
18e1f6e6c	dup s28,v25.S[0x1]
18e1f6e70	fcmp s25,s28
18e1f6e74	fcsel s25,s28,s25,mi
18e1f6e78	fcmp s25,#0.0
18e1f6e7c	fcsel s25,s10,s25,gt
18e1f6e80	fmul v28.2S,v23.2S,v23.2S
18e1f6e84	faddp s28,v28.2S
18e1f6e88	fsqrt s28,s28
18e1f6e8c	fsub s28,s28,s24
18e1f6e90	fadd s25,s25,s28
18e1f6e94	fcmp s25,#0.0
18e1f6e98	b.le 0x18e1f6fa8
18e1f6e9c	fcmp s3,s19
18e1f6ea0	b.le 0x18e1f70b8
18e1f6ea4	mov w16,#0x7fffffff
18e1f6ea8	b 0x18e1f6eb8
18e1f6eac	fcvtzs w16,s27
18e1f6eb0	fcmp s3,s19
18e1f6eb4	csel w16,w16,w28,mi
18e1f6eb8	fmov s22,0x3f800000
18e1f6ebc	fabd v23.2S,v16.2S,v19.2S
18e1f6ec0	fsub v28.2S,v23.2S,v21.2S
18e1f6ec4	dup s27,v28.S[0x1]
18e1f6ec8	fcmp s27,#0.0
18e1f6ecc	b.ge 0x18e1f6f20
18e1f6ed0	fcmp s28,#0.0
18e1f6ed4	b.ge 0x18e1f6f30
18e1f6ed8	ldr s25,[x14, #0x30]
18e1f6edc	dup v24.2S,v25.S[0x0]
18e1f6ee0	fadd v26.2S,v24.2S,v28.2S
18e1f6ee4	fmaxnm v24.2S,v26.2S,v9.2S
18e1f6ee8	dup s29,v26.S[0x1]
18e1f6eec	fcmp s26,s29
18e1f6ef0	fcsel s26,s29,s26,mi
18e1f6ef4	fcmp s26,#0.0
18e1f6ef8	fcsel s26,s10,s26,gt
18e1f6efc	fmul v29.2S,v24.2S,v24.2S
18e1f6f00	faddp s29,v29.2S
18e1f6f04	fsqrt s29,s29
18e1f6f08	fsub s29,s29,s25
18e1f6f0c	fadd s26,s26,s29
18e1f6f10	fcmp s26,#0.0
18e1f6f14	b.le 0x18e1f7008
18e1f6f18	fcmp s5,s19
18e1f6f1c	b.le 0x18e1f7108
18e1f6f20	mov w17,#0x0
18e1f6f24	mov w0,#0x7fffffff
18e1f6f28	cbnz w8,0x18e1f73c0
18e1f6f2c	b 0x18e1f746c
18e1f6f30	mov w17,#0x0
18e1f6f34	fcvtzs w0,s28
18e1f6f38	fcmp s5,s19
18e1f6f3c	csel w0,w0,w28,mi
18e1f6f40	cbnz w8,0x18e1f73c0
18e1f6f44	b 0x18e1f746c
18e1f6f48	ldr s27,[x14, #0x48]
18e1f6f4c	ldr s22,[x14, #0x34]
18e1f6f50	dup v26.2S,v22.S[0x0]
18e1f6f54	fmla v26.2S,v25.2S,v27.S[0x0]
18e1f6f58	fcmp s26,#0.0
18e1f6f5c	b.ls 0x18e1f708c
18e1f6f60	fmaxnm v26.2S,v26.2S,v9.2S
18e1f6f64	fmul v24.2S,v26.2S,v26.2S
18e1f6f68	faddp s24,v24.2S
18e1f6f6c	fsqrt s25,s24
18e1f6f70	ldr s24,[x24, #0xe4c]
18e1f6f74	fadd s27,s22,s24
18e1f6f78	fcmp s25,s27
18e1f6f7c	b.ls 0x18e1f7168
18e1f6f80	ldrb w15,[x14, #0x6c]
18e1f6f84	cmp w15,#0x1
18e1f6f88	b.ne 0x18e1f718c
18e1f6f8c	dup s27,v26.S[0x1]
18e1f6f90	fminnm s28,s26,s27
18e1f6f94	fmaxnm s26,s26,s27
18e1f6f98	fdiv s27,s28,s26
18e1f6f9c	fcmp s26,#0.0
18e1f6fa0	fcsel s26,s27,s10,ne
18e1f6fa4	b 0x18e1f71a8
18e1f6fa8	ldr s29,[x14, #0x48]
18e1f6fac	ldr s24,[x14, #0x34]
18e1f6fb0	dup v28.2S,v24.S[0x0]
18e1f6fb4	fmla v28.2S,v27.2S,v29.S[0x0]
18e1f6fb8	fcmp s28,#0.0
18e1f6fbc	b.ls 0x18e1f70dc
18e1f6fc0	fmaxnm v28.2S,v28.2S,v9.2S
18e1f6fc4	fmul v26.2S,v28.2S,v28.2S
18e1f6fc8	faddp s26,v26.2S
18e1f6fcc	fsqrt s27,s26
18e1f6fd0	ldr s26,[x24, #0xe4c]
18e1f6fd4	fadd s29,s24,s26
18e1f6fd8	fcmp s27,s29
18e1f6fdc	b.ls 0x18e1f7174
18e1f6fe0	ldrb w16,[x14, #0x6c]
18e1f6fe4	cmp w16,#0x1
18e1f6fe8	b.ne 0x18e1f724c
18e1f6fec	dup s29,v28.S[0x1]
18e1f6ff0	fminnm s30,s28,s29
18e1f6ff4	fmaxnm s28,s28,s29
18e1f6ff8	fdiv s29,s30,s28
18e1f6ffc	fcmp s28,#0.0
18e1f7000	fcsel s28,s29,s10,ne
18e1f7004	b 0x18e1f7268
18e1f7008	ldr s30,[x14, #0x48]
18e1f700c	ldr s25,[x14, #0x34]
18e1f7010	dup v29.2S,v25.S[0x0]
18e1f7014	fmla v29.2S,v28.2S,v30.S[0x0]
18e1f7018	fcmp s29,#0.0
18e1f701c	b.ls 0x18e1f7134
18e1f7020	fmaxnm v28.2S,v29.2S,v9.2S
18e1f7024	fmul v21.2S,v28.2S,v28.2S
18e1f7028	faddp s21,v21.2S
18e1f702c	fsqrt s27,s21
18e1f7030	ldr s21,[x24, #0xe4c]
18e1f7034	fadd s29,s25,s21
18e1f7038	fcmp s27,s29
18e1f703c	b.ls 0x18e1f7180
18e1f7040	ldrb w17,[x14, #0x6c]
18e1f7044	cmp w17,#0x1
18e1f7048	b.ne 0x18e1f730c
18e1f704c	dup s29,v28.S[0x1]
18e1f7050	fminnm s30,s28,s29
18e1f7054	fmaxnm s28,s28,s29
18e1f7058	fdiv s29,s30,s28
18e1f705c	fcmp s28,#0.0
18e1f7060	fcsel s28,s29,s10,ne
18e1f7064	b 0x18e1f7328
18e1f7068	mov v18.16B,v20.16B
18e1f706c	mov v18.S[0x0],v22.S[0x0]
18e1f7070	fmul v18.2S,v18.2S,v18.2S
18e1f7074	dup v22.2S,v18.S[0x1]
18e1f7078	fsub v18.2S,v18.2S,v22.2S
18e1f707c	fsqrt s18,s18
18e1f7080	fsub s18,s20,s18
18e1f7084	fcvtzs w15,s18
18e1f7088	b 0x18e1f6e38
18e1f708c	fadd s18,s24,s8
18e1f7090	fcmp s18,#0.0
18e1f7094	fcsel s18,s10,s18,mi
18e1f7098	fadd v20.2S,v19.2S,v21.2S
18e1f709c	fadd s22,s4,s22
18e1f70a0	fsub s20,s20,s22
18e1f70a4	fcvtzs w15,s20
18e1f70a8	ldr s20,[x24, #0xe4c]
18e1f70ac	fcmp s24,s20
18e1f70b0	b.pl 0x18e1f6e3c
18e1f70b4	b 0x18e1f721c
18e1f70b8	mov v22.16B,v23.16B
18e1f70bc	mov v22.S[0x0],v24.S[0x0]
18e1f70c0	fmul v22.2S,v22.2S,v22.2S
18e1f70c4	dup v24.2S,v22.S[0x1]
18e1f70c8	fsub v22.2S,v22.2S,v24.2S
18e1f70cc	fsqrt s22,s22
18e1f70d0	fsub s22,s23,s22
18e1f70d4	fcvtzs w16,s22
18e1f70d8	b 0x18e1f6eb8
18e1f70dc	fadd s22,s26,s8
18e1f70e0	fcmp s22,#0.0
18e1f70e4	fcsel s22,s10,s22,mi
18e1f70e8	fadd v23.2S,v19.2S,v21.2S
18e1f70ec	fadd s24,s3,s24
18e1f70f0	fsub s23,s23,s24
18e1f70f4	fcvtzs w16,s23
18e1f70f8	ldr s23,[x24, #0xe4c]
18e1f70fc	fcmp s26,s23
18e1f7100	b.pl 0x18e1f6ebc
18e1f7104	b 0x18e1f72dc
18e1f7108	mov w17,#0x0
18e1f710c	mov v19.16B,v24.16B
18e1f7110	mov v19.S[0x0],v25.S[0x0]
18e1f7114	fmul v19.2S,v19.2S,v19.2S
18e1f7118	dup v21.2S,v19.S[0x1]
18e1f711c	fsub v19.2S,v19.2S,v21.2S
18e1f7120	fsqrt s19,s19
18e1f7124	fsub s19,s24,s19
18e1f7128	fcvtzs w0,s19
18e1f712c	cbnz w8,0x18e1f73c0
18e1f7130	b 0x18e1f746c
18e1f7134	fadd s20,s27,s8
18e1f7138	fcmp s20,#0.0
18e1f713c	fcsel s20,s10,s20,mi
18e1f7140	fadd v19.2S,v19.2S,v21.2S
18e1f7144	fadd s21,s5,s25
18e1f7148	fsub s19,s19,s21
18e1f714c	fcvtzs w0,s19
18e1f7150	ldr s19,[x24, #0xe4c]
18e1f7154	fcmp s27,s19
18e1f7158	b.mi 0x18e1f739c
18e1f715c	mov w17,#0x0
18e1f7160	cbnz w8,0x18e1f73c0
18e1f7164	b 0x18e1f746c
18e1f7168	fadd s18,s18,s18
18e1f716c	fsub s20,s25,s22
18e1f7170	b 0x18e1f7210
18e1f7174	fadd s18,s22,s22
18e1f7178	fsub s20,s27,s24
18e1f717c	b 0x18e1f72d0
18e1f7180	fadd s18,s23,s23
18e1f7184	fsub s20,s27,s25
18e1f7188	b 0x18e1f7390
18e1f718c	dup v27.2S,v26.S[0x1]
18e1f7190	fsub v26.2S,v27.2S,v26.2S
18e1f7194	fabs s26,s26
18e1f7198	ldr s27,[x14, #0x38]
18e1f719c	fmul s26,s27,s26
18e1f71a0	fminnm s26,s26,s8
18e1f71a4	fsub s26,s8,s26
18e1f71a8	ldp s27,s28,[x14, #0x4c]
18e1f71ac	fmadd s27,s27,s26,s28
18e1f71b0	ldp s28,s29,[x14, #0x54]
18e1f71b4	fmadd s27,s27,s26,s28
18e1f71b8	fmadd s27,s27,s26,s29
18e1f71bc	ldp s28,s29,[x14, #0x5c]
18e1f71c0	fmadd s27,s27,s26,s28
18e1f71c4	fmadd s27,s27,s26,s29
18e1f71c8	ldp s28,s29,[x14, #0x64]
18e1f71cc	fmul s26,s28,s26
18e1f71d0	fmadd s26,s27,s26,s8
18e1f71d4	fmsub s25,s26,s22,s25
18e1f71d8	fmul s25,s25,s29
18e1f71dc	dup v26.2S,v20.S[0x1]
18e1f71e0	fcmgt v20.2S,v26.2S,v20.2S
18e1f71e4	fmov w15,s20
18e1f71e8	tst w15,#0x1
18e1f71ec	mov w15,#0x3c
18e1f71f0	csel x15,x15,x30,ne
18e1f71f4	ldr s20,[x14,x15]
18e1f71f8	fsub s23,s23,s25
18e1f71fc	fmadd s20,s23,s20,s25
18e1f7200	fcmp s20,s24
18e1f7204	b.pl 0x18e1f723c
18e1f7208	fadd s18,s18,s18
18e1f720c	fsub s20,s20,s22
18e1f7210	fcmp s4,s19
18e1f7214	fcsel s18,s18,s20,mi
18e1f7218	fcvtzs w15,s18
18e1f721c	ldr s18,[x14, #0x44]
18e1f7220	cmp w15,w26
18e1f7224	csel w26,w15,w26,lt
18e1f7228	fcmp s18,s8
18e1f722c	b.ge 0x18e1f74c4
18e1f7230	mov w17,#0x1
18e1f7234	mov w16,#0x7fffffff
18e1f7238	b 0x18e1f72f4
18e1f723c	fcmp s20,#0.0
18e1f7240	b.le 0x18e1f74e8
18e1f7244	fcvtzs w15,s20
18e1f7248	b 0x18e1f6e30
18e1f724c	dup v29.2S,v28.S[0x1]
18e1f7250	fsub v28.2S,v29.2S,v28.2S
18e1f7254	fabs s28,s28
18e1f7258	ldr s29,[x14, #0x38]
18e1f725c	fmul s28,s29,s28
18e1f7260	fminnm s28,s28,s8
18e1f7264	fsub s28,s8,s28
18e1f7268	ldp s29,s30,[x14, #0x4c]
18e1f726c	fmadd s29,s29,s28,s30
18e1f7270	ldp s30,s31,[x14, #0x54]
18e1f7274	fmadd s29,s29,s28,s30
18e1f7278	fmadd s29,s29,s28,s31
18e1f727c	ldp s30,s31,[x14, #0x5c]
18e1f7280	fmadd s29,s29,s28,s30
18e1f7284	fmadd s29,s29,s28,s31
18e1f7288	ldp s30,s31,[x14, #0x64]
18e1f728c	fmul s28,s30,s28
18e1f7290	fmadd s28,s29,s28,s8
18e1f7294	fmsub s27,s28,s24,s27
18e1f7298	fmul s27,s27,s31
18e1f729c	dup v28.2S,v23.S[0x1]
18e1f72a0	fcmgt v23.2S,v28.2S,v23.2S
18e1f72a4	fmov w16,s23
18e1f72a8	tst w16,#0x1
18e1f72ac	mov w16,#0x3c
18e1f72b0	csel x16,x16,x30,ne
18e1f72b4	ldr s23,[x14,x16]
18e1f72b8	fsub s25,s25,s27
18e1f72bc	fmadd s23,s25,s23,s27
18e1f72c0	fcmp s23,s26
18e1f72c4	b.pl 0x18e1f72fc
18e1f72c8	fadd s18,s22,s22
18e1f72cc	fsub s20,s23,s24
18e1f72d0	fcmp s3,s19
18e1f72d4	fcsel s18,s18,s20,mi
18e1f72d8	fcvtzs w16,s18
18e1f72dc	ldr s18,[x14, #0x44]
18e1f72e0	cmp w16,w26
18e1f72e4	csel w26,w16,w26,lt
18e1f72e8	fcmp s18,s8
18e1f72ec	b.ge 0x18e1f74c4
18e1f72f0	mov w17,#0x1
18e1f72f4	mov w0,#0x7fffffff
18e1f72f8	b 0x18e1f73b4
18e1f72fc	fcmp s23,#0.0
18e1f7300	b.le 0x18e1f7500
18e1f7304	fcvtzs w16,s23
18e1f7308	b 0x18e1f6eb0
18e1f730c	dup v29.2S,v28.S[0x1]
18e1f7310	fsub v28.2S,v29.2S,v28.2S
18e1f7314	fabs s28,s28
18e1f7318	ldr s29,[x14, #0x38]
18e1f731c	fmul s28,s29,s28
18e1f7320	fminnm s28,s28,s8
18e1f7324	fsub s28,s8,s28
18e1f7328	ldp s29,s30,[x14, #0x4c]
18e1f732c	fmadd s29,s29,s28,s30
18e1f7330	ldp s30,s31,[x14, #0x54]
18e1f7334	fmadd s29,s29,s28,s30
18e1f7338	fmadd s29,s29,s28,s31
18e1f733c	ldp s30,s31,[x14, #0x5c]
18e1f7340	fmadd s29,s29,s28,s30
18e1f7344	fmadd s29,s29,s28,s31
18e1f7348	ldp s30,s31,[x14, #0x64]
18e1f734c	fmul s28,s30,s28
18e1f7350	fmadd s28,s29,s28,s8
18e1f7354	fmsub s27,s28,s25,s27
18e1f7358	fmul s27,s27,s31
18e1f735c	dup v28.2S,v24.S[0x1]
18e1f7360	fcmgt v24.2S,v28.2S,v24.2S
18e1f7364	fmov w17,s24
18e1f7368	tst w17,#0x1
18e1f736c	mov w17,#0x3c
18e1f7370	csel x17,x17,x30,ne
18e1f7374	ldr s24,[x14,x17]
18e1f7378	fsub s26,s26,s27
18e1f737c	fmadd s24,s26,s24,s27
18e1f7380	fcmp s24,s21
18e1f7384	b.pl 0x18e1f74d4
18e1f7388	fadd s18,s23,s23
18e1f738c	fsub s20,s24,s25
18e1f7390	fcmp s5,s19
18e1f7394	fcsel s18,s18,s20,mi
18e1f7398	fcvtzs w0,s18
18e1f739c	ldr s18,[x14, #0x44]
18e1f73a0	cmp w0,w26
18e1f73a4	csel w26,w0,w26,lt
18e1f73a8	fcmp s18,s8
18e1f73ac	b.ge 0x18e1f74c4
18e1f73b0	mov w17,#0x1
18e1f73b4	mov v22.16B,v18.16B
18e1f73b8	mov v20.16B,v18.16B
18e1f73bc	cbz w8,0x18e1f746c
18e1f73c0	ldrb w2,[x14, #0x6d]
18e1f73c4	cmp w2,#0x1
18e1f73c8	b.ne 0x18e1f746c
18e1f73cc	cbz w17,0x18e1f73d8
18e1f73d0	ldr s19,[x14, #0x44]
18e1f73d4	b 0x18e1f73e8
18e1f73d8	fcmp s22,s20
18e1f73dc	fcsel s19,s22,s20,mi
18e1f73e0	fcmp s18,s19
18e1f73e4	fcsel s19,s18,s19,mi
18e1f73e8	fcmp s19,s8
18e1f73ec	b.pl 0x18e1f746c
18e1f73f0	tbz w13,#0x0,0x18e1f743c
18e1f73f4	tbz w12,#0x0,0x18e1f7460
18e1f73f8	adrp x12,0x18e25f000
18e1f73fc	ldr s18,[x12, #0xe50]
18e1f7400	fmaxnm s18,s19,s18
18e1f7404	fcmp s19,s17
18e1f7408	fcsel s19,s19,s17,gt
18e1f740c	cmp w5,#0x1
18e1f7410	fcsel s18,s18,s19,eq
18e1f7414	fcmp s13,s18
18e1f7418	fcsel s13,s13,s18,mi
18e1f741c	fcmp s12,s18
18e1f7420	fcsel s12,s12,s18,mi
18e1f7424	fcmp s11,s18
18e1f7428	fcsel s11,s11,s18,mi
18e1f742c	mov w26,#0x1
18e1f7430	mov w12,#0x1
18e1f7434	mov w13,#0x1
18e1f7438	b 0x18e1f74c4
18e1f743c	cbz x4,0x18e1f9bfc
18e1f7440	ldr x12,[sp, #0x120]
18e1f7444	ldrb w12,[x12, w9, SXTW ]
18e1f7448	ucvtf s17,w12
18e1f744c	adrp x13,0x18e25f000
18e1f7450	ldr s21,[x13, #0xc14]
18e1f7454	fmul s17,s17,s21
18e1f7458	cmp w12,w7
18e1f745c	b.hi 0x18e1f73f8
18e1f7460	mov w12,#0x0
18e1f7464	mov w26,#0x1
18e1f7468	mov w13,#0x1
18e1f746c	fcmp s22,s13
18e1f7470	fcsel s13,s22,s13,mi
18e1f7474	fcmp s18,s12
18e1f7478	fcsel s12,s18,s12,mi
18e1f747c	cbz w17,0x18e1f74a4
18e1f7480	fcmp s20,s11
18e1f7484	fcsel s11,s20,s11,mi
18e1f7488	fcmp s13,#0.0
18e1f748c	b.ne 0x18e1f74c4
18e1f7490	fcmp s12,#0.0
18e1f7494	b.ne 0x18e1f74c4
18e1f7498	fcmp s11,#0.0
18e1f749c	b.eq 0x18e1f7544
18e1f74a0	b 0x18e1f74c4
18e1f74a4	cmp w16,w26
18e1f74a8	csel w14,w16,w26,lt
18e1f74ac	cmp w15,w14
18e1f74b0	csel w14,w15,w14,lt
18e1f74b4	fcmp s20,s11
18e1f74b8	fcsel s11,s20,s11,mi
18e1f74bc	cmp w0,w14
18e1f74c0	csel w26,w0,w14,lt
18e1f74c4	add x10,x10,#0x1
18e1f74c8	subs x11,x11,#0x1
18e1f74cc	b.ne 0x18e1f6db0
18e1f74d0	b 0x18e1f7544
18e1f74d4	fcmp s24,#0.0
18e1f74d8	b.le 0x18e1f7518
18e1f74dc	mov w17,#0x0
18e1f74e0	fcvtzs w0,s24
18e1f74e4	b 0x18e1f6f38
18e1f74e8	fadd s18,s20,s8
18e1f74ec	fcmp s18,#0.0
18e1f74f0	b.pl 0x18e1f74f8
18e1f74f4	movi v18.2D,#0x0
18e1f74f8	mov w15,#0x1
18e1f74fc	b 0x18e1f6e3c
18e1f7500	fadd s22,s23,s8
18e1f7504	fcmp s22,#0.0
18e1f7508	b.pl 0x18e1f7510
18e1f750c	movi v22.2D,#0x0
18e1f7510	mov w16,#0x1
18e1f7514	b 0x18e1f6ebc
18e1f7518	fadd s20,s24,s8
18e1f751c	mov w17,#0x0
18e1f7520	fcmp s20,#0.0
18e1f7524	b.pl 0x18e1f752c
18e1f7528	movi v20.2D,#0x0
18e1f752c	mov w0,#0x1
18e1f7530	cbnz w8,0x18e1f73c0
18e1f7534	b 0x18e1f746c
18e1f7538	fmov s13,0x3f800000
18e1f753c	fmov s12,0x3f800000
18e1f7540	fmov s11,0x3f800000
18e1f7544	fcmp s12,s1
18e1f7548	cset w9,ne
18e1f754c	fcmp s13,s0
18e1f7550	csinc w9,w9,wzr,eq
18e1f7554	fcmp s11,s2
18e1f7558	csinc w9,w9,wzr,eq
18e1f755c	tbnz w8,#0x0,0x18e1f7598
18e1f7560	fminnm s3,s13,s12
18e1f7564	fminnm s3,s3,s11
18e1f7568	fcmp s3,s8
18e1f756c	ccmp w23,w19,#0x0,mi
18e1f7570	ldr w8,[sp, #0x100]
18e1f7574	ccmp w8,#0x1,#0x8,le
18e1f7578	ccmp w22,w21,#0x8,ge
18e1f757c	ccmp w22,w27,#0x0,ge
18e1f7580	b.ge 0x18e1f7598
18e1f7584	sub w8,w19,w23
18e1f7588	cmp w8,#0x1
18e1f758c	csinc w8,w8,wzr,gt
18e1f7590	cmp w26,w8
18e1f7594	csel w26,w26,w8,lt
18e1f7598	cbz w9,0x18e1f75d8
18e1f759c	cbz w1,0x18e1f75e4
18e1f75a0	stp s0,s1,[x29, #-0xc0]
18e1f75a4	ldr x0,[sp, #0x130]
18e1f75a8	stur s2,[x29, #-0xb8]
18e1f75ac	sub x2,x29,#0xc0
18e1f75b0	bl 0x190119d20
18e1f75b4	ldp q15,q14,[sp, #0x90]
18e1f75b8	mov w30,#0x40
18e1f75bc	ldr w7,[sp, #0xb0]
18e1f75c0	ldr w6,[sp, #0xc0]
18e1f75c4	ldr w5,[sp, #0xd0]
18e1f75c8	ldr x4,[sp, #0xe0]
18e1f75cc	ldr x3,[sp, #0xf8]
18e1f75d0	mov w1,#0x0
18e1f75d4	b 0x18e1f75e4
18e1f75d8	mov v11.16B,v2.16B
18e1f75dc	mov v12.16B,v1.16B
18e1f75e0	mov v13.16B,v0.16B
18e1f75e4	cmp w26,#0x1
18e1f75e8	csinc w8,w26,wzr,gt
18e1f75ec	add w1,w1,w8
18e1f75f0	add w23,w8,w23
18e1f75f4	cmp w23,w20
18e1f75f8	mov v0.16B,v13.16B
18e1f75fc	mov v1.16B,v12.16B
18e1f7600	mov v2.16B,v11.16B
18e1f7604	b.ge 0x18e1f761c
18e1f7608	b 0x18e1f6d3c
18e1f760c	mov w1,#0x0
18e1f7610	fmov s11,0xbf800000
18e1f7614	fmov s12,0xbf800000
18e1f7618	fmov s13,0xbf800000
18e1f761c	stp s13,s12,[x29, #-0xc0]
18e1f7620	ldr x0,[sp, #0x130]
18e1f7624	stur s11,[x29, #-0xb8]
18e1f7628	sub x2,x29,#0xc0
18e1f762c	bl 0x190119d20
18e1f7630	add w22,w22,#0x1
18e1f7634	ldr w8,[sp, #0x2c]
18e1f7638	cmp w22,w8
18e1f763c	b.lt 0x18e1f6cc4
18e1f7640	b 0x18e1f9b58
18e1f7644	and w9,w19,w9
18e1f7648	and w8,w9,w8
18e1f764c	cmp w8,#0x1
18e1f7650	b.ne 0x18e1f81a4
18e1f7654	str w14,[sp, #0x80]
18e1f7658	str s10,[sp, #0xc]
18e1f765c	cmp w24,#0x1
18e1f7660	b.lt 0x18e1f9b58
18e1f7664	ldr w11,[sp, #0x1c8]
18e1f7668	ldr w9,[sp, #0x1cc]
18e1f766c	fmov s0,0x3f000000
18e1f7670	fmul s8,s9,s0
18e1f7674	ldr w10,[sp, #0x1d0]
18e1f7678	ldr w8,[sp, #0x1d4]
18e1f767c	str w10,[sp, #0x34]
18e1f7680	str w11,[sp, #0xc0]
18e1f7684	add w19,w10,w11
18e1f7688	str w9,[sp, #0x120]
18e1f768c	add w8,w8,w9
18e1f7690	str w8,[sp, #0x110]
18e1f7694	ldr x8,[sp, #0xf8]
18e1f7698	cmp x8,#0x1
18e1f769c	csinc x8,x8,xzr,hi
18e1f76a0	str x8,[sp, #0x38]
18e1f76a4	ldr q0,[sp, #0x10]
18e1f76a8	dup s10,v0.S[0x1]
18e1f76ac	fmov s11,0x3f800000
18e1f76b0	mov w26,#0x7fffffff
18e1f76b4	add x25,sp,#0x200
18e1f76b8	movi d12,#0x0
18e1f76bc	movi v13.2D,#0x0
18e1f76c0	adrp x24,0x18e25f000
18e1f76c4	ldr x0,[sp, #0x130]
18e1f76c8	bl 0x190119d40
18e1f76cc	scvtf s0,w22
18e1f76d0	fmaxnm s1,s10,s0
18e1f76d4	fadd s2,s0,s11
18e1f76d8	fminnm s1,s1,s2
18e1f76dc	fsub s1,s1,s10
18e1f76e0	ldr w8,[sp, #0x24]
18e1f76e4	cmp w8,#0x2
18e1f76e8	b.ne 0x18e1f7718
18e1f76ec	fabs s1,s1
18e1f76f0	fcmp s1,s8
18e1f76f4	mov v1.16B,v8.16B
18e1f76f8	ldr x4,[sp, #0xf8]
18e1f76fc	ldr w5,[sp, #0xc0]
18e1f7700	b.ls 0x18e1f7750
18e1f7704	str wzr,[sp, #0xe0]
18e1f7708	mov w27,#0x0
18e1f770c	mov w8,#0x1
18e1f7710	str w8,[sp, #0x100]
18e1f7714	b 0x18e1f776c
18e1f7718	ldr s2,[sp, #0xc]
18e1f771c	fmsub s1,s1,s1,s2
18e1f7720	fcmp s1,#0.0
18e1f7724	b.ge 0x18e1f7744
18e1f7728	str wzr,[sp, #0xe0]
18e1f772c	mov w27,#0x0
18e1f7730	mov w8,#0x1
18e1f7734	str w8,[sp, #0x100]
18e1f7738	ldr x4,[sp, #0xf8]
18e1f773c	ldr w5,[sp, #0xc0]
18e1f7740	b 0x18e1f776c
18e1f7744	fsqrt s1,s1
18e1f7748	ldr x4,[sp, #0xf8]
18e1f774c	ldr w5,[sp, #0xc0]
18e1f7750	str wzr,[sp, #0x100]
18e1f7754	ldr q3,[sp, #0x10]
18e1f7758	fsub s2,s3,s1
18e1f775c	fcvtms w27,s2
18e1f7760	fadd s1,s3,s1
18e1f7764	fcvtps w8,s1
18e1f7768	str w8,[sp, #0xe0]
18e1f776c	ldr w8,[sp, #0x30]
18e1f7770	cmp w8,#0x1
18e1f7774	b.lt 0x18e1f816c
18e1f7778	mov w1,#0x0
18e1f777c	ldr w8,[sp, #0x100]
18e1f7780	eor w8,w8,#0x1
18e1f7784	str w8,[sp, #0xd0]
18e1f7788	ldur s1,[x29, #-0xdc]
18e1f778c	ldur s2,[x29, #-0xd4]
18e1f7790	fadd s1,s1,s0
18e1f7794	str q1,[sp, #0x60]
18e1f7798	fadd s1,s2,s0
18e1f779c	str q1,[sp, #0x50]
18e1f77a0	ldur s1,[x29, #-0xcc]
18e1f77a4	fadd s0,s1,s0
18e1f77a8	str q0,[sp, #0x40]
18e1f77ac	ldr w8,[sp, #0x120]
18e1f77b0	sub w8,w22,w8
18e1f77b4	ldr w9,[sp, #0x34]
18e1f77b8	mul w8,w8,w9
18e1f77bc	ldr x9,[sp, #0xb0]
18e1f77c0	add x8,x9,x8
18e1f77c4	str x8,[sp, #0xa0]
18e1f77c8	fmov s0,0xbf800000
18e1f77cc	fmov s2,0xbf800000
18e1f77d0	fmov s1,0xbf800000
18e1f77d4	ldr w21,[sp, #0x28]
18e1f77d8	cmp w27,w21
18e1f77dc	ldr w8,[sp, #0xd0]
18e1f77e0	csel w8,wzr,w8,gt
18e1f77e4	ldr w9,[sp, #0xe0]
18e1f77e8	subs w28,w9,w21
18e1f77ec	csel w8,wzr,w8,lt
18e1f77f0	subs w10,w21,w5
18e1f77f4	ldr w9,[sp, #0x120]
18e1f77f8	ccmp w22,w9,#0x8,ge
18e1f77fc	ccmp w19,w21,#0x4,ge
18e1f7800	ldr w9,[sp, #0x110]
18e1f7804	ccmp w22,w9,#0x0,gt
18e1f7808	cset w23,lt
18e1f780c	csinc w9,w8,wzr,ge
18e1f7810	cmp w8,#0x1
18e1f7814	b.ne 0x18e1f787c
18e1f7818	cmp w1,#0x1
18e1f781c	b.lt 0x18e1f783c
18e1f7820	stp s0,s2,[x29, #-0xc0]
18e1f7824	ldr x0,[sp, #0x130]
18e1f7828	stur s1,[x29, #-0xb8]
18e1f782c	sub x2,x29,#0xc0
18e1f7830	bl 0x190119d20
18e1f7834	ldr w5,[sp, #0xc0]
18e1f7838	ldr x4,[sp, #0xf8]
18e1f783c	mov w10,#0x0
18e1f7840	mov w1,#0x0
18e1f7844	sub w8,w19,w21
18e1f7848	cmp w23,#0x0
18e1f784c	csel w8,w8,w26,ne
18e1f7850	cmp w8,w28
18e1f7854	csinc w8,w8,w28,le
18e1f7858	cmp w8,#0x1
18e1f785c	csinc w8,w8,wzr,gt
18e1f7860	fmov s14,0x3f800000
18e1f7864	fmov s15,0x3f800000
18e1f7868	fmov s9,0x3f800000
18e1f786c	fmov s1,0x3f800000
18e1f7870	fmov s2,0x3f800000
18e1f7874	fmov s0,0x3f800000
18e1f7878	b 0x18e1f80e8
18e1f787c	sub w8,w20,w21
18e1f7880	cbz x4,0x18e1f8080
18e1f7884	mov x11,#0x0
18e1f7888	mov w14,#0x0
18e1f788c	mov w13,#0x0
18e1f7890	scvtf s5,w21
18e1f7894	ldur s3,[x29, #-0xe0]
18e1f7898	ldur s4,[x29, #-0xd8]
18e1f789c	fadd s3,s3,s5
18e1f78a0	fadd s4,s4,s5
18e1f78a4	ldur s6,[x29, #-0xd0]
18e1f78a8	fadd s5,s6,s5
18e1f78ac	mov v6.16B,v4.16B
18e1f78b0	ldp q7,q16,[sp, #0x50]
18e1f78b4	mov v6.S[0x1],v7.S[0x0]
18e1f78b8	mov v7.16B,v3.16B
18e1f78bc	mov v7.S[0x1],v16.S[0x0]
18e1f78c0	mov v16.16B,v5.16B
18e1f78c4	ldr q17,[sp, #0x40]
18e1f78c8	mov v16.S[0x1],v17.S[0x0]
18e1f78cc	fmov s14,0x3f800000
18e1f78d0	movi v17.2D,#0x0
18e1f78d4	ldr x12,[sp, #0x38]
18e1f78d8	fmov s15,0x3f800000
18e1f78dc	fmov s9,0x3f800000
18e1f78e0	lsl x15,x11,#0x7
18e1f78e4	sub x16,x15,x11, LSL #0x4
18e1f78e8	add x15,x25,x16
18e1f78ec	ldp d19,d21,[x15, #0x20]
18e1f78f0	fabd v18.2S,v6.2S,v19.2S
18e1f78f4	fsub v25.2S,v18.2S,v21.2S
18e1f78f8	dup s24,v25.S[0x1]
18e1f78fc	fcmp s24,#0.0
18e1f7900	b.ge 0x18e1f7954
18e1f7904	fcmp s25,#0.0
18e1f7908	b.ge 0x18e1f795c
18e1f790c	ldr s22,[x15, #0x30]
18e1f7910	dup v20.2S,v22.S[0x0]
18e1f7914	fadd v23.2S,v20.2S,v25.2S
18e1f7918	fmaxnm v20.2S,v23.2S,v12.2S
18e1f791c	dup s26,v23.S[0x1]
18e1f7920	fcmp s23,s26
18e1f7924	fcsel s23,s26,s23,mi
18e1f7928	fcmp s23,#0.0
18e1f792c	fcsel s23,s13,s23,gt
18e1f7930	fmul v26.2S,v20.2S,v20.2S
18e1f7934	faddp s26,v26.2S
18e1f7938	fsqrt s26,s26
18e1f793c	fsub s26,s26,s22
18e1f7940	fadd s23,s23,s26
18e1f7944	fcmp s23,#0.0
18e1f7948	b.le 0x18e1f7a78
18e1f794c	fcmp s4,s19
18e1f7950	b.le 0x18e1f7b98
18e1f7954	mov w16,#0x7fffffff
18e1f7958	b 0x18e1f7968
18e1f795c	fcvtzs w16,s25
18e1f7960	fcmp s4,s19
18e1f7964	csel w16,w16,w26,mi
18e1f7968	fmov s18,0x3f800000
18e1f796c	fabd v22.2S,v7.2S,v19.2S
18e1f7970	fsub v27.2S,v22.2S,v21.2S
18e1f7974	dup s26,v27.S[0x1]
18e1f7978	fmov s20,0x3f800000
18e1f797c	fcmp s26,#0.0
18e1f7980	b.ge 0x18e1f79d4
18e1f7984	fcmp s27,#0.0
18e1f7988	b.ge 0x18e1f79dc
18e1f798c	ldr s24,[x15, #0x30]
18e1f7990	dup v23.2S,v24.S[0x0]
18e1f7994	fadd v25.2S,v23.2S,v27.2S
18e1f7998	fmaxnm v23.2S,v25.2S,v12.2S
18e1f799c	dup s28,v25.S[0x1]
18e1f79a0	fcmp s25,s28
18e1f79a4	fcsel s25,s28,s25,mi
18e1f79a8	fcmp s25,#0.0
18e1f79ac	fcsel s25,s13,s25,gt
18e1f79b0	fmul v28.2S,v23.2S,v23.2S
18e1f79b4	faddp s28,v28.2S
18e1f79b8	fsqrt s28,s28
18e1f79bc	fsub s28,s28,s24
18e1f79c0	fadd s25,s25,s28
18e1f79c4	fcmp s25,#0.0
18e1f79c8	b.le 0x18e1f7ad8
18e1f79cc	fcmp s3,s19
18e1f79d0	b.le 0x18e1f7be8
18e1f79d4	mov w17,#0x7fffffff
18e1f79d8	b 0x18e1f79e8
18e1f79dc	fcvtzs w17,s27
18e1f79e0	fcmp s3,s19
18e1f79e4	csel w17,w17,w26,mi
18e1f79e8	fmov s22,0x3f800000
18e1f79ec	fabd v23.2S,v16.2S,v19.2S
18e1f79f0	fsub v28.2S,v23.2S,v21.2S
18e1f79f4	dup s27,v28.S[0x1]
18e1f79f8	fcmp s27,#0.0
18e1f79fc	b.ge 0x18e1f7a50
18e1f7a00	fcmp s28,#0.0
18e1f7a04	b.ge 0x18e1f7a60
18e1f7a08	ldr s25,[x15, #0x30]
18e1f7a0c	dup v24.2S,v25.S[0x0]
18e1f7a10	fadd v26.2S,v24.2S,v28.2S
18e1f7a14	fmaxnm v24.2S,v26.2S,v12.2S
18e1f7a18	dup s29,v26.S[0x1]
18e1f7a1c	fcmp s26,s29
18e1f7a20	fcsel s26,s29,s26,mi
18e1f7a24	fcmp s26,#0.0
18e1f7a28	fcsel s26,s13,s26,gt
18e1f7a2c	fmul v29.2S,v24.2S,v24.2S
18e1f7a30	faddp s29,v29.2S
18e1f7a34	fsqrt s29,s29
18e1f7a38	fsub s29,s29,s25
18e1f7a3c	fadd s26,s26,s29
18e1f7a40	fcmp s26,#0.0
18e1f7a44	b.le 0x18e1f7b38
18e1f7a48	fcmp s5,s19
18e1f7a4c	b.le 0x18e1f7c38
18e1f7a50	mov w0,#0x0
18e1f7a54	mov w2,#0x7fffffff
18e1f7a58	cbnz w23,0x18e1f7efc
18e1f7a5c	b 0x18e1f7fb4
18e1f7a60	mov w0,#0x0
18e1f7a64	fcvtzs w2,s28
18e1f7a68	fcmp s5,s19
18e1f7a6c	csel w2,w2,w26,mi
18e1f7a70	cbnz w23,0x18e1f7efc
18e1f7a74	b 0x18e1f7fb4
18e1f7a78	ldr s27,[x15, #0x48]
18e1f7a7c	ldr s22,[x15, #0x34]
18e1f7a80	dup v26.2S,v22.S[0x0]
18e1f7a84	fmla v26.2S,v25.2S,v27.S[0x0]
18e1f7a88	fcmp s26,#0.0
18e1f7a8c	b.ls 0x18e1f7bbc
18e1f7a90	fmaxnm v26.2S,v26.2S,v12.2S
18e1f7a94	fmul v24.2S,v26.2S,v26.2S
18e1f7a98	faddp s24,v24.2S
18e1f7a9c	fsqrt s25,s24
18e1f7aa0	ldr s24,[x24, #0xe4c]
18e1f7aa4	fadd s27,s22,s24
18e1f7aa8	fcmp s25,s27
18e1f7aac	b.ls 0x18e1f7c98
18e1f7ab0	ldrb w16,[x15, #0x6c]
18e1f7ab4	cmp w16,#0x1
18e1f7ab8	b.ne 0x18e1f7cbc
18e1f7abc	dup s27,v26.S[0x1]
18e1f7ac0	fminnm s28,s26,s27
18e1f7ac4	fmaxnm s26,s26,s27
18e1f7ac8	fdiv s27,s28,s26
18e1f7acc	fcmp s26,#0.0
18e1f7ad0	fcsel s26,s27,s13,ne
18e1f7ad4	b 0x18e1f7cd8
18e1f7ad8	ldr s29,[x15, #0x48]
18e1f7adc	ldr s24,[x15, #0x34]
18e1f7ae0	dup v28.2S,v24.S[0x0]
18e1f7ae4	fmla v28.2S,v27.2S,v29.S[0x0]
18e1f7ae8	fcmp s28,#0.0
18e1f7aec	b.ls 0x18e1f7c0c
18e1f7af0	fmaxnm v28.2S,v28.2S,v12.2S
18e1f7af4	fmul v26.2S,v28.2S,v28.2S
18e1f7af8	faddp s26,v26.2S
18e1f7afc	fsqrt s27,s26
18e1f7b00	ldr s26,[x24, #0xe4c]
18e1f7b04	fadd s29,s24,s26
18e1f7b08	fcmp s27,s29
18e1f7b0c	b.ls 0x18e1f7ca4
18e1f7b10	ldrb w17,[x15, #0x6c]
18e1f7b14	cmp w17,#0x1
18e1f7b18	b.ne 0x18e1f7d80
18e1f7b1c	dup s29,v28.S[0x1]
18e1f7b20	fminnm s30,s28,s29
18e1f7b24	fmaxnm s28,s28,s29
18e1f7b28	fdiv s29,s30,s28
18e1f7b2c	fcmp s28,#0.0
18e1f7b30	fcsel s28,s29,s13,ne
18e1f7b34	b 0x18e1f7d9c
18e1f7b38	ldr s30,[x15, #0x48]
18e1f7b3c	ldr s25,[x15, #0x34]
18e1f7b40	dup v29.2S,v25.S[0x0]
18e1f7b44	fmla v29.2S,v28.2S,v30.S[0x0]
18e1f7b48	fcmp s29,#0.0
18e1f7b4c	b.ls 0x18e1f7c64
18e1f7b50	fmaxnm v28.2S,v29.2S,v12.2S
18e1f7b54	fmul v21.2S,v28.2S,v28.2S
18e1f7b58	faddp s21,v21.2S
18e1f7b5c	fsqrt s27,s21
18e1f7b60	ldr s21,[x24, #0xe4c]
18e1f7b64	fadd s29,s25,s21
18e1f7b68	fcmp s27,s29
18e1f7b6c	b.ls 0x18e1f7cb0
18e1f7b70	ldrb w0,[x15, #0x6c]
18e1f7b74	cmp w0,#0x1
18e1f7b78	b.ne 0x18e1f7e44
18e1f7b7c	dup s29,v28.S[0x1]
18e1f7b80	fminnm s30,s28,s29
18e1f7b84	fmaxnm s28,s28,s29
18e1f7b88	fdiv s29,s30,s28
18e1f7b8c	fcmp s28,#0.0
18e1f7b90	fcsel s28,s29,s13,ne
18e1f7b94	b 0x18e1f7e60
18e1f7b98	mov v18.16B,v20.16B
18e1f7b9c	mov v18.S[0x0],v22.S[0x0]
18e1f7ba0	fmul v18.2S,v18.2S,v18.2S
18e1f7ba4	dup v22.2S,v18.S[0x1]
18e1f7ba8	fsub v18.2S,v18.2S,v22.2S
18e1f7bac	fsqrt s18,s18
18e1f7bb0	fsub s18,s20,s18
18e1f7bb4	fcvtzs w16,s18
18e1f7bb8	b 0x18e1f7968
18e1f7bbc	fadd s18,s24,s11
18e1f7bc0	fcmp s18,#0.0
18e1f7bc4	fcsel s18,s13,s18,mi
18e1f7bc8	fadd v20.2S,v19.2S,v21.2S
18e1f7bcc	fadd s22,s4,s22
18e1f7bd0	fsub s20,s20,s22
18e1f7bd4	fcvtzs w16,s20
18e1f7bd8	ldr s20,[x24, #0xe4c]
18e1f7bdc	fcmp s24,s20
18e1f7be0	b.pl 0x18e1f796c
18e1f7be4	b 0x18e1f7d50
18e1f7be8	mov v22.16B,v23.16B
18e1f7bec	mov v22.S[0x0],v24.S[0x0]
18e1f7bf0	fmul v22.2S,v22.2S,v22.2S
18e1f7bf4	dup v24.2S,v22.S[0x1]
18e1f7bf8	fsub v22.2S,v22.2S,v24.2S
18e1f7bfc	fsqrt s22,s22
18e1f7c00	fsub s22,s23,s22
18e1f7c04	fcvtzs w17,s22
18e1f7c08	b 0x18e1f79e8
18e1f7c0c	fadd s22,s26,s11
18e1f7c10	fcmp s22,#0.0
18e1f7c14	fcsel s22,s13,s22,mi
18e1f7c18	fadd v23.2S,v19.2S,v21.2S
18e1f7c1c	fadd s24,s3,s24
18e1f7c20	fsub s23,s23,s24
18e1f7c24	fcvtzs w17,s23
18e1f7c28	ldr s23,[x24, #0xe4c]
18e1f7c2c	fcmp s26,s23
18e1f7c30	b.pl 0x18e1f79ec
18e1f7c34	b 0x18e1f7e14
18e1f7c38	mov w0,#0x0
18e1f7c3c	mov v19.16B,v24.16B
18e1f7c40	mov v19.S[0x0],v25.S[0x0]
18e1f7c44	fmul v19.2S,v19.2S,v19.2S
18e1f7c48	dup v21.2S,v19.S[0x1]
18e1f7c4c	fsub v19.2S,v19.2S,v21.2S
18e1f7c50	fsqrt s19,s19
18e1f7c54	fsub s19,s24,s19
18e1f7c58	fcvtzs w2,s19
18e1f7c5c	cbnz w23,0x18e1f7efc
18e1f7c60	b 0x18e1f7fb4
18e1f7c64	fadd s20,s27,s11
18e1f7c68	fcmp s20,#0.0
18e1f7c6c	fcsel s20,s13,s20,mi
18e1f7c70	fadd v19.2S,v19.2S,v21.2S
18e1f7c74	fadd s21,s5,s25
18e1f7c78	fsub s19,s19,s21
18e1f7c7c	fcvtzs w2,s19
18e1f7c80	ldr s19,[x24, #0xe4c]
18e1f7c84	fcmp s27,s19
18e1f7c88	b.mi 0x18e1f7ed8
18e1f7c8c	mov w0,#0x0
18e1f7c90	cbnz w23,0x18e1f7efc
18e1f7c94	b 0x18e1f7fb4
18e1f7c98	fadd s18,s18,s18
18e1f7c9c	fsub s20,s25,s22
18e1f7ca0	b 0x18e1f7d44
18e1f7ca4	fadd s18,s22,s22
18e1f7ca8	fsub s20,s27,s24
18e1f7cac	b 0x18e1f7e08
18e1f7cb0	fadd s18,s23,s23
18e1f7cb4	fsub s20,s27,s25
18e1f7cb8	b 0x18e1f7ecc
18e1f7cbc	dup v27.2S,v26.S[0x1]
18e1f7cc0	fsub v26.2S,v27.2S,v26.2S
18e1f7cc4	fabs s26,s26
18e1f7cc8	ldr s27,[x15, #0x38]
18e1f7ccc	fmul s26,s27,s26
18e1f7cd0	fminnm s26,s26,s11
18e1f7cd4	fsub s26,s11,s26
18e1f7cd8	ldp s27,s28,[x15, #0x4c]
18e1f7cdc	fmadd s27,s27,s26,s28
18e1f7ce0	ldp s28,s29,[x15, #0x54]
18e1f7ce4	fmadd s27,s27,s26,s28
18e1f7ce8	fmadd s27,s27,s26,s29
18e1f7cec	ldp s28,s29,[x15, #0x5c]
18e1f7cf0	fmadd s27,s27,s26,s28
18e1f7cf4	fmadd s27,s27,s26,s29
18e1f7cf8	ldp s28,s29,[x15, #0x64]
18e1f7cfc	fmul s26,s28,s26
18e1f7d00	fmadd s26,s27,s26,s11
18e1f7d04	fmsub s25,s26,s22,s25
18e1f7d08	fmul s25,s25,s29
18e1f7d0c	dup v26.2S,v20.S[0x1]
18e1f7d10	fcmgt v20.2S,v26.2S,v20.2S
18e1f7d14	fmov w16,s20
18e1f7d18	tst w16,#0x1
18e1f7d1c	mov w16,#0x40
18e1f7d20	mov w17,#0x3c
18e1f7d24	csel x16,x17,x16,ne
18e1f7d28	ldr s20,[x15,x16]
18e1f7d2c	fsub s23,s23,s25
18e1f7d30	fmadd s20,s23,s20,s25
18e1f7d34	fcmp s20,s24
18e1f7d38	b.pl 0x18e1f7d70
18e1f7d3c	fadd s18,s18,s18
18e1f7d40	fsub s20,s20,s22
18e1f7d44	fcmp s4,s19
18e1f7d48	fcsel s18,s18,s20,mi
18e1f7d4c	fcvtzs w16,s18
18e1f7d50	ldr s18,[x15, #0x44]
18e1f7d54	cmp w16,w8
18e1f7d58	csel w8,w16,w8,lt
18e1f7d5c	fcmp s18,s11
18e1f7d60	b.ge 0x18e1f800c
18e1f7d64	mov w0,#0x1
18e1f7d68	mov w17,#0x7fffffff
18e1f7d6c	b 0x18e1f7e2c
18e1f7d70	fcmp s20,#0.0
18e1f7d74	b.le 0x18e1f8030
18e1f7d78	fcvtzs w16,s20
18e1f7d7c	b 0x18e1f7960
18e1f7d80	dup v29.2S,v28.S[0x1]
18e1f7d84	fsub v28.2S,v29.2S,v28.2S
18e1f7d88	fabs s28,s28
18e1f7d8c	ldr s29,[x15, #0x38]
18e1f7d90	fmul s28,s29,s28
18e1f7d94	fminnm s28,s28,s11
18e1f7d98	fsub s28,s11,s28
18e1f7d9c	ldp s29,s30,[x15, #0x4c]
18e1f7da0	fmadd s29,s29,s28,s30
18e1f7da4	ldp s30,s31,[x15, #0x54]
18e1f7da8	fmadd s29,s29,s28,s30
18e1f7dac	fmadd s29,s29,s28,s31
18e1f7db0	ldp s30,s31,[x15, #0x5c]
18e1f7db4	fmadd s29,s29,s28,s30
18e1f7db8	fmadd s29,s29,s28,s31
18e1f7dbc	ldp s30,s31,[x15, #0x64]
18e1f7dc0	fmul s28,s30,s28
18e1f7dc4	fmadd s28,s29,s28,s11
18e1f7dc8	fmsub s27,s28,s24,s27
18e1f7dcc	fmul s27,s27,s31
18e1f7dd0	dup v28.2S,v23.S[0x1]
18e1f7dd4	fcmgt v23.2S,v28.2S,v23.2S
18e1f7dd8	fmov w17,s23
18e1f7ddc	tst w17,#0x1
18e1f7de0	mov w17,#0x40
18e1f7de4	mov w0,#0x3c
18e1f7de8	csel x17,x0,x17,ne
18e1f7dec	ldr s23,[x15,x17]
18e1f7df0	fsub s25,s25,s27
18e1f7df4	fmadd s23,s25,s23,s27
18e1f7df8	fcmp s23,s26
18e1f7dfc	b.pl 0x18e1f7e34
18e1f7e00	fadd s18,s22,s22
18e1f7e04	fsub s20,s23,s24
18e1f7e08	fcmp s3,s19
18e1f7e0c	fcsel s18,s18,s20,mi
18e1f7e10	fcvtzs w17,s18
18e1f7e14	ldr s18,[x15, #0x44]
18e1f7e18	cmp w17,w8
18e1f7e1c	csel w8,w17,w8,lt
18e1f7e20	fcmp s18,s11
18e1f7e24	b.ge 0x18e1f800c
18e1f7e28	mov w0,#0x1
18e1f7e2c	mov w2,#0x7fffffff
18e1f7e30	b 0x18e1f7ef0
18e1f7e34	fcmp s23,#0.0
18e1f7e38	b.le 0x18e1f8048
18e1f7e3c	fcvtzs w17,s23
18e1f7e40	b 0x18e1f79e0
18e1f7e44	dup v29.2S,v28.S[0x1]
18e1f7e48	fsub v28.2S,v29.2S,v28.2S
18e1f7e4c	fabs s28,s28
18e1f7e50	ldr s29,[x15, #0x38]
18e1f7e54	fmul s28,s29,s28
18e1f7e58	fminnm s28,s28,s11
18e1f7e5c	fsub s28,s11,s28
18e1f7e60	ldp s29,s30,[x15, #0x4c]
18e1f7e64	fmadd s29,s29,s28,s30
18e1f7e68	ldp s30,s31,[x15, #0x54]
18e1f7e6c	fmadd s29,s29,s28,s30
18e1f7e70	fmadd s29,s29,s28,s31
18e1f7e74	ldp s30,s31,[x15, #0x5c]
18e1f7e78	fmadd s29,s29,s28,s30
18e1f7e7c	fmadd s29,s29,s28,s31
18e1f7e80	ldp s30,s31,[x15, #0x64]
18e1f7e84	fmul s28,s30,s28
18e1f7e88	fmadd s28,s29,s28,s11
18e1f7e8c	fmsub s27,s28,s25,s27
18e1f7e90	fmul s27,s27,s31
18e1f7e94	dup v28.2S,v24.S[0x1]
18e1f7e98	fcmgt v24.2S,v28.2S,v24.2S
18e1f7e9c	fmov w0,s24
18e1f7ea0	tst w0,#0x1
18e1f7ea4	mov w0,#0x40
18e1f7ea8	mov w2,#0x3c
18e1f7eac	csel x0,x2,x0,ne
18e1f7eb0	ldr s24,[x15,x0]
18e1f7eb4	fsub s26,s26,s27
18e1f7eb8	fmadd s24,s26,s24,s27
18e1f7ebc	fcmp s24,s21
18e1f7ec0	b.pl 0x18e1f801c
18e1f7ec4	fadd s18,s23,s23
18e1f7ec8	fsub s20,s24,s25
18e1f7ecc	fcmp s5,s19
18e1f7ed0	fcsel s18,s18,s20,mi
18e1f7ed4	fcvtzs w2,s18
18e1f7ed8	ldr s18,[x15, #0x44]
18e1f7edc	cmp w2,w8
18e1f7ee0	csel w8,w2,w8,lt
18e1f7ee4	fcmp s18,s11
18e1f7ee8	b.ge 0x18e1f800c
18e1f7eec	mov w0,#0x1
18e1f7ef0	mov v22.16B,v18.16B
18e1f7ef4	mov v20.16B,v18.16B
18e1f7ef8	cbz w23,0x18e1f7fb4
18e1f7efc	ldrb w3,[x15, #0x6d]
18e1f7f00	cmp w3,#0x1
18e1f7f04	b.ne 0x18e1f7fb4
18e1f7f08	cbz w0,0x18e1f7f14
18e1f7f0c	ldr s19,[x15, #0x44]
18e1f7f10	b 0x18e1f7f24
18e1f7f14	fcmp s22,s20
18e1f7f18	fcsel s19,s22,s20,mi
18e1f7f1c	fcmp s18,s19
18e1f7f20	fcsel s19,s18,s19,mi
18e1f7f24	fcmp s19,s11
18e1f7f28	b.pl 0x18e1f7fb4
18e1f7f2c	tbz w14,#0x0,0x18e1f7f7c
18e1f7f30	tbz w13,#0x0,0x18e1f7fa8
18e1f7f34	adrp x8,0x18e25f000
18e1f7f38	ldr s18,[x8, #0xe50]
18e1f7f3c	fmaxnm s18,s19,s18
18e1f7f40	fcmp s19,s17
18e1f7f44	fcsel s19,s19,s17,gt
18e1f7f48	ldr w8,[sp, #0x80]
18e1f7f4c	cmp w8,#0x1
18e1f7f50	fcsel s18,s18,s19,eq
18e1f7f54	fcmp s9,s18
18e1f7f58	fcsel s9,s9,s18,mi
18e1f7f5c	fcmp s15,s18
18e1f7f60	fcsel s15,s15,s18,mi
18e1f7f64	fcmp s14,s18
18e1f7f68	fcsel s14,s14,s18,mi
18e1f7f6c	mov w8,#0x1
18e1f7f70	mov w13,#0x1
18e1f7f74	mov w14,#0x1
18e1f7f78	b 0x18e1f800c
18e1f7f7c	ldr x8,[sp, #0xb0]
18e1f7f80	cbz x8,0x18e1f9bfc
18e1f7f84	ldr x8,[sp, #0xa0]
18e1f7f88	ldrb w8,[x8, w10, SXTW ]
18e1f7f8c	ucvtf s17,w8
18e1f7f90	adrp x13,0x18e25f000
18e1f7f94	ldr s21,[x13, #0xc14]
18e1f7f98	fmul s17,s17,s21
18e1f7f9c	ldr w13,[sp, #0x90]
18e1f7fa0	cmp w8,w13, UXTB 
18e1f7fa4	b.hi 0x18e1f7f34
18e1f7fa8	mov w13,#0x0
18e1f7fac	mov w8,#0x1
18e1f7fb0	mov w14,#0x1
18e1f7fb4	fcmp s22,s9
18e1f7fb8	fcsel s9,s22,s9,mi
18e1f7fbc	fcmp s18,s15
18e1f7fc0	fcsel s15,s18,s15,mi
18e1f7fc4	cbz w0,0x18e1f7fec
18e1f7fc8	fcmp s20,s14
18e1f7fcc	fcsel s14,s20,s14,mi
18e1f7fd0	fcmp s9,#0.0
18e1f7fd4	b.ne 0x18e1f800c
18e1f7fd8	fcmp s15,#0.0
18e1f7fdc	b.ne 0x18e1f800c
18e1f7fe0	fcmp s14,#0.0
18e1f7fe4	b.eq 0x18e1f808c
18e1f7fe8	b 0x18e1f800c
18e1f7fec	cmp w17,w8
18e1f7ff0	csel w8,w17,w8,lt
18e1f7ff4	cmp w16,w8
18e1f7ff8	csel w8,w16,w8,lt
18e1f7ffc	fcmp s20,s14
18e1f8000	fcsel s14,s20,s14,mi
18e1f8004	cmp w2,w8
18e1f8008	csel w8,w2,w8,lt
18e1f800c	add x11,x11,#0x1
18e1f8010	subs x12,x12,#0x1
18e1f8014	b.ne 0x18e1f78e0
18e1f8018	b 0x18e1f808c
18e1f801c	fcmp s24,#0.0
18e1f8020	b.le 0x18e1f8060
18e1f8024	mov w0,#0x0
18e1f8028	fcvtzs w2,s24
18e1f802c	b 0x18e1f7a68
18e1f8030	fadd s18,s20,s11
18e1f8034	fcmp s18,#0.0
18e1f8038	b.pl 0x18e1f8040
18e1f803c	movi v18.2D,#0x0
18e1f8040	mov w16,#0x1
18e1f8044	b 0x18e1f796c
18e1f8048	fadd s22,s23,s11
18e1f804c	fcmp s22,#0.0
18e1f8050	b.pl 0x18e1f8058
18e1f8054	movi v22.2D,#0x0
18e1f8058	mov w17,#0x1
18e1f805c	b 0x18e1f79ec
18e1f8060	fadd s20,s24,s11
18e1f8064	mov w0,#0x0
18e1f8068	fcmp s20,#0.0
18e1f806c	b.pl 0x18e1f8074
18e1f8070	movi v20.2D,#0x0
18e1f8074	mov w2,#0x1
18e1f8078	cbnz w23,0x18e1f7efc
18e1f807c	b 0x18e1f7fb4
18e1f8080	fmov s9,0x3f800000
18e1f8084	fmov s15,0x3f800000
18e1f8088	fmov s14,0x3f800000
18e1f808c	fcmp s15,s2
18e1f8090	cset w10,ne
18e1f8094	fcmp s9,s0
18e1f8098	csinc w10,w10,wzr,eq
18e1f809c	fcmp s14,s1
18e1f80a0	csinc w10,w10,wzr,eq
18e1f80a4	tbnz w9,#0x0,0x18e1f80e8
18e1f80a8	fminnm s3,s9,s15
18e1f80ac	fminnm s3,s3,s14
18e1f80b0	fcmp s3,s11
18e1f80b4	ccmp w21,w5,#0x0,mi
18e1f80b8	ldr w9,[sp, #0x34]
18e1f80bc	ccmp w9,#0x1,#0x8,le
18e1f80c0	ldr w9,[sp, #0x120]
18e1f80c4	ccmp w22,w9,#0x8,ge
18e1f80c8	ldr w9,[sp, #0x110]
18e1f80cc	ccmp w22,w9,#0x0,ge
18e1f80d0	b.ge 0x18e1f80e8
18e1f80d4	sub w9,w5,w21
18e1f80d8	cmp w9,#0x1
18e1f80dc	csinc w9,w9,wzr,gt
18e1f80e0	cmp w8,w9
18e1f80e4	csel w8,w8,w9,lt
18e1f80e8	subs w9,w27,w21
18e1f80ec	ldr w11,[sp, #0x100]
18e1f80f0	csinc w11,w11,wzr,ge
18e1f80f4	cmp w9,#0x1
18e1f80f8	csinc w9,w9,wzr,gt
18e1f80fc	cmp w8,w9
18e1f8100	csel w9,w8,w9,lt
18e1f8104	tst w11,#0x1
18e1f8108	csel w23,w8,w9,ne
18e1f810c	cbz w10,0x18e1f8138
18e1f8110	cbz w1,0x18e1f8144
18e1f8114	stp s0,s2,[x29, #-0xc0]
18e1f8118	ldr x0,[sp, #0x130]
18e1f811c	stur s1,[x29, #-0xb8]
18e1f8120	sub x2,x29,#0xc0
18e1f8124	bl 0x190119d20
18e1f8128	ldr w5,[sp, #0xc0]
18e1f812c	ldr x4,[sp, #0xf8]
18e1f8130	mov w1,#0x0
18e1f8134	b 0x18e1f8144
18e1f8138	mov v14.16B,v1.16B
18e1f813c	mov v15.16B,v2.16B
18e1f8140	mov v9.16B,v0.16B
18e1f8144	cmp w23,#0x1
18e1f8148	csinc w8,w23,wzr,gt
18e1f814c	add w1,w1,w8
18e1f8150	add w21,w8,w21
18e1f8154	cmp w21,w20
18e1f8158	mov v0.16B,v9.16B
18e1f815c	mov v2.16B,v15.16B
18e1f8160	mov v1.16B,v14.16B
18e1f8164	b.ge 0x18e1f817c
18e1f8168	b 0x18e1f77d8
18e1f816c	mov w1,#0x0
18e1f8170	fmov s14,0xbf800000
18e1f8174	fmov s15,0xbf800000
18e1f8178	fmov s9,0xbf800000
18e1f817c	stp s9,s15,[x29, #-0xc0]
18e1f8180	ldr x0,[sp, #0x130]
18e1f8184	stur s14,[x29, #-0xb8]
18e1f8188	sub x2,x29,#0xc0
18e1f818c	bl 0x190119d20
18e1f8190	add w22,w22,#0x1
18e1f8194	ldr w8,[sp, #0x2c]
18e1f8198	cmp w22,w8
18e1f819c	b.lt 0x18e1f76c4
18e1f81a0	b 0x18e1f9b58
18e1f81a4	cbz w9,0x18e1f9570
18e1f81a8	str s10,[sp, #0xc]
18e1f81ac	ldr w8,[sp, #0x2c]
18e1f81b0	cmp w22,w8
18e1f81b4	b.ge 0x18e1f9b58
18e1f81b8	ldr w9,[sp, #0x1c8]
18e1f81bc	ldr w10,[sp, #0x1cc]
18e1f81c0	fmov s0,0x3f000000
18e1f81c4	fmul s0,s9,s0
18e1f81c8	str s0,[sp, #0x40]
18e1f81cc	ldr w8,[sp, #0x1d4]
18e1f81d0	ldr w11,[sp, #0x1d0]
18e1f81d4	str w9,[sp, #0xf8]
18e1f81d8	str w11,[sp, #0x50]
18e1f81dc	add w9,w11,w9
18e1f81e0	str w9,[sp, #0xd0]
18e1f81e4	str w10,[sp, #0xe0]
18e1f81e8	add w8,w8,w10
18e1f81ec	str w8,[sp, #0xc0]
18e1f81f0	ldr x26,[sp, #0x1c0]
18e1f81f4	ldr s9,[sp, #0x1f0]
18e1f81f8	ldr s0,[sp, #0x1ec]
18e1f81fc	str s0,[sp, #0x38]
18e1f8200	ldr w8,[sp, #0x1b8]
18e1f8204	str x8,[sp, #0xb0]
18e1f8208	fmov s11,0x3f800000
18e1f820c	mov w27,#0x7fffffff
18e1f8210	add x23,sp,#0x200
18e1f8214	movi d12,#0x0
18e1f8218	movi v13.2D,#0x0
18e1f821c	ldr x0,[sp, #0x130]
18e1f8220	bl 0x190119d40
18e1f8224	scvtf s0,w22
18e1f8228	fmaxnm s1,s9,s0
18e1f822c	fadd s2,s0,s11
18e1f8230	fminnm s1,s1,s2
18e1f8234	fsub s1,s1,s9
18e1f8238	ldr w8,[sp, #0x24]
18e1f823c	cmp w8,#0x2
18e1f8240	b.ne 0x18e1f8284
18e1f8244	fabs s1,s1
18e1f8248	ldr s2,[sp, #0x40]
18e1f824c	fcmp s1,s2
18e1f8250	mov v1.16B,v2.16B
18e1f8254	ldr w15,[sp, #0xf8]
18e1f8258	ldr w17,[sp, #0xe0]
18e1f825c	ldr w0,[sp, #0xd0]
18e1f8260	ldr w2,[sp, #0xc0]
18e1f8264	ldr x3,[sp, #0xb0]
18e1f8268	adrp x4,0x18e25f000
18e1f826c	b.ls 0x18e1f82dc
18e1f8270	str wzr,[sp, #0x110]
18e1f8274	mov w5,#0x0
18e1f8278	mov w8,#0x1
18e1f827c	str w8,[sp, #0x120]
18e1f8280	b 0x18e1f82f8
18e1f8284	ldr s2,[sp, #0xc]
18e1f8288	fmsub s1,s1,s1,s2
18e1f828c	fcmp s1,#0.0
18e1f8290	b.ge 0x18e1f82c0
18e1f8294	str wzr,[sp, #0x110]
18e1f8298	mov w5,#0x0
18e1f829c	mov w8,#0x1
18e1f82a0	str w8,[sp, #0x120]
18e1f82a4	ldr w15,[sp, #0xf8]
18e1f82a8	ldr w17,[sp, #0xe0]
18e1f82ac	ldr w0,[sp, #0xd0]
18e1f82b0	ldr w2,[sp, #0xc0]
18e1f82b4	ldr x3,[sp, #0xb0]
18e1f82b8	adrp x4,0x18e25f000
18e1f82bc	b 0x18e1f82f8
18e1f82c0	fsqrt s1,s1
18e1f82c4	ldr w15,[sp, #0xf8]
18e1f82c8	ldr w17,[sp, #0xe0]
18e1f82cc	ldr w0,[sp, #0xd0]
18e1f82d0	ldr w2,[sp, #0xc0]
18e1f82d4	ldr x3,[sp, #0xb0]
18e1f82d8	adrp x4,0x18e25f000
18e1f82dc	str wzr,[sp, #0x120]
18e1f82e0	ldr s3,[sp, #0x38]
18e1f82e4	fsub s2,s3,s1
18e1f82e8	fcvtms w5,s2
18e1f82ec	fadd s1,s3,s1
18e1f82f0	fcvtps w8,s1
18e1f82f4	str w8,[sp, #0x110]
18e1f82f8	ldr w8,[sp, #0x30]
18e1f82fc	cmp w8,#0x1
18e1f8300	b.lt 0x18e1f8c10
18e1f8304	mov w1,#0x0
18e1f8308	ldr w8,[sp, #0x120]
18e1f830c	eor w8,w8,#0x1
18e1f8310	str w8,[sp, #0x100]
18e1f8314	ldr s1,[x26, #0x4]
18e1f8318	fadd s1,s1,s0
18e1f831c	str q1,[sp, #0x90]
18e1f8320	ldr s1,[x26, #0xc]
18e1f8324	fadd s1,s1,s0
18e1f8328	str q1,[sp, #0x80]
18e1f832c	ldr s1,[x26, #0x14]
18e1f8330	fadd s0,s1,s0
18e1f8334	str q0,[sp, #0x60]
18e1f8338	fmov s1,0xbf800000
18e1f833c	fmov s2,0xbf800000
18e1f8340	fmov s0,0xbf800000
18e1f8344	ldr w24,[sp, #0x28]
18e1f8348	str w5,[sp, #0xa0]
18e1f834c	ldr s10,[x26]
18e1f8350	ldr s14,[x26, #0x8]
18e1f8354	ldr s8,[x26, #0x10]
18e1f8358	subs w6,w15,w24
18e1f835c	ccmp w0,w24,#0x4,le
18e1f8360	ccmp w22,w17,#0x8,gt
18e1f8364	ccmp w22,w2,#0x0,ge
18e1f8368	cset w25,lt
18e1f836c	cmp w5,w24
18e1f8370	ldr w8,[sp, #0x100]
18e1f8374	csel w8,wzr,w8,gt
18e1f8378	ldr w9,[sp, #0x110]
18e1f837c	subs w21,w9,w24
18e1f8380	csel w19,wzr,w8,lt
18e1f8384	orr w7,w25,w19
18e1f8388	tbz w7,#0x0,0x18e1f8428
18e1f838c	cmp w1,#0x1
18e1f8390	b.lt 0x18e1f83f0
18e1f8394	stp s1,s2,[x29, #-0xc0]
18e1f8398	ldr x0,[sp, #0x130]
18e1f839c	stur s0,[x29, #-0xb8]
18e1f83a0	sub x2,x29,#0xc0
18e1f83a4	mov x27,x26
18e1f83a8	mov x26,x20
18e1f83ac	mov x20,x6
18e1f83b0	mov x28,x22
18e1f83b4	mov x22,x7
18e1f83b8	bl 0x190119d20
18e1f83bc	mov x7,x22
18e1f83c0	mov x22,x28
18e1f83c4	mov x6,x20
18e1f83c8	mov x20,x26
18e1f83cc	mov x26,x27
18e1f83d0	mov w27,#0x7fffffff
18e1f83d4	ldr w5,[sp, #0xa0]
18e1f83d8	adrp x4,0x18e25f000
18e1f83dc	ldr x3,[sp, #0xb0]
18e1f83e0	ldr w2,[sp, #0xc0]
18e1f83e4	ldr w0,[sp, #0xd0]
18e1f83e8	ldr w17,[sp, #0xe0]
18e1f83ec	ldr w15,[sp, #0xf8]
18e1f83f0	mov w1,#0x0
18e1f83f4	sub w8,w0,w24
18e1f83f8	tst w25,#0x1
18e1f83fc	csel w8,w8,w27,ne
18e1f8400	cmp w8,w21
18e1f8404	cset w9,gt
18e1f8408	tst w19,w9
18e1f840c	csinc w8,w8,w21,eq
18e1f8410	cmp w8,#0x1
18e1f8414	csinc w8,w8,wzr,gt
18e1f8418	fmov s0,0x3f800000
18e1f841c	fmov s2,0x3f800000
18e1f8420	fmov s1,0x3f800000
18e1f8424	b 0x18e1f842c
18e1f8428	sub w8,w20,w24
18e1f842c	cmp w3,#0x0
18e1f8430	cset w9,eq
18e1f8434	orr w9,w9,w19
18e1f8438	fmov s15,0x3f800000
18e1f843c	tbz w9,#0x0,0x18e1f84fc
18e1f8440	fmov s10,0x3f800000
18e1f8444	fmov s14,0x3f800000
18e1f8448	fcmp s10,s2
18e1f844c	cset w9,ne
18e1f8450	fcmp s15,s1
18e1f8454	csinc w9,w9,wzr,eq
18e1f8458	fcmp s14,s0
18e1f845c	csinc w9,w9,wzr,eq
18e1f8460	tbnz w7,#0x0,0x18e1f8498
18e1f8464	fminnm s3,s15,s10
18e1f8468	fminnm s3,s3,s14
18e1f846c	fcmp s3,s11
18e1f8470	ccmp w15,w24,#0x8,mi
18e1f8474	ldr w10,[sp, #0x50]
18e1f8478	ccmp w10,#0x1,#0x8,ge
18e1f847c	ccmp w22,w17,#0x8,ge
18e1f8480	ccmp w22,w2,#0x0,ge
18e1f8484	b.ge 0x18e1f8498
18e1f8488	cmp w6,#0x1
18e1f848c	csinc w10,w6,wzr,gt
18e1f8490	cmp w8,w10
18e1f8494	csel w8,w8,w10,lt
18e1f8498	subs w10,w5,w24
18e1f849c	ldr w11,[sp, #0x120]
18e1f84a0	csinc w11,w11,wzr,ge
18e1f84a4	cmp w10,#0x1
18e1f84a8	csinc w10,w10,wzr,gt
18e1f84ac	cmp w8,w10
18e1f84b0	csel w10,w8,w10,lt
18e1f84b4	tst w11,#0x1
18e1f84b8	csel w19,w8,w10,ne
18e1f84bc	cbz w9,0x18e1f8bdc
18e1f84c0	cbz w1,0x18e1f8be8
18e1f84c4	stp s1,s2,[x29, #-0xc0]
18e1f84c8	ldr x0,[sp, #0x130]
18e1f84cc	stur s0,[x29, #-0xb8]
18e1f84d0	sub x2,x29,#0xc0
18e1f84d4	bl 0x190119d20
18e1f84d8	ldr w5,[sp, #0xa0]
18e1f84dc	adrp x4,0x18e25f000
18e1f84e0	ldr x3,[sp, #0xb0]
18e1f84e4	ldr w2,[sp, #0xc0]
18e1f84e8	ldr w0,[sp, #0xd0]
18e1f84ec	ldr w17,[sp, #0xe0]
18e1f84f0	ldr w15,[sp, #0xf8]
18e1f84f4	mov w1,#0x0
18e1f84f8	b 0x18e1f8be8
18e1f84fc	mov x9,#0x0
18e1f8500	scvtf s5,w24
18e1f8504	fadd s3,s10,s5
18e1f8508	fadd s4,s14,s5
18e1f850c	fadd s5,s8,s5
18e1f8510	mov v6.16B,v4.16B
18e1f8514	ldp q7,q16,[sp, #0x80]
18e1f8518	mov v6.S[0x1],v7.S[0x0]
18e1f851c	mov v7.16B,v3.16B
18e1f8520	mov v7.S[0x1],v16.S[0x0]
18e1f8524	mov v16.16B,v5.16B
18e1f8528	ldr q17,[sp, #0x60]
18e1f852c	mov v16.S[0x1],v17.S[0x0]
18e1f8530	fmov s14,0x3f800000
18e1f8534	mov x10,x3
18e1f8538	fmov s10,0x3f800000
18e1f853c	lsl x11,x9,#0x7
18e1f8540	sub x12,x11,x9, LSL #0x4
18e1f8544	add x11,x23,x12
18e1f8548	cbz w25,0x18e1f8554
18e1f854c	ldrb w12,[x11, #0x6d]
18e1f8550	tbnz w12,#0x0,0x18e1f86fc
18e1f8554	ldp d18,d19,[x11, #0x20]
18e1f8558	fabd v20.2S,v6.2S,v18.2S
18e1f855c	fsub v25.2S,v20.2S,v19.2S
18e1f8560	dup s24,v25.S[0x1]
18e1f8564	fmov s17,0x3f800000
18e1f8568	fcmp s24,#0.0
18e1f856c	b.ge 0x18e1f85c0
18e1f8570	fcmp s25,#0.0
18e1f8574	b.ge 0x18e1f85c8
18e1f8578	ldr s22,[x11, #0x30]
18e1f857c	dup v21.2S,v22.S[0x0]
18e1f8580	fadd v23.2S,v21.2S,v25.2S
18e1f8584	fmaxnm v21.2S,v23.2S,v12.2S
18e1f8588	dup s26,v23.S[0x1]
18e1f858c	fcmp s23,s26
18e1f8590	fcsel s23,s26,s23,mi
18e1f8594	fcmp s23,#0.0
18e1f8598	fcsel s23,s13,s23,gt
18e1f859c	fmul v26.2S,v21.2S,v21.2S
18e1f85a0	faddp s26,v26.2S
18e1f85a4	fsqrt s26,s26
18e1f85a8	fsub s26,s26,s22
18e1f85ac	fadd s23,s26,s23
18e1f85b0	fcmp s23,#0.0
18e1f85b4	b.le 0x18e1f870c
18e1f85b8	fcmp s4,s18
18e1f85bc	b.le 0x18e1f882c
18e1f85c0	mov w12,#0x7fffffff
18e1f85c4	b 0x18e1f85d4
18e1f85c8	fcvtzs w12,s25
18e1f85cc	fcmp s4,s18
18e1f85d0	csel w12,w12,w27,mi
18e1f85d4	fmov s20,0x3f800000
18e1f85d8	fabd v21.2S,v7.2S,v18.2S
18e1f85dc	fsub v26.2S,v21.2S,v19.2S
18e1f85e0	dup s25,v26.S[0x1]
18e1f85e4	fcmp s25,#0.0
18e1f85e8	b.ge 0x18e1f863c
18e1f85ec	fcmp s26,#0.0
18e1f85f0	b.ge 0x18e1f8644
18e1f85f4	ldr s23,[x11, #0x30]
18e1f85f8	dup v22.2S,v23.S[0x0]
18e1f85fc	fadd v24.2S,v22.2S,v26.2S
18e1f8600	fmaxnm v22.2S,v24.2S,v12.2S
18e1f8604	dup s27,v24.S[0x1]
18e1f8608	fcmp s24,s27
18e1f860c	fcsel s24,s27,s24,mi
18e1f8610	fcmp s24,#0.0
18e1f8614	fcsel s24,s13,s24,gt
18e1f8618	fmul v27.2S,v22.2S,v22.2S
18e1f861c	faddp s27,v27.2S
18e1f8620	fsqrt s27,s27
18e1f8624	fsub s27,s27,s23
18e1f8628	fadd s24,s27,s24
18e1f862c	fcmp s24,#0.0
18e1f8630	b.le 0x18e1f876c
18e1f8634	fcmp s3,s18
18e1f8638	b.le 0x18e1f887c
18e1f863c	mov w13,#0x7fffffff
18e1f8640	b 0x18e1f8650
18e1f8644	fcvtzs w13,s26
18e1f8648	fcmp s3,s18
18e1f864c	csel w13,w13,w27,mi
18e1f8650	fabd v22.2S,v16.2S,v18.2S
18e1f8654	fsub v27.2S,v22.2S,v19.2S
18e1f8658	dup s26,v27.S[0x1]
18e1f865c	fmov s21,0x3f800000
18e1f8660	fcmp s26,#0.0
18e1f8664	b.ge 0x18e1f86b8
18e1f8668	fcmp s27,#0.0
18e1f866c	b.ge 0x18e1f86c0
18e1f8670	ldr s24,[x11, #0x30]
18e1f8674	dup v23.2S,v24.S[0x0]
18e1f8678	fadd v25.2S,v23.2S,v27.2S
18e1f867c	fmaxnm v23.2S,v25.2S,v12.2S
18e1f8680	dup s28,v25.S[0x1]
18e1f8684	fcmp s25,s28
18e1f8688	fcsel s25,s28,s25,mi
18e1f868c	fcmp s25,#0.0
18e1f8690	fcsel s25,s13,s25,gt
18e1f8694	fmul v28.2S,v23.2S,v23.2S
18e1f8698	faddp s28,v28.2S
18e1f869c	fsqrt s28,s28
18e1f86a0	fsub s28,s28,s24
18e1f86a4	fadd s25,s28,s25
18e1f86a8	fcmp s25,#0.0
18e1f86ac	b.le 0x18e1f87cc
18e1f86b0	fcmp s5,s18
18e1f86b4	b.le 0x18e1f88cc
18e1f86b8	mov w14,#0x7fffffff
18e1f86bc	b 0x18e1f86cc
18e1f86c0	fcvtzs w11,s27
18e1f86c4	fcmp s5,s18
18e1f86c8	csel w14,w11,w27,mi
18e1f86cc	fcmp s17,s15
18e1f86d0	fcsel s15,s17,s15,mi
18e1f86d4	fcmp s20,s10
18e1f86d8	fcsel s10,s20,s10,mi
18e1f86dc	cmp w13,w8
18e1f86e0	csel w8,w13,w8,lt
18e1f86e4	cmp w12,w8
18e1f86e8	csel w8,w12,w8,lt
18e1f86ec	fcmp s21,s14
18e1f86f0	fcsel s14,s21,s14,mi
18e1f86f4	cmp w14,w8
18e1f86f8	csel w8,w14,w8,lt
18e1f86fc	add x9,x9,#0x1
18e1f8700	subs x10,x10,#0x1
18e1f8704	b.ne 0x18e1f853c
18e1f8708	b 0x18e1f8448
18e1f870c	ldr s27,[x11, #0x48]
18e1f8710	ldr s22,[x11, #0x34]
18e1f8714	dup v26.2S,v22.S[0x0]
18e1f8718	fmla v26.2S,v25.2S,v27.S[0x0]
18e1f871c	fcmp s26,#0.0
18e1f8720	b.ls 0x18e1f8850
18e1f8724	fmaxnm v26.2S,v26.2S,v12.2S
18e1f8728	fmul v24.2S,v26.2S,v26.2S
18e1f872c	faddp s24,v24.2S
18e1f8730	fsqrt s25,s24
18e1f8734	ldr s24,[x4, #0xe4c]
18e1f8738	fadd s27,s22,s24
18e1f873c	fcmp s25,s27
18e1f8740	b.ls 0x18e1f891c
18e1f8744	ldrb w12,[x11, #0x6c]
18e1f8748	cmp w12,#0x1
18e1f874c	b.ne 0x18e1f8940
18e1f8750	dup s27,v26.S[0x1]
18e1f8754	fminnm s28,s26,s27
18e1f8758	fmaxnm s26,s26,s27
18e1f875c	fdiv s27,s28,s26
18e1f8760	fcmp s26,#0.0
18e1f8764	fcsel s26,s27,s13,ne
18e1f8768	b 0x18e1f895c
18e1f876c	ldr s28,[x11, #0x48]
18e1f8770	ldr s23,[x11, #0x34]
18e1f8774	dup v27.2S,v23.S[0x0]
18e1f8778	fmla v27.2S,v26.2S,v28.S[0x0]
18e1f877c	fcmp s27,#0.0
18e1f8780	b.ls 0x18e1f88a0
18e1f8784	fmaxnm v27.2S,v27.2S,v12.2S
18e1f8788	fmul v25.2S,v27.2S,v27.2S
18e1f878c	faddp s25,v25.2S
18e1f8790	fsqrt s26,s25
18e1f8794	ldr s25,[x4, #0xe4c]
18e1f8798	fadd s28,s23,s25
18e1f879c	fcmp s26,s28
18e1f87a0	b.ls 0x18e1f8928
18e1f87a4	ldrb w13,[x11, #0x6c]
18e1f87a8	cmp w13,#0x1
18e1f87ac	b.ne 0x18e1f89f4
18e1f87b0	dup s28,v27.S[0x1]
18e1f87b4	fminnm s29,s27,s28
18e1f87b8	fmaxnm s27,s27,s28
18e1f87bc	fdiv s28,s29,s27
18e1f87c0	fcmp s27,#0.0
18e1f87c4	fcsel s27,s28,s13,ne
18e1f87c8	b 0x18e1f8a10
18e1f87cc	ldr s29,[x11, #0x48]
18e1f87d0	ldr s24,[x11, #0x34]
18e1f87d4	dup v28.2S,v24.S[0x0]
18e1f87d8	fmla v28.2S,v27.2S,v29.S[0x0]
18e1f87dc	fcmp s28,#0.0
18e1f87e0	b.ls 0x18e1f88f0
18e1f87e4	fmaxnm v27.2S,v28.2S,v12.2S
18e1f87e8	fmul v19.2S,v27.2S,v27.2S
18e1f87ec	faddp s19,v19.2S
18e1f87f0	fsqrt s26,s19
18e1f87f4	ldr s19,[x4, #0xe4c]
18e1f87f8	fadd s28,s24,s19
18e1f87fc	fcmp s26,s28
18e1f8800	b.ls 0x18e1f8934
18e1f8804	ldrb w14,[x11, #0x6c]
18e1f8808	cmp w14,#0x1
18e1f880c	b.ne 0x18e1f8aa8
18e1f8810	dup s28,v27.S[0x1]
18e1f8814	fminnm s29,s27,s28
18e1f8818	fmaxnm s27,s27,s28
18e1f881c	fdiv s28,s29,s27
18e1f8820	fcmp s27,#0.0
18e1f8824	fcsel s27,s28,s13,ne
18e1f8828	b 0x18e1f8ac4
18e1f882c	mov v20.16B,v21.16B
18e1f8830	mov v20.S[0x0],v22.S[0x0]
18e1f8834	fmul v20.2S,v20.2S,v20.2S
18e1f8838	dup v22.2S,v20.S[0x1]
18e1f883c	fsub v20.2S,v20.2S,v22.2S
18e1f8840	fsqrt s20,s20
18e1f8844	fsub s20,s21,s20
18e1f8848	fcvtzs w12,s20
18e1f884c	b 0x18e1f85d4
18e1f8850	fadd s20,s24,s11
18e1f8854	fcmp s20,#0.0
18e1f8858	fcsel s20,s13,s20,mi
18e1f885c	fadd v21.2S,v18.2S,v19.2S
18e1f8860	fadd s22,s4,s22
18e1f8864	fsub s21,s21,s22
18e1f8868	fcvtzs w12,s21
18e1f886c	ldr s21,[x4, #0xe4c]
18e1f8870	fcmp s24,s21
18e1f8874	b.pl 0x18e1f85d8
18e1f8878	b 0x18e1f89d4
18e1f887c	mov v21.16B,v22.16B
18e1f8880	mov v21.S[0x0],v23.S[0x0]
18e1f8884	fmul v21.2S,v21.2S,v21.2S
18e1f8888	dup v23.2S,v21.S[0x1]
18e1f888c	fsub v21.2S,v21.2S,v23.2S
18e1f8890	fsqrt s21,s21
18e1f8894	fsub s21,s22,s21
18e1f8898	fcvtzs w13,s21
18e1f889c	b 0x18e1f8650
18e1f88a0	fadd s17,s25,s11
18e1f88a4	fcmp s17,#0.0
18e1f88a8	fcsel s17,s13,s17,mi
18e1f88ac	fadd v21.2S,v18.2S,v19.2S
18e1f88b0	fadd s22,s3,s23
18e1f88b4	fsub s21,s21,s22
18e1f88b8	fcvtzs w13,s21
18e1f88bc	ldr s21,[x4, #0xe4c]
18e1f88c0	fcmp s25,s21
18e1f88c4	b.pl 0x18e1f8650
18e1f88c8	b 0x18e1f8a88
18e1f88cc	mov v18.16B,v23.16B
18e1f88d0	mov v18.S[0x0],v24.S[0x0]
18e1f88d4	fmul v18.2S,v18.2S,v18.2S
18e1f88d8	dup v19.2S,v18.S[0x1]
18e1f88dc	fsub v18.2S,v18.2S,v19.2S
18e1f88e0	fsqrt s18,s18
18e1f88e4	fsub s18,s23,s18
18e1f88e8	fcvtzs w14,s18
18e1f88ec	b 0x18e1f86cc
18e1f88f0	fadd s21,s26,s11
18e1f88f4	fcmp s21,#0.0
18e1f88f8	fcsel s21,s13,s21,mi
18e1f88fc	fadd v18.2S,v18.2S,v19.2S
18e1f8900	fadd s19,s5,s24
18e1f8904	fsub s18,s18,s19
18e1f8908	fcvtzs w14,s18
18e1f890c	ldr s18,[x4, #0xe4c]
18e1f8910	fcmp s26,s18
18e1f8914	b.pl 0x18e1f86cc
18e1f8918	b 0x18e1f8b3c
18e1f891c	fadd s17,s20,s20
18e1f8920	fsub s19,s25,s22
18e1f8924	b 0x18e1f89c8
18e1f8928	fadd s17,s21,s21
18e1f892c	fsub s19,s26,s23
18e1f8930	b 0x18e1f8a7c
18e1f8934	fadd s17,s22,s22
18e1f8938	fsub s19,s26,s24
18e1f893c	b 0x18e1f8b30
18e1f8940	dup v27.2S,v26.S[0x1]
18e1f8944	fsub v26.2S,v27.2S,v26.2S
18e1f8948	fabs s26,s26
18e1f894c	ldr s27,[x11, #0x38]
18e1f8950	fmul s26,s27,s26
18e1f8954	fminnm s26,s26,s11
18e1f8958	fsub s26,s11,s26
18e1f895c	ldp s27,s28,[x11, #0x4c]
18e1f8960	fmadd s27,s27,s26,s28
18e1f8964	ldp s28,s29,[x11, #0x54]
18e1f8968	fmadd s27,s27,s26,s28
18e1f896c	fmadd s27,s27,s26,s29
18e1f8970	ldp s28,s29,[x11, #0x5c]
18e1f8974	fmadd s27,s27,s26,s28
18e1f8978	fmadd s27,s27,s26,s29
18e1f897c	ldp s28,s29,[x11, #0x64]
18e1f8980	fmul s26,s28,s26
18e1f8984	fmadd s26,s27,s26,s11
18e1f8988	fmsub s25,s26,s22,s25
18e1f898c	fmul s25,s25,s29
18e1f8990	dup v26.2S,v21.S[0x1]
18e1f8994	fcmgt v21.2S,v26.2S,v21.2S
18e1f8998	fmov w12,s21
18e1f899c	tst w12,#0x1
18e1f89a0	mov w12,#0x40
18e1f89a4	mov w13,#0x3c
18e1f89a8	csel x12,x13,x12,ne
18e1f89ac	ldr s21,[x11,x12]
18e1f89b0	fsub s23,s23,s25
18e1f89b4	fmadd s21,s23,s21,s25
18e1f89b8	fcmp s21,s24
18e1f89bc	b.pl 0x18e1f89e4
18e1f89c0	fadd s17,s20,s20
18e1f89c4	fsub s19,s21,s22
18e1f89c8	fcmp s4,s18
18e1f89cc	fcsel s17,s17,s19,mi
18e1f89d0	fcvtzs w12,s17
18e1f89d4	ldr s17,[x11, #0x44]
18e1f89d8	cmp w12,w8
18e1f89dc	csel w8,w12,w8,lt
18e1f89e0	b 0x18e1f8b48
18e1f89e4	fcmp s21,#0.0
18e1f89e8	b.le 0x18e1f8b94
18e1f89ec	fcvtzs w12,s21
18e1f89f0	b 0x18e1f85cc
18e1f89f4	dup v28.2S,v27.S[0x1]
18e1f89f8	fsub v27.2S,v28.2S,v27.2S
18e1f89fc	fabs s27,s27
18e1f8a00	ldr s28,[x11, #0x38]
18e1f8a04	fmul s27,s28,s27
18e1f8a08	fminnm s27,s27,s11
18e1f8a0c	fsub s27,s11,s27
18e1f8a10	ldp s28,s29,[x11, #0x4c]
18e1f8a14	fmadd s28,s28,s27,s29
18e1f8a18	ldp s29,s30,[x11, #0x54]
18e1f8a1c	fmadd s28,s28,s27,s29
18e1f8a20	fmadd s28,s28,s27,s30
18e1f8a24	ldp s29,s30,[x11, #0x5c]
18e1f8a28	fmadd s28,s28,s27,s29
18e1f8a2c	fmadd s28,s28,s27,s30
18e1f8a30	ldp s29,s30,[x11, #0x64]
18e1f8a34	fmul s27,s29,s27
18e1f8a38	fmadd s27,s28,s27,s11
18e1f8a3c	fmsub s26,s27,s23,s26
18e1f8a40	fmul s26,s26,s30
18e1f8a44	dup v27.2S,v22.S[0x1]
18e1f8a48	fcmgt v22.2S,v27.2S,v22.2S
18e1f8a4c	fmov w13,s22
18e1f8a50	tst w13,#0x1
18e1f8a54	mov w13,#0x40
18e1f8a58	mov w14,#0x3c
18e1f8a5c	csel x13,x14,x13,ne
18e1f8a60	ldr s22,[x11,x13]
18e1f8a64	fsub s24,s24,s26
18e1f8a68	fmadd s22,s24,s22,s26
18e1f8a6c	fcmp s22,s25
18e1f8a70	b.pl 0x18e1f8a98
18e1f8a74	fadd s17,s21,s21
18e1f8a78	fsub s19,s22,s23
18e1f8a7c	fcmp s3,s18
18e1f8a80	fcsel s17,s17,s19,mi
18e1f8a84	fcvtzs w13,s17
18e1f8a88	ldr s17,[x11, #0x44]
18e1f8a8c	cmp w13,w8
18e1f8a90	csel w8,w13,w8,lt
18e1f8a94	b 0x18e1f8b48
18e1f8a98	fcmp s22,#0.0
18e1f8a9c	b.le 0x18e1f8bac
18e1f8aa0	fcvtzs w13,s22
18e1f8aa4	b 0x18e1f8648
18e1f8aa8	dup v28.2S,v27.S[0x1]
18e1f8aac	fsub v27.2S,v28.2S,v27.2S
18e1f8ab0	fabs s27,s27
18e1f8ab4	ldr s28,[x11, #0x38]
18e1f8ab8	fmul s27,s28,s27
18e1f8abc	fminnm s27,s27,s11
18e1f8ac0	fsub s27,s11,s27
18e1f8ac4	ldp s28,s29,[x11, #0x4c]
18e1f8ac8	fmadd s28,s28,s27,s29
18e1f8acc	ldp s29,s30,[x11, #0x54]
18e1f8ad0	fmadd s28,s28,s27,s29
18e1f8ad4	fmadd s28,s28,s27,s30
18e1f8ad8	ldp s29,s30,[x11, #0x5c]
18e1f8adc	fmadd s28,s28,s27,s29
18e1f8ae0	fmadd s28,s28,s27,s30
18e1f8ae4	ldp s29,s30,[x11, #0x64]
18e1f8ae8	fmul s27,s29,s27
18e1f8aec	fmadd s27,s28,s27,s11
18e1f8af0	fmsub s26,s27,s24,s26
18e1f8af4	fmul s26,s26,s30
18e1f8af8	dup v27.2S,v23.S[0x1]
18e1f8afc	fcmgt v23.2S,v27.2S,v23.2S
18e1f8b00	fmov w14,s23
18e1f8b04	tst w14,#0x1
18e1f8b08	mov w14,#0x40
18e1f8b0c	mov w16,#0x3c
18e1f8b10	csel x14,x16,x14,ne
18e1f8b14	ldr s23,[x11,x14]
18e1f8b18	fsub s25,s25,s26
18e1f8b1c	fmadd s23,s25,s23,s26
18e1f8b20	fcmp s23,s19
18e1f8b24	b.pl 0x18e1f8b84
18e1f8b28	fadd s17,s22,s22
18e1f8b2c	fsub s19,s23,s24
18e1f8b30	fcmp s5,s18
18e1f8b34	fcsel s17,s17,s19,mi
18e1f8b38	fcvtzs w14,s17
18e1f8b3c	ldr s17,[x11, #0x44]
18e1f8b40	cmp w14,w8
18e1f8b44	csel w8,w14,w8,lt
18e1f8b48	fcmp s17,s11
18e1f8b4c	b.ge 0x18e1f86fc
18e1f8b50	fcmp s17,s15
18e1f8b54	fcsel s15,s17,s15,mi
18e1f8b58	fcmp s17,s10
18e1f8b5c	fcsel s10,s17,s10,mi
18e1f8b60	fcmp s17,s14
18e1f8b64	fcsel s14,s17,s14,mi
18e1f8b68	fcmp s15,#0.0
18e1f8b6c	b.ne 0x18e1f86fc
18e1f8b70	fcmp s10,#0.0
18e1f8b74	b.ne 0x18e1f86fc
18e1f8b78	fcmp s14,#0.0
18e1f8b7c	b.eq 0x18e1f8448
18e1f8b80	b 0x18e1f86fc
18e1f8b84	fcmp s23,#0.0
18e1f8b88	b.le 0x18e1f8bc4
18e1f8b8c	fcvtzs w11,s23
18e1f8b90	b 0x18e1f86c4
18e1f8b94	fadd s20,s21,s11
18e1f8b98	fcmp s20,#0.0
18e1f8b9c	b.pl 0x18e1f8ba4
18e1f8ba0	movi v20.2D,#0x0
18e1f8ba4	mov w12,#0x1
18e1f8ba8	b 0x18e1f85d8
18e1f8bac	fadd s17,s22,s11
18e1f8bb0	fcmp s17,#0.0
18e1f8bb4	b.pl 0x18e1f8bbc
18e1f8bb8	movi v17.2D,#0x0
18e1f8bbc	mov w13,#0x1
18e1f8bc0	b 0x18e1f8650
18e1f8bc4	fadd s21,s23,s11
18e1f8bc8	fcmp s21,#0.0
18e1f8bcc	b.pl 0x18e1f8bd4
18e1f8bd0	movi v21.2D,#0x0
18e1f8bd4	mov w14,#0x1
18e1f8bd8	b 0x18e1f86cc
18e1f8bdc	mov v14.16B,v0.16B
18e1f8be0	mov v10.16B,v2.16B
18e1f8be4	mov v15.16B,v1.16B
18e1f8be8	cmp w19,#0x1
18e1f8bec	csinc w8,w19,wzr,gt
18e1f8bf0	add w1,w1,w8
18e1f8bf4	add w24,w8,w24
18e1f8bf8	cmp w24,w20
18e1f8bfc	mov v1.16B,v15.16B
18e1f8c00	mov v2.16B,v10.16B
18e1f8c04	mov v0.16B,v14.16B
18e1f8c08	b.ge 0x18e1f8c20
18e1f8c0c	b 0x18e1f834c
18e1f8c10	mov w1,#0x0
18e1f8c14	fmov s14,0xbf800000
18e1f8c18	fmov s10,0xbf800000
18e1f8c1c	fmov s15,0xbf800000
18e1f8c20	stp s15,s10,[x29, #-0xc0]
18e1f8c24	ldr x0,[sp, #0x130]
18e1f8c28	stur s14,[x29, #-0xb8]
18e1f8c2c	sub x2,x29,#0xc0
18e1f8c30	bl 0x190119d20
18e1f8c34	add w22,w22,#0x1
18e1f8c38	ldr w8,[sp, #0x2c]
18e1f8c3c	cmp w22,w8
18e1f8c40	b.ne 0x18e1f821c
18e1f8c44	b 0x18e1f9b58
18e1f8c48	tbz w9,#0x0,0x18e1f9588
18e1f8c4c	ldr w8,[sp, #0x2c]
18e1f8c50	cmp w22,w8
18e1f8c54	b.ge 0x18e1f9b58
18e1f8c58	ldr w9,[sp, #0x1c8]
18e1f8c5c	ldr w10,[sp, #0x1cc]
18e1f8c60	ldr w8,[sp, #0x1d4]
18e1f8c64	ldr w11,[sp, #0x1d0]
18e1f8c68	str w9,[sp, #0x120]
18e1f8c6c	str w11,[sp, #0xa0]
18e1f8c70	add w9,w11,w9
18e1f8c74	str w9,[sp, #0x100]
18e1f8c78	str w10,[sp, #0x110]
18e1f8c7c	add w8,w8,w10
18e1f8c80	str w8,[sp, #0xf8]
18e1f8c84	ldr x26,[sp, #0x1c0]
18e1f8c88	ldr w8,[sp, #0x1b8]
18e1f8c8c	str x8,[sp, #0xe0]
18e1f8c90	fmov s8,0x3f800000
18e1f8c94	add x28,sp,#0x200
18e1f8c98	movi d9,#0x0
18e1f8c9c	movi v10.2D,#0x0
18e1f8ca0	adrp x23,0x18e25f000
18e1f8ca4	mov w19,#0x7fffffff
18e1f8ca8	ldr x0,[sp, #0x130]
18e1f8cac	bl 0x190119d40
18e1f8cb0	ldr w8,[sp, #0x30]
18e1f8cb4	cmp w8,#0x1
18e1f8cb8	b.lt 0x18e1f9538
18e1f8cbc	mov w1,#0x0
18e1f8cc0	scvtf s0,w22
18e1f8cc4	ldr s1,[x26, #0x4]
18e1f8cc8	fadd s1,s1,s0
18e1f8ccc	str q1,[sp, #0xd0]
18e1f8cd0	ldr s1,[x26, #0xc]
18e1f8cd4	fadd s1,s1,s0
18e1f8cd8	str q1,[sp, #0xc0]
18e1f8cdc	ldr s1,[x26, #0x14]
18e1f8ce0	fadd s0,s1,s0
18e1f8ce4	str q0,[sp, #0xb0]
18e1f8ce8	fmov s1,0xbf800000
18e1f8cec	fmov s2,0xbf800000
18e1f8cf0	fmov s0,0xbf800000
18e1f8cf4	ldr w21,[sp, #0x28]
18e1f8cf8	ldr w14,[sp, #0x120]
18e1f8cfc	ldr w15,[sp, #0x110]
18e1f8d00	ldr w17,[sp, #0x100]
18e1f8d04	ldr w0,[sp, #0xf8]
18e1f8d08	ldr x2,[sp, #0xe0]
18e1f8d0c	ldr s11,[x26]
18e1f8d10	ldr s12,[x26, #0x8]
18e1f8d14	ldr s13,[x26, #0x10]
18e1f8d18	subs w25,w14,w21
18e1f8d1c	ccmp w17,w21,#0x4,le
18e1f8d20	ccmp w22,w15,#0x8,gt
18e1f8d24	ccmp w22,w0,#0x0,ge
18e1f8d28	cset w27,lt
18e1f8d2c	cmp w27,#0x1
18e1f8d30	b.ne 0x18e1f9468
18e1f8d34	cmp w1,#0x1
18e1f8d38	b.lt 0x18e1f8d64
18e1f8d3c	stp s1,s2,[x29, #-0xc0]
18e1f8d40	ldr x0,[sp, #0x130]
18e1f8d44	stur s0,[x29, #-0xb8]
18e1f8d48	sub x2,x29,#0xc0
18e1f8d4c	bl 0x190119d20
18e1f8d50	ldr x2,[sp, #0xe0]
18e1f8d54	ldr w0,[sp, #0xf8]
18e1f8d58	ldr w17,[sp, #0x100]
18e1f8d5c	ldr w15,[sp, #0x110]
18e1f8d60	ldr w14,[sp, #0x120]
18e1f8d64	mov w1,#0x0
18e1f8d68	sub w8,w17,w21
18e1f8d6c	cmp w8,#0x1
18e1f8d70	csinc w24,w8,wzr,gt
18e1f8d74	fmov s0,0x3f800000
18e1f8d78	fmov s2,0x3f800000
18e1f8d7c	fmov s1,0x3f800000
18e1f8d80	cbz w2,0x18e1f9470
18e1f8d84	mov x8,#0x0
18e1f8d88	scvtf s5,w21
18e1f8d8c	fadd s3,s11,s5
18e1f8d90	fadd s4,s12,s5
18e1f8d94	fadd s5,s13,s5
18e1f8d98	mov v6.16B,v4.16B
18e1f8d9c	ldp q7,q16,[sp, #0xc0]
18e1f8da0	mov v6.S[0x1],v7.S[0x0]
18e1f8da4	mov v7.16B,v3.16B
18e1f8da8	mov v7.S[0x1],v16.S[0x0]
18e1f8dac	mov v16.16B,v5.16B
18e1f8db0	ldr q17,[sp, #0xb0]
18e1f8db4	mov v16.S[0x1],v17.S[0x0]
18e1f8db8	fmov s11,0x3f800000
18e1f8dbc	mov x9,x2
18e1f8dc0	fmov s12,0x3f800000
18e1f8dc4	fmov s13,0x3f800000
18e1f8dc8	lsl x10,x8,#0x7
18e1f8dcc	sub x11,x10,x8, LSL #0x4
18e1f8dd0	add x10,x28,x11
18e1f8dd4	cbz w27,0x18e1f8de0
18e1f8dd8	ldrb w11,[x10, #0x6d]
18e1f8ddc	tbnz w11,#0x0,0x18e1f8f88
18e1f8de0	ldp d18,d19,[x10, #0x20]
18e1f8de4	fabd v20.2S,v6.2S,v18.2S
18e1f8de8	fsub v25.2S,v20.2S,v19.2S
18e1f8dec	dup s24,v25.S[0x1]
18e1f8df0	fmov s17,0x3f800000
18e1f8df4	fcmp s24,#0.0
18e1f8df8	b.ge 0x18e1f8e4c
18e1f8dfc	fcmp s25,#0.0
18e1f8e00	b.ge 0x18e1f8e54
18e1f8e04	ldr s22,[x10, #0x30]
18e1f8e08	dup v21.2S,v22.S[0x0]
18e1f8e0c	fadd v23.2S,v21.2S,v25.2S
18e1f8e10	fmaxnm v21.2S,v23.2S,v9.2S
18e1f8e14	dup s26,v23.S[0x1]
18e1f8e18	fcmp s23,s26
18e1f8e1c	fcsel s23,s26,s23,mi
18e1f8e20	fcmp s23,#0.0
18e1f8e24	fcsel s23,s10,s23,gt
18e1f8e28	fmul v26.2S,v21.2S,v21.2S
18e1f8e2c	faddp s26,v26.2S
18e1f8e30	fsqrt s26,s26
18e1f8e34	fsub s26,s26,s22
18e1f8e38	fadd s23,s26,s23
18e1f8e3c	fcmp s23,#0.0
18e1f8e40	b.le 0x18e1f8f98
18e1f8e44	fcmp s4,s18
18e1f8e48	b.le 0x18e1f90b8
18e1f8e4c	mov w11,#0x7fffffff
18e1f8e50	b 0x18e1f8e60
18e1f8e54	fcvtzs w11,s25
18e1f8e58	fcmp s4,s18
18e1f8e5c	csel w11,w11,w19,mi
18e1f8e60	fmov s20,0x3f800000
18e1f8e64	fabd v21.2S,v7.2S,v18.2S
18e1f8e68	fsub v26.2S,v21.2S,v19.2S
18e1f8e6c	dup s25,v26.S[0x1]
18e1f8e70	fcmp s25,#0.0
18e1f8e74	b.ge 0x18e1f8ec8
18e1f8e78	fcmp s26,#0.0
18e1f8e7c	b.ge 0x18e1f8ed0
18e1f8e80	ldr s23,[x10, #0x30]
18e1f8e84	dup v22.2S,v23.S[0x0]
18e1f8e88	fadd v24.2S,v22.2S,v26.2S
18e1f8e8c	fmaxnm v22.2S,v24.2S,v9.2S
18e1f8e90	dup s27,v24.S[0x1]
18e1f8e94	fcmp s24,s27
18e1f8e98	fcsel s24,s27,s24,mi
18e1f8e9c	fcmp s24,#0.0
18e1f8ea0	fcsel s24,s10,s24,gt
18e1f8ea4	fmul v27.2S,v22.2S,v22.2S
18e1f8ea8	faddp s27,v27.2S
18e1f8eac	fsqrt s27,s27
18e1f8eb0	fsub s27,s27,s23
18e1f8eb4	fadd s24,s27,s24
18e1f8eb8	fcmp s24,#0.0
18e1f8ebc	b.le 0x18e1f8ff8
18e1f8ec0	fcmp s3,s18
18e1f8ec4	b.le 0x18e1f9108
18e1f8ec8	mov w12,#0x7fffffff
18e1f8ecc	b 0x18e1f8edc
18e1f8ed0	fcvtzs w12,s26
18e1f8ed4	fcmp s3,s18
18e1f8ed8	csel w12,w12,w19,mi
18e1f8edc	fabd v22.2S,v16.2S,v18.2S
18e1f8ee0	fsub v27.2S,v22.2S,v19.2S
18e1f8ee4	dup s26,v27.S[0x1]
18e1f8ee8	fmov s21,0x3f800000
18e1f8eec	fcmp s26,#0.0
18e1f8ef0	b.ge 0x18e1f8f44
18e1f8ef4	fcmp s27,#0.0
18e1f8ef8	b.ge 0x18e1f8f4c
18e1f8efc	ldr s24,[x10, #0x30]
18e1f8f00	dup v23.2S,v24.S[0x0]
18e1f8f04	fadd v25.2S,v23.2S,v27.2S
18e1f8f08	fmaxnm v23.2S,v25.2S,v9.2S
18e1f8f0c	dup s28,v25.S[0x1]
18e1f8f10	fcmp s25,s28
18e1f8f14	fcsel s25,s28,s25,mi
18e1f8f18	fcmp s25,#0.0
18e1f8f1c	fcsel s25,s10,s25,gt
18e1f8f20	fmul v28.2S,v23.2S,v23.2S
18e1f8f24	faddp s28,v28.2S
18e1f8f28	fsqrt s28,s28
18e1f8f2c	fsub s28,s28,s24
18e1f8f30	fadd s25,s28,s25
18e1f8f34	fcmp s25,#0.0
18e1f8f38	b.le 0x18e1f9058
18e1f8f3c	fcmp s5,s18
18e1f8f40	b.le 0x18e1f9158
18e1f8f44	mov w13,#0x7fffffff
18e1f8f48	b 0x18e1f8f58
18e1f8f4c	fcvtzs w10,s27
18e1f8f50	fcmp s5,s18
18e1f8f54	csel w13,w10,w19,mi
18e1f8f58	fcmp s17,s13
18e1f8f5c	fcsel s13,s17,s13,mi
18e1f8f60	fcmp s20,s12
18e1f8f64	fcsel s12,s20,s12,mi
18e1f8f68	cmp w12,w24
18e1f8f6c	csel w10,w12,w24,lt
18e1f8f70	cmp w11,w10
18e1f8f74	csel w10,w11,w10,lt
18e1f8f78	fcmp s21,s11
18e1f8f7c	fcsel s11,s21,s11,mi
18e1f8f80	cmp w13,w10
18e1f8f84	csel w24,w13,w10,lt
18e1f8f88	add x8,x8,#0x1
18e1f8f8c	subs x9,x9,#0x1
18e1f8f90	b.ne 0x18e1f8dc8
18e1f8f94	b 0x18e1f947c
18e1f8f98	ldr s27,[x10, #0x48]
18e1f8f9c	ldr s22,[x10, #0x34]
18e1f8fa0	dup v26.2S,v22.S[0x0]
18e1f8fa4	fmla v26.2S,v25.2S,v27.S[0x0]
18e1f8fa8	fcmp s26,#0.0
18e1f8fac	b.ls 0x18e1f90dc
18e1f8fb0	fmaxnm v26.2S,v26.2S,v9.2S
18e1f8fb4	fmul v24.2S,v26.2S,v26.2S
18e1f8fb8	faddp s24,v24.2S
18e1f8fbc	fsqrt s25,s24
18e1f8fc0	ldr s24,[x23, #0xe4c]
18e1f8fc4	fadd s27,s22,s24
18e1f8fc8	fcmp s25,s27
18e1f8fcc	b.ls 0x18e1f91a8
18e1f8fd0	ldrb w11,[x10, #0x6c]
18e1f8fd4	cmp w11,#0x1
18e1f8fd8	b.ne 0x18e1f91cc
18e1f8fdc	dup s27,v26.S[0x1]
18e1f8fe0	fminnm s28,s26,s27
18e1f8fe4	fmaxnm s26,s26,s27
18e1f8fe8	fdiv s27,s28,s26
18e1f8fec	fcmp s26,#0.0
18e1f8ff0	fcsel s26,s27,s10,ne
18e1f8ff4	b 0x18e1f91e8
18e1f8ff8	ldr s28,[x10, #0x48]
18e1f8ffc	ldr s23,[x10, #0x34]
18e1f9000	dup v27.2S,v23.S[0x0]
18e1f9004	fmla v27.2S,v26.2S,v28.S[0x0]
18e1f9008	fcmp s27,#0.0
18e1f900c	b.ls 0x18e1f912c
18e1f9010	fmaxnm v27.2S,v27.2S,v9.2S
18e1f9014	fmul v25.2S,v27.2S,v27.2S
18e1f9018	faddp s25,v25.2S
18e1f901c	fsqrt s26,s25
18e1f9020	ldr s25,[x23, #0xe4c]
18e1f9024	fadd s28,s23,s25
18e1f9028	fcmp s26,s28
18e1f902c	b.ls 0x18e1f91b4
18e1f9030	ldrb w12,[x10, #0x6c]
18e1f9034	cmp w12,#0x1
18e1f9038	b.ne 0x18e1f9280
18e1f903c	dup s28,v27.S[0x1]
18e1f9040	fminnm s29,s27,s28
18e1f9044	fmaxnm s27,s27,s28
18e1f9048	fdiv s28,s29,s27
18e1f904c	fcmp s27,#0.0
18e1f9050	fcsel s27,s28,s10,ne
18e1f9054	b 0x18e1f929c
18e1f9058	ldr s29,[x10, #0x48]
18e1f905c	ldr s24,[x10, #0x34]
18e1f9060	dup v28.2S,v24.S[0x0]
18e1f9064	fmla v28.2S,v27.2S,v29.S[0x0]
18e1f9068	fcmp s28,#0.0
18e1f906c	b.ls 0x18e1f917c
18e1f9070	fmaxnm v27.2S,v28.2S,v9.2S
18e1f9074	fmul v19.2S,v27.2S,v27.2S
18e1f9078	faddp s19,v19.2S
18e1f907c	fsqrt s26,s19
18e1f9080	ldr s19,[x23, #0xe4c]
18e1f9084	fadd s28,s24,s19
18e1f9088	fcmp s26,s28
18e1f908c	b.ls 0x18e1f91c0
18e1f9090	ldrb w13,[x10, #0x6c]
18e1f9094	cmp w13,#0x1
18e1f9098	b.ne 0x18e1f9334
18e1f909c	dup s28,v27.S[0x1]
18e1f90a0	fminnm s29,s27,s28
18e1f90a4	fmaxnm s27,s27,s28
18e1f90a8	fdiv s28,s29,s27
18e1f90ac	fcmp s27,#0.0
18e1f90b0	fcsel s27,s28,s10,ne
18e1f90b4	b 0x18e1f9350
18e1f90b8	mov v20.16B,v21.16B
18e1f90bc	mov v20.S[0x0],v22.S[0x0]
18e1f90c0	fmul v20.2S,v20.2S,v20.2S
18e1f90c4	dup v22.2S,v20.S[0x1]
18e1f90c8	fsub v20.2S,v20.2S,v22.2S
18e1f90cc	fsqrt s20,s20
18e1f90d0	fsub s20,s21,s20
18e1f90d4	fcvtzs w11,s20
18e1f90d8	b 0x18e1f8e60
18e1f90dc	fadd s20,s24,s8
18e1f90e0	fcmp s20,#0.0
18e1f90e4	fcsel s20,s10,s20,mi
18e1f90e8	fadd v21.2S,v18.2S,v19.2S
18e1f90ec	fadd s22,s4,s22
18e1f90f0	fsub s21,s21,s22
18e1f90f4	fcvtzs w11,s21
18e1f90f8	ldr s21,[x23, #0xe4c]
18e1f90fc	fcmp s24,s21
18e1f9100	b.pl 0x18e1f8e64
18e1f9104	b 0x18e1f9260
18e1f9108	mov v21.16B,v22.16B
18e1f910c	mov v21.S[0x0],v23.S[0x0]
18e1f9110	fmul v21.2S,v21.2S,v21.2S
18e1f9114	dup v23.2S,v21.S[0x1]
18e1f9118	fsub v21.2S,v21.2S,v23.2S
18e1f911c	fsqrt s21,s21
18e1f9120	fsub s21,s22,s21
18e1f9124	fcvtzs w12,s21
18e1f9128	b 0x18e1f8edc
18e1f912c	fadd s17,s25,s8
18e1f9130	fcmp s17,#0.0
18e1f9134	fcsel s17,s10,s17,mi
18e1f9138	fadd v21.2S,v18.2S,v19.2S
18e1f913c	fadd s22,s3,s23
18e1f9140	fsub s21,s21,s22
18e1f9144	fcvtzs w12,s21
18e1f9148	ldr s21,[x23, #0xe4c]
18e1f914c	fcmp s25,s21
18e1f9150	b.pl 0x18e1f8edc
18e1f9154	b 0x18e1f9314
18e1f9158	mov v18.16B,v23.16B
18e1f915c	mov v18.S[0x0],v24.S[0x0]
18e1f9160	fmul v18.2S,v18.2S,v18.2S
18e1f9164	dup v19.2S,v18.S[0x1]
18e1f9168	fsub v18.2S,v18.2S,v19.2S
18e1f916c	fsqrt s18,s18
18e1f9170	fsub s18,s23,s18
18e1f9174	fcvtzs w13,s18
18e1f9178	b 0x18e1f8f58
18e1f917c	fadd s21,s26,s8
18e1f9180	fcmp s21,#0.0
18e1f9184	fcsel s21,s10,s21,mi
18e1f9188	fadd v18.2S,v18.2S,v19.2S
18e1f918c	fadd s19,s5,s24
18e1f9190	fsub s18,s18,s19
18e1f9194	fcvtzs w13,s18
18e1f9198	ldr s18,[x23, #0xe4c]
18e1f919c	fcmp s26,s18
18e1f91a0	b.pl 0x18e1f8f58
18e1f91a4	b 0x18e1f93c8
18e1f91a8	fadd s17,s20,s20
18e1f91ac	fsub s19,s25,s22
18e1f91b0	b 0x18e1f9254
18e1f91b4	fadd s17,s21,s21
18e1f91b8	fsub s19,s26,s23
18e1f91bc	b 0x18e1f9308
18e1f91c0	fadd s17,s22,s22
18e1f91c4	fsub s19,s26,s24
18e1f91c8	b 0x18e1f93bc
18e1f91cc	dup v27.2S,v26.S[0x1]
18e1f91d0	fsub v26.2S,v27.2S,v26.2S
18e1f91d4	fabs s26,s26
18e1f91d8	ldr s27,[x10, #0x38]
18e1f91dc	fmul s26,s27,s26
18e1f91e0	fminnm s26,s26,s8
18e1f91e4	fsub s26,s8,s26
18e1f91e8	ldp s27,s28,[x10, #0x4c]
18e1f91ec	fmadd s27,s27,s26,s28
18e1f91f0	ldp s28,s29,[x10, #0x54]
18e1f91f4	fmadd s27,s27,s26,s28
18e1f91f8	fmadd s27,s27,s26,s29
18e1f91fc	ldp s28,s29,[x10, #0x5c]
18e1f9200	fmadd s27,s27,s26,s28
18e1f9204	fmadd s27,s27,s26,s29
18e1f9208	ldp s28,s29,[x10, #0x64]
18e1f920c	fmul s26,s28,s26
18e1f9210	fmadd s26,s27,s26,s8
18e1f9214	fmsub s25,s26,s22,s25
18e1f9218	fmul s25,s25,s29
18e1f921c	dup v26.2S,v21.S[0x1]
18e1f9220	fcmgt v21.2S,v26.2S,v21.2S
18e1f9224	fmov w11,s21
18e1f9228	tst w11,#0x1
18e1f922c	mov w11,#0x40
18e1f9230	mov w12,#0x3c
18e1f9234	csel x11,x12,x11,ne
18e1f9238	ldr s21,[x10,x11]
18e1f923c	fsub s23,s23,s25
18e1f9240	fmadd s21,s23,s21,s25
18e1f9244	fcmp s21,s24
18e1f9248	b.pl 0x18e1f9270
18e1f924c	fadd s17,s20,s20
18e1f9250	fsub s19,s21,s22
18e1f9254	fcmp s4,s18
18e1f9258	fcsel s17,s17,s19,mi
18e1f925c	fcvtzs w11,s17
18e1f9260	ldr s17,[x10, #0x44]
18e1f9264	cmp w11,w24
18e1f9268	csel w24,w11,w24,lt
18e1f926c	b 0x18e1f93d4
18e1f9270	fcmp s21,#0.0
18e1f9274	b.le 0x18e1f9420
18e1f9278	fcvtzs w11,s21
18e1f927c	b 0x18e1f8e58
18e1f9280	dup v28.2S,v27.S[0x1]
18e1f9284	fsub v27.2S,v28.2S,v27.2S
18e1f9288	fabs s27,s27
18e1f928c	ldr s28,[x10, #0x38]
18e1f9290	fmul s27,s28,s27
18e1f9294	fminnm s27,s27,s8
18e1f9298	fsub s27,s8,s27
18e1f929c	ldp s28,s29,[x10, #0x4c]
18e1f92a0	fmadd s28,s28,s27,s29
18e1f92a4	ldp s29,s30,[x10, #0x54]
18e1f92a8	fmadd s28,s28,s27,s29
18e1f92ac	fmadd s28,s28,s27,s30
18e1f92b0	ldp s29,s30,[x10, #0x5c]
18e1f92b4	fmadd s28,s28,s27,s29
18e1f92b8	fmadd s28,s28,s27,s30
18e1f92bc	ldp s29,s30,[x10, #0x64]
18e1f92c0	fmul s27,s29,s27
18e1f92c4	fmadd s27,s28,s27,s8
18e1f92c8	fmsub s26,s27,s23,s26
18e1f92cc	fmul s26,s26,s30
18e1f92d0	dup v27.2S,v22.S[0x1]
18e1f92d4	fcmgt v22.2S,v27.2S,v22.2S
18e1f92d8	fmov w12,s22
18e1f92dc	tst w12,#0x1
18e1f92e0	mov w12,#0x40
18e1f92e4	mov w13,#0x3c
18e1f92e8	csel x12,x13,x12,ne
18e1f92ec	ldr s22,[x10,x12]
18e1f92f0	fsub s24,s24,s26
18e1f92f4	fmadd s22,s24,s22,s26
18e1f92f8	fcmp s22,s25
18e1f92fc	b.pl 0x18e1f9324
18e1f9300	fadd s17,s21,s21
18e1f9304	fsub s19,s22,s23
18e1f9308	fcmp s3,s18
18e1f930c	fcsel s17,s17,s19,mi
18e1f9310	fcvtzs w12,s17
18e1f9314	ldr s17,[x10, #0x44]
18e1f9318	cmp w12,w24
18e1f931c	csel w24,w12,w24,lt
18e1f9320	b 0x18e1f93d4
18e1f9324	fcmp s22,#0.0
18e1f9328	b.le 0x18e1f9438
18e1f932c	fcvtzs w12,s22
18e1f9330	b 0x18e1f8ed4
18e1f9334	dup v28.2S,v27.S[0x1]
18e1f9338	fsub v27.2S,v28.2S,v27.2S
18e1f933c	fabs s27,s27
18e1f9340	ldr s28,[x10, #0x38]
18e1f9344	fmul s27,s28,s27
18e1f9348	fminnm s27,s27,s8
18e1f934c	fsub s27,s8,s27
18e1f9350	ldp s28,s29,[x10, #0x4c]
18e1f9354	fmadd s28,s28,s27,s29
18e1f9358	ldp s29,s30,[x10, #0x54]
18e1f935c	fmadd s28,s28,s27,s29
18e1f9360	fmadd s28,s28,s27,s30
18e1f9364	ldp s29,s30,[x10, #0x5c]
18e1f9368	fmadd s28,s28,s27,s29
18e1f936c	fmadd s28,s28,s27,s30
18e1f9370	ldp s29,s30,[x10, #0x64]
18e1f9374	fmul s27,s29,s27
18e1f9378	fmadd s27,s28,s27,s8
18e1f937c	fmsub s26,s27,s24,s26
18e1f9380	fmul s26,s26,s30
18e1f9384	dup v27.2S,v23.S[0x1]
18e1f9388	fcmgt v23.2S,v27.2S,v23.2S
18e1f938c	fmov w13,s23
18e1f9390	tst w13,#0x1
18e1f9394	mov w13,#0x40
18e1f9398	mov w16,#0x3c
18e1f939c	csel x13,x16,x13,ne
18e1f93a0	ldr s23,[x10,x13]
18e1f93a4	fsub s25,s25,s26
18e1f93a8	fmadd s23,s25,s23,s26
18e1f93ac	fcmp s23,s19
18e1f93b0	b.pl 0x18e1f9410
18e1f93b4	fadd s17,s22,s22
18e1f93b8	fsub s19,s23,s24
18e1f93bc	fcmp s5,s18
18e1f93c0	fcsel s17,s17,s19,mi
18e1f93c4	fcvtzs w13,s17
18e1f93c8	ldr s17,[x10, #0x44]
18e1f93cc	cmp w13,w24
18e1f93d0	csel w24,w13,w24,lt
18e1f93d4	fcmp s17,s8
18e1f93d8	b.ge 0x18e1f8f88
18e1f93dc	fcmp s17,s13
18e1f93e0	fcsel s13,s17,s13,mi
18e1f93e4	fcmp s17,s12
18e1f93e8	fcsel s12,s17,s12,mi
18e1f93ec	fcmp s17,s11
18e1f93f0	fcsel s11,s17,s11,mi
18e1f93f4	fcmp s13,#0.0
18e1f93f8	b.ne 0x18e1f8f88
18e1f93fc	fcmp s12,#0.0
18e1f9400	b.ne 0x18e1f8f88
18e1f9404	fcmp s11,#0.0
18e1f9408	b.eq 0x18e1f947c
18e1f940c	b 0x18e1f8f88
18e1f9410	fcmp s23,#0.0
18e1f9414	b.le 0x18e1f9450
18e1f9418	fcvtzs w10,s23
18e1f941c	b 0x18e1f8f50
18e1f9420	fadd s20,s21,s8
18e1f9424	fcmp s20,#0.0
18e1f9428	b.pl 0x18e1f9430
18e1f942c	movi v20.2D,#0x0
18e1f9430	mov w11,#0x1
18e1f9434	b 0x18e1f8e64
18e1f9438	fadd s17,s22,s8
18e1f943c	fcmp s17,#0.0
18e1f9440	b.pl 0x18e1f9448
18e1f9444	movi v17.2D,#0x0
18e1f9448	mov w12,#0x1
18e1f944c	b 0x18e1f8edc
18e1f9450	fadd s21,s23,s8
18e1f9454	fcmp s21,#0.0
18e1f9458	b.pl 0x18e1f9460
18e1f945c	movi v21.2D,#0x0
18e1f9460	mov w13,#0x1
18e1f9464	b 0x18e1f8f58
18e1f9468	sub w24,w20,w21
18e1f946c	cbnz w2,0x18e1f8d84
18e1f9470	fmov s13,0x3f800000
18e1f9474	fmov s12,0x3f800000
18e1f9478	fmov s11,0x3f800000
18e1f947c	fcmp s12,s2
18e1f9480	cset w8,ne
18e1f9484	fcmp s13,s1
18e1f9488	csinc w8,w8,wzr,eq
18e1f948c	fcmp s11,s0
18e1f9490	csinc w8,w8,wzr,eq
18e1f9494	tbnz w27,#0x0,0x18e1f94cc
18e1f9498	fminnm s3,s13,s12
18e1f949c	fminnm s3,s3,s11
18e1f94a0	fcmp s3,s8
18e1f94a4	ccmp w14,w21,#0x8,mi
18e1f94a8	ldr w9,[sp, #0xa0]
18e1f94ac	ccmp w9,#0x1,#0x8,ge
18e1f94b0	ccmp w22,w15,#0x8,ge
18e1f94b4	ccmp w22,w0,#0x0,ge
18e1f94b8	b.ge 0x18e1f94cc
18e1f94bc	cmp w25,#0x1
18e1f94c0	csinc w9,w25,wzr,gt
18e1f94c4	cmp w24,w9
18e1f94c8	csel w24,w24,w9,lt
18e1f94cc	cbz w8,0x18e1f9504
18e1f94d0	cbz w1,0x18e1f9510
18e1f94d4	stp s1,s2,[x29, #-0xc0]
18e1f94d8	ldr x0,[sp, #0x130]
18e1f94dc	stur s0,[x29, #-0xb8]
18e1f94e0	sub x2,x29,#0xc0
18e1f94e4	bl 0x190119d20
18e1f94e8	ldr x2,[sp, #0xe0]
18e1f94ec	ldr w0,[sp, #0xf8]
18e1f94f0	ldr w17,[sp, #0x100]
18e1f94f4	ldr w15,[sp, #0x110]
18e1f94f8	ldr w14,[sp, #0x120]
18e1f94fc	mov w1,#0x0
18e1f9500	b 0x18e1f9510
18e1f9504	mov v11.16B,v0.16B
18e1f9508	mov v12.16B,v2.16B
18e1f950c	mov v13.16B,v1.16B
18e1f9510	cmp w24,#0x1
18e1f9514	csinc w8,w24,wzr,gt
18e1f9518	add w1,w1,w8
18e1f951c	add w21,w8,w21
18e1f9520	cmp w21,w20
18e1f9524	mov v1.16B,v13.16B
18e1f9528	mov v2.16B,v12.16B
18e1f952c	mov v0.16B,v11.16B
18e1f9530	b.lt 0x18e1f8d0c
18e1f9534	b 0x18e1f9548
18e1f9538	mov w1,#0x0
18e1f953c	fmov s11,0xbf800000
18e1f9540	fmov s12,0xbf800000
18e1f9544	fmov s13,0xbf800000
18e1f9548	stp s13,s12,[x29, #-0xc0]
18e1f954c	ldr x0,[sp, #0x130]
18e1f9550	stur s11,[x29, #-0xb8]
18e1f9554	sub x2,x29,#0xc0
18e1f9558	bl 0x190119d20
18e1f955c	add w22,w22,#0x1
18e1f9560	ldr w8,[sp, #0x2c]
18e1f9564	cmp w22,w8
18e1f9568	b.ne 0x18e1f8ca8
18e1f956c	b 0x18e1f9b58
18e1f9570	cbz w19,0x18e1f95a0
18e1f9574	add x0,sp,#0x1a0
18e1f9578	add x1,sp,#0x130
18e1f957c	add x2,sp,#0x130
18e1f9580	bl 0x18e1fa8ec
18e1f9584	b 0x18e1f9b58
18e1f9588	cbz w19,0x18e1f95a0
18e1f958c	add x0,sp,#0x1a0
18e1f9590	add x1,sp,#0x130
18e1f9594	add x2,sp,#0x130
18e1f9598	bl 0x18e1fb298
18e1f959c	b 0x18e1f9b58
18e1f95a0	ldr w8,[sp, #0x2c]
18e1f95a4	cmp w22,w8
18e1f95a8	b.ge 0x18e1f9b58
18e1f95ac	ldr x19,[sp, #0x1c0]
18e1f95b0	ldr w21,[sp, #0x1b8]
18e1f95b4	add x23,sp,#0x200
18e1f95b8	movi d8,#0x0
18e1f95bc	movi v9.2D,#0x0
18e1f95c0	adrp x24,0x18e25f000
18e1f95c4	fmov s10,0x3f800000
18e1f95c8	mov w26,#0x3c
18e1f95cc	mov w27,#0x7fffffff
18e1f95d0	ldr x0,[sp, #0x130]
18e1f95d4	bl 0x190119d40
18e1f95d8	ldr w8,[sp, #0x30]
18e1f95dc	cmp w8,#0x1
18e1f95e0	b.lt 0x18e1f9b28
18e1f95e4	mov w1,#0x0
18e1f95e8	scvtf s0,w22
18e1f95ec	ldr s1,[x19, #0x4]
18e1f95f0	fadd s28,s1,s0
18e1f95f4	ldr s1,[x19, #0xc]
18e1f95f8	fadd s29,s1,s0
18e1f95fc	fmov s0,0xbf800000
18e1f9600	fmov s1,0xbf800000
18e1f9604	ldr w28,[sp, #0x28]
18e1f9608	mov w13,#0x40
18e1f960c	stp q29,q28,[sp, #0x110]
18e1f9610	sub w25,w20,w28
18e1f9614	cbz w21,0x18e1f9ac0
18e1f9618	mov x8,#0x0
18e1f961c	scvtf s3,w28
18e1f9620	ldr s2,[x19]
18e1f9624	fadd s2,s2,s3
18e1f9628	ldr s4,[x19, #0x8]
18e1f962c	fadd s3,s4,s3
18e1f9630	mov v4.16B,v3.16B
18e1f9634	mov v4.S[0x1],v29.S[0x0]
18e1f9638	mov v5.16B,v2.16B
18e1f963c	mov v5.S[0x1],v28.S[0x0]
18e1f9640	fmov s6,0x3f800000
18e1f9644	mov x9,x21
18e1f9648	fmov s11,0x3f800000
18e1f964c	fmov s12,0x3f800000
18e1f9650	lsl x10,x8,#0x7
18e1f9654	sub x11,x10,x8, LSL #0x4
18e1f9658	add x10,x23,x11
18e1f965c	ldp d7,d16,[x10, #0x20]
18e1f9660	fabd v17.2S,v4.2S,v7.2S
18e1f9664	fsub v22.2S,v17.2S,v16.2S
18e1f9668	dup s21,v22.S[0x1]
18e1f966c	fcmp s21,#0.0
18e1f9670	b.ge 0x18e1f96c4
18e1f9674	fcmp s22,#0.0
18e1f9678	b.ge 0x18e1f96cc
18e1f967c	ldr s19,[x10, #0x30]
18e1f9680	dup v18.2S,v19.S[0x0]
18e1f9684	fadd v20.2S,v18.2S,v22.2S
18e1f9688	fmaxnm v18.2S,v20.2S,v8.2S
18e1f968c	dup s23,v20.S[0x1]
18e1f9690	fcmp s20,s23
18e1f9694	fcsel s20,s23,s20,mi
18e1f9698	fcmp s20,#0.0
18e1f969c	fcsel s20,s9,s20,gt
18e1f96a0	fmul v23.2S,v18.2S,v18.2S
18e1f96a4	faddp s23,v23.2S
18e1f96a8	fsqrt s23,s23
18e1f96ac	fsub s23,s23,s19
18e1f96b0	fadd s20,s20,s23
18e1f96b4	fcmp s20,#0.0
18e1f96b8	b.le 0x18e1f9788
18e1f96bc	fcmp s3,s7
18e1f96c0	b.le 0x18e1f9848
18e1f96c4	mov w11,#0x7fffffff
18e1f96c8	b 0x18e1f96d8
18e1f96cc	fcvtzs w11,s22
18e1f96d0	fcmp s3,s7
18e1f96d4	csel w11,w11,w27,mi
18e1f96d8	fmov s17,0x3f800000
18e1f96dc	fabd v19.2S,v5.2S,v7.2S
18e1f96e0	fsub v24.2S,v19.2S,v16.2S
18e1f96e4	dup s23,v24.S[0x1]
18e1f96e8	fmov s18,0x3f800000
18e1f96ec	fcmp s23,#0.0
18e1f96f0	b.ge 0x18e1f9744
18e1f96f4	fcmp s24,#0.0
18e1f96f8	b.ge 0x18e1f974c
18e1f96fc	ldr s21,[x10, #0x30]
18e1f9700	dup v20.2S,v21.S[0x0]
18e1f9704	fadd v22.2S,v20.2S,v24.2S
18e1f9708	fmaxnm v20.2S,v22.2S,v8.2S
18e1f970c	dup s25,v22.S[0x1]
18e1f9710	fcmp s22,s25
18e1f9714	fcsel s22,s25,s22,mi
18e1f9718	fcmp s22,#0.0
18e1f971c	fcsel s22,s9,s22,gt
18e1f9720	fmul v25.2S,v20.2S,v20.2S
18e1f9724	faddp s25,v25.2S
18e1f9728	fsqrt s25,s25
18e1f972c	fsub s25,s25,s21
18e1f9730	fadd s22,s22,s25
18e1f9734	fcmp s22,#0.0
18e1f9738	b.le 0x18e1f97e8
18e1f973c	fcmp s2,s7
18e1f9740	b.le 0x18e1f9898
18e1f9744	mov w12,#0x7fffffff
18e1f9748	b 0x18e1f9758
18e1f974c	fcvtzs w10,s24
18e1f9750	fcmp s2,s7
18e1f9754	csel w12,w10,w27,mi
18e1f9758	fcmp s18,s12
18e1f975c	fcsel s12,s18,s12,mi
18e1f9760	fcmp s17,s11
18e1f9764	fcsel s11,s17,s11,mi
18e1f9768	cmp w12,w25
18e1f976c	csel w10,w12,w25,lt
18e1f9770	cmp w11,w10
18e1f9774	csel w25,w11,w10,lt
18e1f9778	add x8,x8,#0x1
18e1f977c	subs x9,x9,#0x1
18e1f9780	b.ne 0x18e1f9650
18e1f9784	b 0x18e1f9ac8
18e1f9788	ldr s24,[x10, #0x48]
18e1f978c	ldr s19,[x10, #0x34]
18e1f9790	dup v23.2S,v19.S[0x0]
18e1f9794	fmla v23.2S,v22.2S,v24.S[0x0]
18e1f9798	fcmp s23,#0.0
18e1f979c	b.ls 0x18e1f986c
18e1f97a0	fmaxnm v23.2S,v23.2S,v8.2S
18e1f97a4	fmul v21.2S,v23.2S,v23.2S
18e1f97a8	faddp s21,v21.2S
18e1f97ac	fsqrt s22,s21
18e1f97b0	ldr s21,[x24, #0xe4c]
18e1f97b4	fadd s24,s19,s21
18e1f97b8	fcmp s22,s24
18e1f97bc	b.ls 0x18e1f98e8
18e1f97c0	ldrb w11,[x10, #0x6c]
18e1f97c4	cmp w11,#0x1
18e1f97c8	b.ne 0x18e1f9900
18e1f97cc	dup s24,v23.S[0x1]
18e1f97d0	fminnm s25,s23,s24
18e1f97d4	fmaxnm s23,s23,s24
18e1f97d8	fdiv s24,s25,s23
18e1f97dc	fcmp s23,#0.0
18e1f97e0	fcsel s23,s24,s9,ne
18e1f97e4	b 0x18e1f991c
18e1f97e8	ldr s26,[x10, #0x48]
18e1f97ec	ldr s21,[x10, #0x34]
18e1f97f0	dup v25.2S,v21.S[0x0]
18e1f97f4	fmla v25.2S,v24.2S,v26.S[0x0]
18e1f97f8	fcmp s25,#0.0
18e1f97fc	b.ls 0x18e1f98bc
18e1f9800	fmaxnm v24.2S,v25.2S,v8.2S
18e1f9804	fmul v16.2S,v24.2S,v24.2S
18e1f9808	faddp s16,v16.2S
18e1f980c	fsqrt s23,s16
18e1f9810	ldr s16,[x24, #0xe4c]
18e1f9814	fadd s25,s21,s16
18e1f9818	fcmp s23,s25
18e1f981c	b.ls 0x18e1f98f4
18e1f9820	ldrb w12,[x10, #0x6c]
18e1f9824	cmp w12,#0x1
18e1f9828	b.ne 0x18e1f99ac
18e1f982c	dup s25,v24.S[0x1]
18e1f9830	fminnm s26,s24,s25
18e1f9834	fmaxnm s24,s24,s25
18e1f9838	fdiv s25,s26,s24
18e1f983c	fcmp s24,#0.0
18e1f9840	fcsel s24,s25,s9,ne
18e1f9844	b 0x18e1f99c8
18e1f9848	mov v17.16B,v18.16B
18e1f984c	mov v17.S[0x0],v19.S[0x0]
18e1f9850	fmul v17.2S,v17.2S,v17.2S
18e1f9854	dup v19.2S,v17.S[0x1]
18e1f9858	fsub v17.2S,v17.2S,v19.2S
18e1f985c	fsqrt s17,s17
18e1f9860	fsub s17,s18,s17
18e1f9864	fcvtzs w11,s17
18e1f9868	b 0x18e1f96d8
18e1f986c	fadd s17,s21,s10
18e1f9870	fcmp s17,#0.0
18e1f9874	fcsel s17,s9,s17,mi
18e1f9878	fadd v18.2S,v7.2S,v16.2S
18e1f987c	fadd s19,s3,s19
18e1f9880	fsub s18,s18,s19
18e1f9884	fcvtzs w11,s18
18e1f9888	ldr s18,[x24, #0xe4c]
18e1f988c	fcmp s21,s18
18e1f9890	b.pl 0x18e1f96dc
18e1f9894	b 0x18e1f998c
18e1f9898	mov v7.16B,v20.16B
18e1f989c	mov v7.S[0x0],v21.S[0x0]
18e1f98a0	fmul v7.2S,v7.2S,v7.2S
18e1f98a4	dup v16.2S,v7.S[0x1]
18e1f98a8	fsub v7.2S,v7.2S,v16.2S
18e1f98ac	fsqrt s7,s7
18e1f98b0	fsub s7,s20,s7
18e1f98b4	fcvtzs w12,s7
18e1f98b8	b 0x18e1f9758
18e1f98bc	fadd s18,s23,s10
18e1f98c0	fcmp s18,#0.0
18e1f98c4	fcsel s18,s9,s18,mi
18e1f98c8	fadd v7.2S,v7.2S,v16.2S
18e1f98cc	fadd s16,s2,s21
18e1f98d0	fsub s7,s7,s16
18e1f98d4	fcvtzs w12,s7
18e1f98d8	ldr s7,[x24, #0xe4c]
18e1f98dc	fcmp s23,s7
18e1f98e0	b.pl 0x18e1f9758
18e1f98e4	b 0x18e1f9a38
18e1f98e8	fadd s16,s17,s17
18e1f98ec	fsub s17,s22,s19
18e1f98f0	b 0x18e1f9980
18e1f98f4	fadd s16,s19,s19
18e1f98f8	fsub s17,s23,s21
18e1f98fc	b 0x18e1f9a2c
18e1f9900	dup v24.2S,v23.S[0x1]
18e1f9904	fsub v23.2S,v24.2S,v23.2S
18e1f9908	fabs s23,s23
18e1f990c	ldr s24,[x10, #0x38]
18e1f9910	fmul s23,s24,s23
18e1f9914	fminnm s23,s23,s10
18e1f9918	fsub s23,s10,s23
18e1f991c	ldp s24,s25,[x10, #0x4c]
18e1f9920	fmadd s24,s24,s23,s25
18e1f9924	ldp s25,s26,[x10, #0x54]
18e1f9928	fmadd s24,s24,s23,s25
18e1f992c	fmadd s24,s24,s23,s26
18e1f9930	ldp s25,s26,[x10, #0x5c]
18e1f9934	fmadd s24,s24,s23,s25
18e1f9938	fmadd s24,s24,s23,s26
18e1f993c	ldp s25,s26,[x10, #0x64]
18e1f9940	fmul s23,s25,s23
18e1f9944	fmadd s23,s24,s23,s10
18e1f9948	fmsub s22,s23,s19,s22
18e1f994c	fmul s22,s22,s26
18e1f9950	dup v23.2S,v18.S[0x1]
18e1f9954	fcmgt v18.2S,v23.2S,v18.2S
18e1f9958	fmov w11,s18
18e1f995c	tst w11,#0x1
18e1f9960	csel x11,x26,x13,ne
18e1f9964	ldr s18,[x10,x11]
18e1f9968	fsub s20,s20,s22
18e1f996c	fmadd s18,s20,s18,s22
18e1f9970	fcmp s18,s21
18e1f9974	b.pl 0x18e1f999c
18e1f9978	fadd s16,s17,s17
18e1f997c	fsub s17,s18,s19
18e1f9980	fcmp s3,s7
18e1f9984	fcsel s7,s16,s17,mi
18e1f9988	fcvtzs w11,s7
18e1f998c	ldr s7,[x10, #0x44]
18e1f9990	cmp w11,w25
18e1f9994	csel w25,w11,w25,lt
18e1f9998	b 0x18e1f9a44
18e1f999c	fcmp s18,#0.0
18e1f99a0	b.le 0x18e1f9a90
18e1f99a4	fcvtzs w11,s18
18e1f99a8	b 0x18e1f96d0
18e1f99ac	dup v25.2S,v24.S[0x1]
18e1f99b0	fsub v24.2S,v25.2S,v24.2S
18e1f99b4	fabs s24,s24
18e1f99b8	ldr s25,[x10, #0x38]
18e1f99bc	fmul s24,s25,s24
18e1f99c0	fminnm s24,s24,s10
18e1f99c4	fsub s24,s10,s24
18e1f99c8	ldp s25,s26,[x10, #0x4c]
18e1f99cc	fmadd s25,s25,s24,s26
18e1f99d0	ldp s26,s27,[x10, #0x54]
18e1f99d4	fmadd s25,s25,s24,s26
18e1f99d8	fmadd s25,s25,s24,s27
18e1f99dc	ldp s26,s27,[x10, #0x5c]
18e1f99e0	fmadd s25,s25,s24,s26
18e1f99e4	fmadd s25,s25,s24,s27
18e1f99e8	ldp s26,s27,[x10, #0x64]
18e1f99ec	fmul s24,s26,s24
18e1f99f0	fmadd s24,s25,s24,s10
18e1f99f4	fmsub s23,s24,s21,s23
18e1f99f8	fmul s23,s23,s27
18e1f99fc	dup v24.2S,v20.S[0x1]
18e1f9a00	fcmgt v20.2S,v24.2S,v20.2S
18e1f9a04	fmov w12,s20
18e1f9a08	tst w12,#0x1
18e1f9a0c	csel x12,x26,x13,ne
18e1f9a10	ldr s20,[x10,x12]
18e1f9a14	fsub s22,s22,s23
18e1f9a18	fmadd s20,s22,s20,s23
18e1f9a1c	fcmp s20,s16
18e1f9a20	b.pl 0x18e1f9a80
18e1f9a24	fadd s16,s19,s19
18e1f9a28	fsub s17,s20,s21
18e1f9a2c	fcmp s2,s7
18e1f9a30	fcsel s7,s16,s17,mi
18e1f9a34	fcvtzs w12,s7
18e1f9a38	ldr s7,[x10, #0x44]
18e1f9a3c	cmp w12,w25
18e1f9a40	csel w25,w12,w25,lt
18e1f9a44	fcmp s7,s10
18e1f9a48	b.ge 0x18e1f9778
18e1f9a4c	fcmp s7,s12
18e1f9a50	fcsel s12,s7,s12,mi
18e1f9a54	fcmp s7,s11
18e1f9a58	fcsel s11,s7,s11,mi
18e1f9a5c	fcmp s7,s6
18e1f9a60	fcsel s6,s7,s6,mi
18e1f9a64	fcmp s12,#0.0
18e1f9a68	b.ne 0x18e1f9778
18e1f9a6c	fcmp s11,#0.0
18e1f9a70	b.ne 0x18e1f9778
18e1f9a74	fcmp s6,#0.0
18e1f9a78	b.eq 0x18e1f9ac8
18e1f9a7c	b 0x18e1f9778
18e1f9a80	fcmp s20,#0.0
18e1f9a84	b.le 0x18e1f9aa8
18e1f9a88	fcvtzs w10,s20
18e1f9a8c	b 0x18e1f9750
18e1f9a90	fadd s17,s18,s10
18e1f9a94	fcmp s17,#0.0
18e1f9a98	b.pl 0x18e1f9aa0
18e1f9a9c	movi v17.2D,#0x0
18e1f9aa0	mov w11,#0x1
18e1f9aa4	b 0x18e1f96dc
18e1f9aa8	fadd s18,s20,s10
18e1f9aac	fcmp s18,#0.0
18e1f9ab0	b.pl 0x18e1f9ab8
18e1f9ab4	movi v18.2D,#0x0
18e1f9ab8	mov w12,#0x1
18e1f9abc	b 0x18e1f9758
18e1f9ac0	fmov s12,0x3f800000
18e1f9ac4	fmov s11,0x3f800000
18e1f9ac8	fcmp s11,s1
18e1f9acc	fccmp s12,s0,#0x0,eq
18e1f9ad0	b.eq 0x18e1f9afc
18e1f9ad4	cbz w1,0x18e1f9b04
18e1f9ad8	stp s0,s1,[x29, #-0xc0]
18e1f9adc	ldr x0,[sp, #0x130]
18e1f9ae0	stur s0,[x29, #-0xb8]
18e1f9ae4	sub x2,x29,#0xc0
18e1f9ae8	bl 0x190119d20
18e1f9aec	ldp q29,q28,[sp, #0x110]
18e1f9af0	mov w13,#0x40
18e1f9af4	mov w1,#0x0
18e1f9af8	b 0x18e1f9b04
18e1f9afc	mov v11.16B,v1.16B
18e1f9b00	mov v12.16B,v0.16B
18e1f9b04	cmp w25,#0x1
18e1f9b08	csinc w8,w25,wzr,gt
18e1f9b0c	add w1,w1,w8
18e1f9b10	add w28,w8,w28
18e1f9b14	cmp w28,w20
18e1f9b18	mov v0.16B,v12.16B
18e1f9b1c	mov v1.16B,v11.16B
18e1f9b20	b.ge 0x18e1f9b34
18e1f9b24	b 0x18e1f9610
18e1f9b28	mov w1,#0x0
18e1f9b2c	fmov s11,0xbf800000
18e1f9b30	fmov s12,0xbf800000
18e1f9b34	stp s12,s11,[x29, #-0xc0]
18e1f9b38	ldr x0,[sp, #0x130]
18e1f9b3c	stur s12,[x29, #-0xb8]
18e1f9b40	sub x2,x29,#0xc0
18e1f9b44	bl 0x190119d20
18e1f9b48	add w22,w22,#0x1
18e1f9b4c	ldr w8,[sp, #0x2c]
18e1f9b50	cmp w22,w8
18e1f9b54	b.ne 0x18e1f95d0
18e1f9b58	ldr x19,[sp, #0x78]
18e1f9b5c	ldr x0,[x19, #0x64f8]
18e1f9b60	ldr x1,[sp, #0x130]
18e1f9b64	bl 0x190119d30
18e1f9b68	mov x20,x0
18e1f9b6c	ldr x0,[x19, #0x64f8]
18e1f9b70	mov x1,x20
18e1f9b74	bl 0x19011a1d0
18e1f9b78	cbz x20,0x18e1f9b88
18e1f9b7c	ldr x0,[x19, #0x64f8]
18e1f9b80	mov x1,x20
18e1f9b84	bl 0x190119d50
18e1f9b88	ldr x0,[sp, #0x130]
18e1f9b8c	bl 0x190119d10
18e1f9b90	ldr x27,[sp]
18e1f9b94	ldr x0,[sp, #0x168]
18e1f9b98	cbz x0,0x18e1f9ba0
18e1f9b9c	bl 0x18e2156f4
18e1f9ba0	ldr x0,[sp, #0x158]
18e1f9ba4	cbz x0,0x18e1f9bac
18e1f9ba8	bl 0x18e2156f4
18e1f9bac	cbz x27,0x18e1f9bb4
18e1f9bb0	strb wzr,[x27, #0x1d1]
18e1f9bb4	ldur x8,[x29, #-0xa8]
18e1f9bb8	adrp x9,0x1e01cb000
18e1f9bbc	ldr x9,[x9, #0xd68]
18e1f9bc0	ldr x9,[x9]
18e1f9bc4	cmp x9,x8
18e1f9bc8	b.ne 0x18e1fa10c
18e1f9bcc	add sp,sp,#0x950
18e1f9bd0	ldp x29,x30,[sp, #0x90]
18e1f9bd4	ldp x20,x19,[sp, #0x80]
18e1f9bd8	ldp x22,x21,[sp, #0x70]
18e1f9bdc	ldp x24,x23,[sp, #0x60]
18e1f9be0	ldp x26,x25,[sp, #0x50]
18e1f9be4	ldp x28,x27,[sp, #0x40]
18e1f9be8	ldp d9,d8,[sp, #0x30]
18e1f9bec	ldp d11,d10,[sp, #0x20]
18e1f9bf0	ldp d13,d12,[sp, #0x10]
18e1f9bf4	ldp d15,d14,[sp], #0xa0
18e1f9bf8	retab
18e1f9bfc	adrp x0,0x18e28b000
18e1f9c00	add x0,x0,#0x2ac
18e1f9c04	adrp x1,0x18e28b000
18e1f9c08	add x1,x1,#0x2c7
18e1f9c0c	adrp x3,0x18e28b000
18e1f9c10	add x3,x3,#0x2dc
18e1f9c14	mov w2,#0x182
18e1f9c18	bl 0x190107d30
18e1f9c1c	ldr w8,[sp, #0x148]
18e1f9c20	mov w9,v5.S[0x2]
18e1f9c24	cmp w8,w9
18e1f9c28	b.ne 0x18e1f9c68
18e1f9c2c	ldr w10,[sp, #0x14c]
18e1f9c30	mov w11,v5.S[0x3]
18e1f9c34	cmp w10,w11
18e1f9c38	b.ne 0x18e1f9c70
18e1f9c3c	ldr x8,[sp, #0x158]
18e1f9c40	ldr q0,[sp, #0x150]
18e1f9c44	cbz x8,0x18e1f9c54
18e1f9c48	add x8,x8,#0x8
18e1f9c4c	mov w9,#0x1
18e1f9c50	ldadd x9,x8,[x8]
18e1f9c54	ldr x0,[sp, #0x168]
18e1f9c58	str q0,[sp, #0x160]
18e1f9c5c	ldr x3,[sp, #0x78]
18e1f9c60	cbnz x0,0x18e1f6694
18e1f9c64	b 0x18e1f6984
18e1f9c68	mov w11,v5.S[0x3]
18e1f9c6c	ldr w10,[sp, #0x14c]
18e1f9c70	ldr x12,[sp, #0x150]
18e1f9c74	sxtw x11,w11
18e1f9c78	stp x12,x11,[sp, #0x1a0]
18e1f9c7c	sxtw x9,w9
18e1f9c80	stp x9,x9,[sp, #0x1b0]
18e1f9c84	mul w8,w10,w8
18e1f9c88	sxtw x1,w8
18e1f9c8c	sub x0,x29,#0xc0
18e1f9c90	bl 0x18e215758
18e1f9c94	ldur x8,[x29, #-0xc0]
18e1f9c98	ldrsw x9,[sp, #0x14c]
18e1f9c9c	ldrsw x10,[sp, #0x148]
18e1f9ca0	stp x8,x9,[x29, #-0xe0]
18e1f9ca4	stp x10,x10,[x29, #-0xd0]
18e1f9ca8	add x0,sp,#0x1a0
18e1f9cac	sub x1,x29,#0xe0
18e1f9cb0	mov x2,#0x0
18e1f9cb4	mov w3,#0x0
18e1f9cb8	bl 0x1901189e0
18e1f9cbc	cbz x0,0x18e1f9d04
18e1f9cc0	mov x20,x0
18e1f9cc4	adrp x8,0x1eb68e000
18e1f9cc8	ldr x8,[x8, #0x248]
18e1f9ccc	cmn x8,#0x1
18e1f9cd0	b.ne 0x18e1fa110
18e1f9cd4	adrp x8,0x1eb68e000
18e1f9cd8	ldr x21,[x8, #0x250]
18e1f9cdc	mov x0,x21
18e1f9ce0	mov w1,#0x10
18e1f9ce4	bl 0x1900f60c0
18e1f9ce8	cbnz w0,0x18e1f9fc0
18e1f9cec	ldp x1,x2,[sp, #0x140]
18e1f9cf0	add x0,sp,#0x140
18e1f9cf4	bl 0x18e1fa814
18e1f9cf8	ldur x0,[x29, #-0xb8]
18e1f9cfc	cbnz x0,0x18e1f6694
18e1f9d00	b 0x18e1f6980
18e1f9d04	ldur q0,[x29, #-0xc0]
18e1f9d08	ldr x0,[sp, #0x168]
18e1f9d0c	str q0,[sp, #0x160]
18e1f9d10	cbnz x0,0x18e1f6694
18e1f9d14	b 0x18e1f6980
18e1f9d18	adrp x28,0x1ed9f8000
18e1f9d1c	ldr x22,[sp, #0x90]
18e1f9d20	cbnz w25,0x18e1f4ffc
18e1f9d24	adrp x8,0x1eb68e000
18e1f9d28	ldr x8,[x8, #0x248]
18e1f9d2c	cmn x8,#0x1
18e1f9d30	b.ne 0x18e1fa128
18e1f9d34	adrp x8,0x1eb68e000
18e1f9d38	ldr x21,[x8, #0x250]
18e1f9d3c	mov x0,x21
18e1f9d40	mov w1,#0x0
18e1f9d44	bl 0x1900f60c0
18e1f9d48	ldr x9,[sp, #0x78]
18e1f9d4c	cbz w0,0x18e1f4ffc
18e1f9d50	ldr w8,[x9, #0x18]
18e1f9d54	adrp x9,0x18e25d000
18e1f9d58	ldr d0,[x9, #0xa20]
18e1f9d5c	str s0,[sp, #0x200]
18e1f9d60	str w8,[sp, #0x204]
18e1f9d64	adrp x0,0x18de24000
18e1f9d68	add x0,x0,#0x0
18e1f9d6c	adrp x3,0x18e2a7000
18e1f9d70	add x3,x3,#0x5ae
18e1f9d74	add x4,sp,#0x200
18e1f9d78	mov x1,x21
18e1f9d7c	mov w2,#0x0
18e1f9d80	mov w5,#0x8
18e1f9d84	bl 0x1900f5b70
18e1f9d88	ldr x9,[sp, #0x78]
18e1f9d8c	b 0x18e1f4ffc
18e1f9d90	adrp x0,0x1eb690000
18e1f9d94	add x0,x0,#0x9b8
18e1f9d98	adrp x1,0x1e2cf7000
18e1f9d9c	add x1,x1,#0x1e8
18e1f9da0	bl 0x190108470
18e1f9da4	ldr x9,[sp, #0x78]
18e1f9da8	b 0x18e1f502c
18e1f9dac	adrp x19,0x1eb68e000
18e1f9db0	ldr x8,[x19, #0x248]
18e1f9db4	cmn x8,#0x1
18e1f9db8	b.ne 0x18e1fa140
18e1f9dbc	adrp x25,0x1eb68e000
18e1f9dc0	ldr x20,[x25, #0x250]
18e1f9dc4	mov x0,x20
18e1f9dc8	mov w1,#0x0
18e1f9dcc	bl 0x1900f60c0
18e1f9dd0	cbz w0,0x18e1f9e88
18e1f9dd4	ldr x8,[sp, #0x78]
18e1f9dd8	ldr w8,[x8, #0x18]
18e1f9ddc	adrp x9,0x18e274000
18e1f9de0	add x9,x9,#0xeb6
18e1f9de4	adrp x10,0x18e262000
18e1f9de8	add x10,x10,#0x34a
18e1f9dec	ldr x11,[sp, #0xf8]
18e1f9df0	cmp x11,#0x1
18e1f9df4	csel x9,x10,x9,eq
18e1f9df8	fcvt d0,s8
18e1f9dfc	adrp x10,0x18e25e000
18e1f9e00	ldr d1,[x10, #0x738]
18e1f9e04	str s1,[sp, #0x1a0]
18e1f9e08	str w8,[sp, #0x1a4]
18e1f9e0c	mov w8,#0x400
18e1f9e10	strh w8,[sp, #0x1a8]
18e1f9e14	add x10,sp,#0xab
18e1f9e18	stur w11,[x10, #0xff]
18e1f9e1c	mov w10,#0x820
18e1f9e20	strh w10,[sp, #0x1ae]
18e1f9e24	str x9,[sp, #0x1b0]
18e1f9e28	strh w8,[sp, #0x1b8]
18e1f9e2c	add x10,sp,#0x1a0
18e1f9e30	ldr q1,[sp, #0x120]
18e1f9e34	stur s1,[x10, #0x1a]
18e1f9e38	strh w8,[sp, #0x1be]
18e1f9e3c	dup s1,v1.S[0x1]
18e1f9e40	str s1,[sp, #0x1c0]
18e1f9e44	strh w8,[sp, #0x1c4]
18e1f9e48	ldr w9,[sp, #0x30]
18e1f9e4c	stur w9,[x10, #0x26]
18e1f9e50	strh w8,[sp, #0x1ca]
18e1f9e54	str w24,[sp, #0x1cc]
18e1f9e58	mov w8,#0x800
18e1f9e5c	strh w8,[sp, #0x1d0]
18e1f9e60	stur d0,[x10, #0x32]
18e1f9e64	adrp x0,0x18de24000
18e1f9e68	add x0,x0,#0x0
18e1f9e6c	adrp x3,0x18e2a7000
18e1f9e70	add x3,x3,#0x6ab
18e1f9e74	add x4,sp,#0x1a0
18e1f9e78	mov x1,x20
18e1f9e7c	mov w2,#0x0
18e1f9e80	mov w5,#0x3a
18e1f9e84	bl 0x1900f5b70
18e1f9e88	ldr x0,[sp, #0x78]
18e1f9e8c	ldr x8,[sp, #0xf8]
18e1f9e90	cbz x8,0x18e1f69c8
18e1f9e94	mov x26,#0x0
18e1f9e98	add x27,sp,#0x200
18e1f9e9c	ldr x8,[x19, #0x248]
18e1f9ea0	adrp x9,0x18e25e000
18e1f9ea4	ldr d0,[x9, #0x268]
18e1f9ea8	str q0,[sp, #0x110]
18e1f9eac	mov w28,#0x800
18e1f9eb0	mov w23,#0x400
18e1f9eb4	adrp x20,0x18de24000
18e1f9eb8	add x20,x20,#0x0
18e1f9ebc	adrp x21,0x18e2a7000
18e1f9ec0	add x21,x21,#0x6f1
18e1f9ec4	cmn x8,#0x1
18e1f9ec8	b.ne 0x18e1f9fa8
18e1f9ecc	ldr x22,[x25, #0x250]
18e1f9ed0	mov x0,x22
18e1f9ed4	mov w1,#0x0
18e1f9ed8	bl 0x1900f60c0
18e1f9edc	cbz w0,0x18e1f9f8c
18e1f9ee0	lsl x8,x26,#0x7
18e1f9ee4	sub x8,x8,x26, LSL #0x4
18e1f9ee8	add x9,x27,x8
18e1f9eec	ldp d0,d1,[x9, #0x20]
18e1f9ef0	fcvt d2,s0
18e1f9ef4	dup s0,v0.S[0x1]
18e1f9ef8	fcvt d0,s0
18e1f9efc	fcvt d3,s1
18e1f9f00	dup s1,v1.S[0x1]
18e1f9f04	fcvt d1,s1
18e1f9f08	ldr s4,[x9, #0x30]
18e1f9f0c	fcvt d4,s4
18e1f9f10	ldr s5,[x9, #0x44]
18e1f9f14	fcvt d5,s5
18e1f9f18	ldrb w8,[x9, #0x6d]
18e1f9f1c	ldr q6,[sp, #0x110]
18e1f9f20	str s6,[sp, #0x1a0]
18e1f9f24	str w26,[sp, #0x1a4]
18e1f9f28	strh w28,[sp, #0x1a8]
18e1f9f2c	add x9,sp,#0xab
18e1f9f30	stur d2,[x9, #0xff]
18e1f9f34	strh w28,[sp, #0x1b2]
18e1f9f38	add x9,sp,#0x1a0
18e1f9f3c	stur d0,[x9, #0x14]
18e1f9f40	strh w28,[sp, #0x1bc]
18e1f9f44	stur d3,[x9, #0x1e]
18e1f9f48	strh w28,[sp, #0x1c6]
18e1f9f4c	str d1,[sp, #0x1c8]
18e1f9f50	strh w28,[sp, #0x1d0]
18e1f9f54	stur d4,[x9, #0x32]
18e1f9f58	strh w28,[sp, #0x1da]
18e1f9f5c	stur d5,[x9, #0x3c]
18e1f9f60	strh w23,[sp, #0x1e4]
18e1f9f64	stur w8,[x9, #0x46]
18e1f9f68	add x4,sp,#0x1a0
18e1f9f6c	mov x0,x20
18e1f9f70	mov x1,x22
18e1f9f74	mov w2,#0x0
18e1f9f78	mov x3,x21
18e1f9f7c	mov w5,#0x4a
18e1f9f80	bl 0x1900f5b70
18e1f9f84	ldr x8,[x19, #0x248]
18e1f9f88	b 0x18e1f9f90
18e1f9f8c	mov x8,#-0x1
18e1f9f90	ldr x0,[sp, #0x78]
18e1f9f94	ldr x9,[sp, #0xf8]
18e1f9f98	add x26,x26,#0x1
18e1f9f9c	cmp x9,x26
18e1f9fa0	b.ne 0x18e1f9ec4
18e1f9fa4	b 0x18e1f69c8
18e1f9fa8	adrp x0,0x1eb68e000
18e1f9fac	add x0,x0,#0x248
18e1f9fb0	adrp x1,0x1e2d01000
18e1f9fb4	add x1,x1,#0x418
18e1f9fb8	bl 0x190108470
18e1f9fbc	b 0x18e1f9ecc
18e1f9fc0	adrp x8,0x18e25d000
18e1f9fc4	ldr d0,[x8, #0xb90]
18e1f9fc8	str s0,[sp, #0x130]
18e1f9fcc	add x8,sp,#0x35
18e1f9fd0	stur x20,[x8, #0xff]
18e1f9fd4	adrp x0,0x18de24000
18e1f9fd8	add x0,x0,#0x0
18e1f9fdc	adrp x3,0x18e2a7000
18e1f9fe0	add x3,x3,#0x4ba
18e1f9fe4	add x4,sp,#0x130
18e1f9fe8	mov x1,x21
18e1f9fec	mov w2,#0x10
18e1f9ff0	mov w5,#0xc
18e1f9ff4	bl 0x1900f5b50
18e1f9ff8	b 0x18e1f9cec
18e1f9ffc	adrp x0,0x1eb68e000
18e1fa000	add x0,x0,#0x248
18e1fa004	adrp x1,0x1e2d01000
18e1fa008	add x1,x1,#0x418
18e1fa00c	bl 0x190108470
18e1fa010	b 0x18e1f5a48
18e1fa014	adrp x0,0x1eb690000
18e1fa018	add x0,x0,#0xbf8
18e1fa01c	adrp x1,0x1e2cf7000
18e1fa020	add x1,x1,#0x6e8
18e1fa024	str q1,[sp, #0x110]
18e1fa028	bl 0x190108470
18e1fa02c	ldr q1,[sp, #0x110]
18e1fa030	b 0x18e1f5e00
18e1fa034	ldr b0,[x8, #0x26]
18e1fa038	ucvtf s0,s0
18e1fa03c	fcvt d0,s0
18e1fa040	ldr q1,[sp, #0xe0]
18e1fa044	fmul v0.2D,v1.2D,v0.D[0x0]
18e1fa048	ldr d1,[x23, #0x10]
18e1fa04c	uxtl v1.2D,v1.2S
18e1fa050	ucvtf v1.2D,v1.2D
18e1fa054	fcmgt v2.2D,v1.2D,v0.2D
18e1fa058	bif v0.16B,v1.16B,v2.16B
18e1fa05c	stp xzr,xzr,[sp, #0x1d8]
18e1fa060	add x8,sp,#0x1a0
18e1fa064	stur q0,[x8, #0x48]
18e1fa068	strb w20,[sp, #0x1f8]
18e1fa06c	ldr x21,[x23, #0x98]
18e1fa070	b 0x18e1f60d4
18e1fa074	adrp x0,0x1ed9f8000
18e1fa078	add x0,x0,#0x378
18e1fa07c	adrp x16,0x18de41000
18e1fa080	add x16,x16,#0xed4
18e1fa084	paciza x16
18e1fa088	mov x2,x16
18e1fa08c	mov x1,#0x0
18e1fa090	bl 0x19010b900
18e1fa094	b 0x18e1f5f58
18e1fa098	adrp x0,0x1eb68e000
18e1fa09c	add x0,x0,#0x248
18e1fa0a0	adrp x1,0x1e2d01000
18e1fa0a4	add x1,x1,#0x418
18e1fa0a8	bl 0x190108470
18e1fa0ac	b 0x18e1f5100
18e1fa0b0	adrp x8,0x18e25f000
18e1fa0b4	ldr q1,[x8, #0xa90]
18e1fa0b8	mov w19,#0x1
18e1fa0bc	fmov s0,0x3f400000
18e1fa0c0	b 0x18e1f6aa8
18e1fa0c4	adrp x0,0x1eb68e000
18e1fa0c8	add x0,x0,#0x248
18e1fa0cc	adrp x1,0x1e2d01000
18e1fa0d0	add x1,x1,#0x418
18e1fa0d4	bl 0x190108470
18e1fa0d8	b 0x18e1f5240
18e1fa0dc	adrp x0,0x1eb68e000
18e1fa0e0	add x0,x0,#0x248
18e1fa0e4	adrp x1,0x1e2d01000
18e1fa0e8	add x1,x1,#0x418
18e1fa0ec	bl 0x190108470
18e1fa0f0	b 0x18e1f67e8
18e1fa0f4	adrp x0,0x1eb68e000
18e1fa0f8	add x0,x0,#0x248
18e1fa0fc	adrp x1,0x1e2d01000
18e1fa100	add x1,x1,#0x418
18e1fa104	bl 0x190108470
18e1fa108	b 0x18e1f68ec
18e1fa10c	bl 0x1900f5ac0
18e1fa110	adrp x0,0x1eb68e000
18e1fa114	add x0,x0,#0x248
18e1fa118	adrp x1,0x1e2d01000
18e1fa11c	add x1,x1,#0x418
18e1fa120	bl 0x190108470
18e1fa124	b 0x18e1f9cd4
18e1fa128	adrp x0,0x1eb68e000
18e1fa12c	add x0,x0,#0x248
18e1fa130	adrp x1,0x1e2d01000
18e1fa134	add x1,x1,#0x418
18e1fa138	bl 0x190108470
18e1fa13c	b 0x18e1f9d34
18e1fa140	adrp x0,0x1eb68e000
18e1fa144	add x0,x0,#0x248
18e1fa148	adrp x1,0x1e2d01000
18e1fa14c	add x1,x1,#0x418
18e1fa150	bl 0x190108470
18e1fa154	b 0x18e1f9dbc
