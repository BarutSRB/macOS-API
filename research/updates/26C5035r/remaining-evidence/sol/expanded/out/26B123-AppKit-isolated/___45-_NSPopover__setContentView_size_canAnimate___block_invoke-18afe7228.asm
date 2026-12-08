18afe7228	pacibsp
18afe722c	stp d15,d14,[sp, #-0x60]!
18afe7230	stp d13,d12,[sp, #0x10]
18afe7234	stp d11,d10,[sp, #0x20]
18afe7238	stp d9,d8,[sp, #0x30]
18afe723c	stp x20,x19,[sp, #0x40]
18afe7240	stp x29,x30,[sp, #0x50]
18afe7244	add x29,sp,#0x50
18afe7248	mov x19,x0
18afe724c	ldp x20,x0,[x0, #0x20]
18afe7250	bl 0x19004a1a0
18afe7254	cmp x20,x0
18afe7258	b.eq 0x18afe729c
18afe725c	adrp x8,0x1eb442000
18afe7260	add x8,x8,#0x4e3
18afe7264	ldarb w8,[x8]
18afe7268	cmp w8,#0x2
18afe726c	b.eq 0x18afe728c
18afe7270	cbz w8,0x18afe74b8
18afe7274	ldr x20,[x19, #0x20]
18afe7278	ldr x0,[x19, #0x30]
18afe727c	bl 0x19004a1c0
18afe7280	bl 0x19008d340
18afe7284	cmp x20,x0
18afe7288	b.eq 0x18afe7474
18afe728c	ldp x2,x0,[x19, #0x20]
18afe7290	bl 0x190075590
18afe7294	ldr x0,[x19, #0x28]
18afe7298	bl 0x1900302a0
18afe729c	ldr x0,[x19, #0x28]
18afe72a0	ldp d2,d3,[x19, #0x38]
18afe72a4	movi v0.2D,#0x0
18afe72a8	movi v1.2D,#0x0
18afe72ac	bl 0x190054630
18afe72b0	mov v8.16B,v2.16B
18afe72b4	mov v9.16B,v3.16B
18afe72b8	ldr x0,[x19, #0x28]
18afe72bc	bl 0x190054450
18afe72c0	mov v11.16B,v0.16B
18afe72c4	mov v10.16B,v1.16B
18afe72c8	ldr x0,[x19, #0x28]
18afe72cc	bl 0x190054450
18afe72d0	fsub d12,d8,d2
18afe72d4	ldr x0,[x19, #0x28]
18afe72d8	bl 0x190054450
18afe72dc	fsub d13,d9,d3
18afe72e0	ldr x0,[x19, #0x28]
18afe72e4	bl 0x19004a1a0
18afe72e8	mov v0.16B,v12.16B
18afe72ec	mov v1.16B,v13.16B
18afe72f0	bl 0x19004ae40
18afe72f4	fmov d2,0x3fe0000000000000
18afe72f8	fmul d0,d0,d2
18afe72fc	frintm d14,d0
18afe7300	fmul d0,d1,d2
18afe7304	frintm d15,d0
18afe7308	ldr x0,[x19, #0x28]
18afe730c	bl 0x19004a1a0
18afe7310	mov v0.16B,v14.16B
18afe7314	mov v1.16B,v15.16B
18afe7318	bl 0x19004ae20
18afe731c	adrp x8,0x1eb41c000
18afe7320	ldrsw x8,[x8, #0xbd4]
18afe7324	ldr x0,[x19, #0x30]
18afe7328	add x8,x0,x8
18afe732c	ldr x8,[x8]
18afe7330	cmp x8,#0x1
18afe7334	b.gt 0x18afe7348
18afe7338	cbz x8,0x18afe7364
18afe733c	cmp x8,#0x1
18afe7340	b.eq 0x18afe735c
18afe7344	b 0x18afe7374
18afe7348	cmp x8,#0x2
18afe734c	b.eq 0x18afe736c
18afe7350	cmp x8,#0x3
18afe7354	b.ne 0x18afe7374
18afe7358	fsub d10,d10,d13
18afe735c	fsub d11,d11,d0
18afe7360	b 0x18afe7374
18afe7364	fsub d10,d10,d1
18afe7368	b 0x18afe7374
18afe736c	fsub d10,d10,d1
18afe7370	fsub d11,d11,d12
18afe7374	frinta d0,d11
18afe7378	fabd d1,d11,d0
18afe737c	frintm d2,d11
18afe7380	fmov d3,0x3fc0000000000000
18afe7384	fcmp d1,d3
18afe7388	fcsel d14,d0,d2,mi
18afe738c	frinta d0,d10
18afe7390	fabd d1,d10,d0
18afe7394	frintm d2,d10
18afe7398	fcmp d1,d3
18afe739c	fcsel d15,d0,d2,mi
18afe73a0	ldp d0,d1,[x19, #0x38]
18afe73a4	bl 0x19002c480
18afe73a8	ldr x0,[x19, #0x28]
18afe73ac	bl 0x190054450
18afe73b0	mov v10.16B,v0.16B
18afe73b4	mov v11.16B,v1.16B
18afe73b8	mov v12.16B,v2.16B
18afe73bc	mov v13.16B,v3.16B
18afe73c0	mov v0.16B,v14.16B
18afe73c4	mov v1.16B,v15.16B
18afe73c8	mov v2.16B,v8.16B
18afe73cc	mov v3.16B,v9.16B
18afe73d0	mov v4.16B,v10.16B
18afe73d4	mov v5.16B,v11.16B
18afe73d8	mov v6.16B,v12.16B
18afe73dc	mov v7.16B,v13.16B
18afe73e0	bl 0x190108de0
18afe73e4	tbnz w0,#0x0,0x18afe7458
18afe73e8	ldr x0,[x19, #0x28]
18afe73ec	mov v0.16B,v14.16B
18afe73f0	mov v1.16B,v15.16B
18afe73f4	mov v2.16B,v8.16B
18afe73f8	mov v3.16B,v9.16B
18afe73fc	mov w2,#0x0
18afe7400	bl 0x190077bb0
18afe7404	ldr x0,[x19, #0x30]
18afe7408	adrp x8,0x1eb41c000
18afe740c	ldrsw x8,[x8, #0xbd8]
18afe7410	add x8,x0,x8
18afe7414	ldr x8,[x8]
18afe7418	cbz x8,0x18afe7458
18afe741c	mov v0.16B,v10.16B
18afe7420	mov v1.16B,v11.16B
18afe7424	mov v2.16B,v12.16B
18afe7428	mov v3.16B,v13.16B
18afe742c	ldp x29,x30,[sp, #0x50]
18afe7430	ldp x20,x19,[sp, #0x40]
18afe7434	ldp d9,d8,[sp, #0x30]
18afe7438	ldp d11,d10,[sp, #0x20]
18afe743c	ldp d13,d12,[sp, #0x10]
18afe7440	ldp d15,d14,[sp], #0x60
18afe7444	autibsp
18afe7448	eor x16,x30,x30, LSL #0x1
18afe744c	tbz x16,#0x3e,0x18afe7454
18afe7450	brk #0xc471
18afe7454	b 0x18a673f44
18afe7458	ldp x29,x30,[sp, #0x50]
18afe745c	ldp x20,x19,[sp, #0x40]
18afe7460	ldp d9,d8,[sp, #0x30]
18afe7464	ldp d11,d10,[sp, #0x20]
18afe7468	ldp d13,d12,[sp, #0x10]
18afe746c	ldp d15,d14,[sp], #0x60
18afe7470	retab
18afe7474	ldp x20,x0,[x19, #0x28]
18afe7478	bl 0x19004a1c0
18afe747c	mov x2,x0
18afe7480	mov x0,x20
18afe7484	bl 0x1900755a0
18afe7488	ldr x0,[x19, #0x28]
18afe748c	ldp x29,x30,[sp, #0x50]
18afe7490	ldp x20,x19,[sp, #0x40]
18afe7494	ldp d9,d8,[sp, #0x30]
18afe7498	ldp d11,d10,[sp, #0x20]
18afe749c	ldp d13,d12,[sp, #0x10]
18afe74a0	ldp d15,d14,[sp], #0x60
18afe74a4	autibsp
18afe74a8	eor x16,x30,x30, LSL #0x1
18afe74ac	tbz x16,#0x3e,0x18afe74b4
18afe74b0	brk #0xc471
18afe74b4	b 0x1900302a0
18afe74b8	adrp x0,0x1e28f1000
18afe74bc	add x0,x0,#0x3a0
18afe74c0	adrp x2,0x1eb442000
18afe74c4	add x2,x2,#0x4e3
18afe74c8	adrp x16,0x18a49b000
18afe74cc	add x16,x16,#0x6e4
18afe74d0	paciza x16
18afe74d4	mov x3,x16
18afe74d8	mov w1,#0x1
18afe74dc	bl 0x18a3c7bd8
18afe74e0	cbnz w0,0x18afe7274
18afe74e4	b 0x18afe728c
