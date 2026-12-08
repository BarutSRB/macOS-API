18b0df270	pacibsp
18b0df274	sub sp,sp,#0x80
18b0df278	stp d15,d14,[sp, #0x20]
18b0df27c	stp d13,d12,[sp, #0x30]
18b0df280	stp d11,d10,[sp, #0x40]
18b0df284	stp d9,d8,[sp, #0x50]
18b0df288	stp x20,x19,[sp, #0x60]
18b0df28c	stp x29,x30,[sp, #0x70]
18b0df290	add x29,sp,#0x70
18b0df294	mov x19,x0
18b0df298	ldp x20,x0,[x0, #0x20]
18b0df29c	bl 0x19004a410
18b0df2a0	cmp x20,x0
18b0df2a4	b.eq 0x18b0df2e8
18b0df2a8	adrp x8,0x1eb4d3000
18b0df2ac	add x8,x8,#0x773
18b0df2b0	ldarb w8,[x8]
18b0df2b4	cmp w8,#0x2
18b0df2b8	b.eq 0x18b0df2d8
18b0df2bc	cbz w8,0x18b0df52c
18b0df2c0	ldr x20,[x19, #0x20]
18b0df2c4	ldr x0,[x19, #0x30]
18b0df2c8	bl 0x19004a430
18b0df2cc	bl 0x19008d750
18b0df2d0	cmp x20,x0
18b0df2d4	b.eq 0x18b0df4e4
18b0df2d8	ldp x2,x0,[x19, #0x20]
18b0df2dc	bl 0x1900758b0
18b0df2e0	ldr x0,[x19, #0x28]
18b0df2e4	bl 0x190030420
18b0df2e8	ldr x0,[x19, #0x28]
18b0df2ec	ldp d2,d3,[x19, #0x38]
18b0df2f0	movi v0.2D,#0x0
18b0df2f4	movi v1.2D,#0x0
18b0df2f8	bl 0x1900548f0
18b0df2fc	mov v8.16B,v2.16B
18b0df300	mov v9.16B,v3.16B
18b0df304	ldr x0,[x19, #0x28]
18b0df308	bl 0x190054710
18b0df30c	mov v11.16B,v0.16B
18b0df310	mov v10.16B,v1.16B
18b0df314	ldr x0,[x19, #0x28]
18b0df318	bl 0x190054710
18b0df31c	fsub d0,d8,d2
18b0df320	str q0,[sp]
18b0df324	ldr x0,[x19, #0x28]
18b0df328	bl 0x190054710
18b0df32c	fsub d0,d9,d3
18b0df330	str q0,[sp, #0x10]
18b0df334	ldr x0,[x19, #0x28]
18b0df338	bl 0x19004a410
18b0df33c	ldp q0,q1,[sp]
18b0df340	bl 0x19004b0c0
18b0df344	fmov d2,0x3fe0000000000000
18b0df348	fmul d0,d0,d2
18b0df34c	frintm d12,d0
18b0df350	fmul d0,d1,d2
18b0df354	frintm d13,d0
18b0df358	ldr x0,[x19, #0x28]
18b0df35c	bl 0x19004a410
18b0df360	mov v0.16B,v12.16B
18b0df364	mov v1.16B,v13.16B
18b0df368	bl 0x19004b0a0
18b0df36c	ldp q3,q4,[sp]
18b0df370	movi v2.2D,#-0x1
18b0df374	fneg v2.2D,v2.2D
18b0df378	bif v0.16B,v3.16B,v2.16B
18b0df37c	bif v1.16B,v4.16B,v2.16B
18b0df380	ldr x0,[x19, #0x30]
18b0df384	adrp x8,0x1eb4ae000
18b0df388	ldrsw x8,[x8, #0x698]
18b0df38c	add x8,x0,x8
18b0df390	ldr x8,[x8]
18b0df394	cmp x8,#0x1
18b0df398	b.gt 0x18b0df3ac
18b0df39c	cbz x8,0x18b0df3cc
18b0df3a0	cmp x8,#0x1
18b0df3a4	b.eq 0x18b0df3c4
18b0df3a8	b 0x18b0df3dc
18b0df3ac	cmp x8,#0x2
18b0df3b0	b.eq 0x18b0df3d4
18b0df3b4	cmp x8,#0x3
18b0df3b8	b.ne 0x18b0df3dc
18b0df3bc	mov v2.16B,v4.16B
18b0df3c0	fsub d10,d10,d2
18b0df3c4	fsub d11,d11,d0
18b0df3c8	b 0x18b0df3dc
18b0df3cc	fsub d10,d10,d1
18b0df3d0	b 0x18b0df3dc
18b0df3d4	fsub d10,d10,d1
18b0df3d8	fsub d11,d11,d3
18b0df3dc	frinta d0,d11
18b0df3e0	fabd d1,d11,d0
18b0df3e4	frintm d2,d11
18b0df3e8	fmov d3,0x3fc0000000000000
18b0df3ec	fcmp d1,d3
18b0df3f0	fcsel d14,d0,d2,mi
18b0df3f4	frinta d0,d10
18b0df3f8	fabd d1,d10,d0
18b0df3fc	frintm d2,d10
18b0df400	fcmp d1,d3
18b0df404	fcsel d15,d0,d2,mi
18b0df408	ldp d0,d1,[x19, #0x38]
18b0df40c	bl 0x19002c5c0
18b0df410	ldr x0,[x19, #0x28]
18b0df414	bl 0x190054710
18b0df418	mov v10.16B,v0.16B
18b0df41c	mov v11.16B,v1.16B
18b0df420	mov v12.16B,v2.16B
18b0df424	mov v13.16B,v3.16B
18b0df428	mov v0.16B,v14.16B
18b0df42c	mov v1.16B,v15.16B
18b0df430	mov v2.16B,v8.16B
18b0df434	mov v3.16B,v9.16B
18b0df438	mov v4.16B,v10.16B
18b0df43c	mov v5.16B,v11.16B
18b0df440	mov v6.16B,v12.16B
18b0df444	mov v7.16B,v13.16B
18b0df448	bl 0x190104e10
18b0df44c	tbnz w0,#0x0,0x18b0df4c4
18b0df450	ldr x0,[x19, #0x28]
18b0df454	mov v0.16B,v14.16B
18b0df458	mov v1.16B,v15.16B
18b0df45c	mov v2.16B,v8.16B
18b0df460	mov v3.16B,v9.16B
18b0df464	mov w2,#0x0
18b0df468	bl 0x190077ef0
18b0df46c	ldr x0,[x19, #0x30]
18b0df470	adrp x8,0x1eb4ae000
18b0df474	ldrsw x8,[x8, #0x69c]
18b0df478	add x8,x0,x8
18b0df47c	ldr x8,[x8]
18b0df480	cbz x8,0x18b0df4c4
18b0df484	mov v0.16B,v10.16B
18b0df488	mov v1.16B,v11.16B
18b0df48c	mov v2.16B,v12.16B
18b0df490	mov v3.16B,v13.16B
18b0df494	ldp x29,x30,[sp, #0x70]
18b0df498	ldp x20,x19,[sp, #0x60]
18b0df49c	ldp d9,d8,[sp, #0x50]
18b0df4a0	ldp d11,d10,[sp, #0x40]
18b0df4a4	ldp d13,d12,[sp, #0x30]
18b0df4a8	ldp d15,d14,[sp, #0x20]
18b0df4ac	add sp,sp,#0x80
18b0df4b0	autibsp
18b0df4b4	eor x16,x30,x30, LSL #0x1
18b0df4b8	tbz x16,#0x3e,0x18b0df4c0
18b0df4bc	brk #0xc471
18b0df4c0	b 0x18a67f138
18b0df4c4	ldp x29,x30,[sp, #0x70]
18b0df4c8	ldp x20,x19,[sp, #0x60]
18b0df4cc	ldp d9,d8,[sp, #0x50]
18b0df4d0	ldp d11,d10,[sp, #0x40]
18b0df4d4	ldp d13,d12,[sp, #0x30]
18b0df4d8	ldp d15,d14,[sp, #0x20]
18b0df4dc	add sp,sp,#0x80
18b0df4e0	retab
18b0df4e4	ldp x20,x0,[x19, #0x28]
18b0df4e8	bl 0x19004a430
18b0df4ec	mov x2,x0
18b0df4f0	mov x0,x20
18b0df4f4	bl 0x1900758c0
18b0df4f8	ldr x0,[x19, #0x28]
18b0df4fc	ldp x29,x30,[sp, #0x70]
18b0df500	ldp x20,x19,[sp, #0x60]
18b0df504	ldp d9,d8,[sp, #0x50]
18b0df508	ldp d11,d10,[sp, #0x40]
18b0df50c	ldp d13,d12,[sp, #0x30]
18b0df510	ldp d15,d14,[sp, #0x20]
18b0df514	add sp,sp,#0x80
18b0df518	autibsp
18b0df51c	eor x16,x30,x30, LSL #0x1
18b0df520	tbz x16,#0x3e,0x18b0df528
18b0df524	brk #0xc471
18b0df528	b 0x190030420
18b0df52c	adrp x0,0x1e28d2000
18b0df530	add x0,x0,#0x200
18b0df534	adrp x2,0x1eb4d3000
18b0df538	add x2,x2,#0x773
18b0df53c	adrp x16,0x18a4a6000
18b0df540	add x16,x16,#0x7ec
18b0df544	paciza x16
18b0df548	mov x3,x16
18b0df54c	mov w1,#0x1
18b0df550	bl 0x18a3d2c00
18b0df554	cbnz w0,0x18b0df2c0
18b0df558	b 0x18b0df2d8
