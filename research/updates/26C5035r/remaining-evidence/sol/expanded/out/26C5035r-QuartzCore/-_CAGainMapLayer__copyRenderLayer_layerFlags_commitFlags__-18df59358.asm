18df59358	pacibsp
18df5935c	sub sp,sp,#0x60
18df59360	stp x24,x23,[sp, #0x20]
18df59364	stp x22,x21,[sp, #0x30]
18df59368	stp x20,x19,[sp, #0x40]
18df5936c	stp x29,x30,[sp, #0x50]
18df59370	add x29,sp,#0x50
18df59374	mov x20,x4
18df59378	mov x21,x0
18df5937c	adrp x8,0x1e01cb000
18df59380	ldr x8,[x8, #0xd68]
18df59384	ldr x8,[x8]
18df59388	str x8,[sp, #0x18]
18df5938c	adrp x8,0x1e0824000
18df59390	ldr x8,[x8, #0x140]
18df59394	stp x0,x8,[sp, #0x8]
18df59398	adrp x8,0x1f4950000
18df5939c	add x1,x8,#0x745
18df593a0	add x0,sp,#0x8
18df593a4	bl 0x190108ea0
18df593a8	mov x19,x0
18df593ac	cbz x0,0x18df59544
18df593b0	ldrb w8,[x20, #0x2]
18df593b4	tbz w8,#0x0,0x18df59544
18df593b8	adrp x8,0x1ed9f8000
18df593bc	ldr x8,[x8, #0x1a0]
18df593c0	cmn x8,#0x1
18df593c4	b.ne 0x18df59580
18df593c8	adrp x8,0x1ed9f8000
18df593cc	ldr x0,[x8, #0x648]
18df593d0	mov w22,#0x1
18df593d4	mov w1,#0x1
18df593d8	mov w2,#0x18
18df593dc	mov w3,#0x3011
18df593e0	movk w3,#0xdeec, LSL #16
18df593e4	bl 0x19011ab10
18df593e8	mov x20,x0
18df593ec	cbz x0,0x18df59434
18df593f0	str xzr,[x20, #0x10]
18df593f4	str w22,[x20, #0x8]
18df593f8	mov w8,#0x14
18df593fc	str w8,[x20, #0xc]
18df59400	adrp x8,0x1ed9f3000
18df59404	ldr w9,[x8, #0x358]
18df59408	add w9,w9,#0x1
18df5940c	str w9,[x8, #0x358]
18df59410	adrp x16,0x1e2cf9000
18df59414	add x16,x16,#0x6b8
18df59418	add x16,x16,#0x10
18df5941c	mov x17,x20
18df59420	movk x17,#0x660e, LSL #48
18df59424	pacda x16,x17
18df59428	str x16,[x20]
18df5942c	mov w8,#0x3f800000
18df59430	str w8,[x20, #0x14]
18df59434	mov x0,x21
18df59438	bl 0x1900bfbb0
18df5943c	mov x22,x0
18df59440	adrp x2,0x1e2d08000
18df59444	add x2,x2,#0x740
18df59448	bl 0x19005ece0
18df5944c	cbz w0,0x18df59458
18df59450	mov w8,#0x1
18df59454	b 0x18df5948c
18df59458	adrp x2,0x1e2d08000
18df5945c	add x2,x2,#0x760
18df59460	mov x0,x22
18df59464	bl 0x19005ece0
18df59468	cbz w0,0x18df59474
18df5946c	mov w8,#0x2
18df59470	b 0x18df5948c
18df59474	adrp x2,0x1e2d08000
18df59478	add x2,x2,#0x780
18df5947c	mov x0,x22
18df59480	bl 0x19005ece0
18df59484	cbz w0,0x18df59578
18df59488	mov w8,#0x3
18df5948c	strb w8,[x20, #0x10]
18df59490	mov x0,x21
18df59494	bl 0x1900bdf70
18df59498	mov x22,x0
18df5949c	mov x0,x21
18df594a0	bl 0x1900bfc50
18df594a4	str s0,[x20, #0x14]
18df594a8	mov x0,x21
18df594ac	bl 0x1900bf060
18df594b0	mov x23,x0
18df594b4	mov x0,x21
18df594b8	bl 0x1900beb80
18df594bc	mov x24,x0
18df594c0	mov x0,x21
18df594c4	bl 0x190069300
18df594c8	ldr w8,[x20, #0xc]
18df594cc	mov w9,#0x100
18df594d0	cmp w22,#0x0
18df594d4	csel w9,w9,wzr,ne
18df594d8	orr w10,w9,#0x200
18df594dc	cmp w23,#0x0
18df594e0	csel w9,w10,w9,ne
18df594e4	orr w10,w9,#0x400
18df594e8	cmp w24,#0x0
18df594ec	csel w9,w10,w9,ne
18df594f0	orr w10,w9,#0x800
18df594f4	cmp w0,#0x0
18df594f8	csel w9,w10,w9,ne
18df594fc	orr w8,w8,w9
18df59500	str w8,[x20, #0xc]
18df59504	mov x0,x19
18df59508	mov x1,x20
18df5950c	bl 0x18de59a88
18df59510	add x8,x20,#0x8
18df59514	mov w9,#0xffffffff
18df59518	ldaddal w9,w8,[x8]
18df5951c	cmp w8,#0x1
18df59520	b.ne 0x18df59544
18df59524	ldr x16,[x20]
18df59528	mov x17,x20
18df5952c	movk x17,#0x660e, LSL #48
18df59530	autda x16,x17
18df59534	ldr x8,[x16, #0x10]!
18df59538	mov x0,x20
18df5953c	movk x16,#0xb986, LSL #48
18df59540	blraa x8,x16
18df59544	ldr x8,[sp, #0x18]
18df59548	adrp x9,0x1e01cb000
18df5954c	ldr x9,[x9, #0xd68]
18df59550	ldr x9,[x9]
18df59554	cmp x9,x8
18df59558	b.ne 0x18df595a4
18df5955c	mov x0,x19
18df59560	ldp x29,x30,[sp, #0x50]
18df59564	ldp x20,x19,[sp, #0x40]
18df59568	ldp x22,x21,[sp, #0x30]
18df5956c	ldp x24,x23,[sp, #0x20]
18df59570	add sp,sp,#0x60
18df59574	retab
18df59578	strb wzr,[x20, #0x10]
18df5957c	b 0x18df59490
18df59580	adrp x0,0x1ed9f8000
18df59584	add x0,x0,#0x1a0
18df59588	adrp x16,0x18de26000
18df5958c	add x16,x16,#0x2bc
18df59590	paciza x16
18df59594	mov x2,x16
18df59598	mov x1,#0x0
18df5959c	bl 0x19010b900
18df595a0	b 0x18df593c8
18df595a4	bl 0x1900f5ac0
18df595a8	b 0x18df595c0
18df595ac	mov x19,x0
18df595b0	cbnz x20,0x18df595c4
18df595b4	b 0x18df595f8
18df595b8	mov x19,x0
18df595bc	b 0x18df595f8
18df595c0	mov x19,x0
18df595c4	add x8,x20,#0x8
18df595c8	mov w9,#0xffffffff
18df595cc	ldaddal w9,w8,[x8]
18df595d0	cmp w8,#0x1
18df595d4	b.ne 0x18df595f8
18df595d8	ldr x16,[x20]
18df595dc	mov x17,x20
18df595e0	movk x17,#0x660e, LSL #48
18df595e4	autda x16,x17
18df595e8	ldr x8,[x16, #0x10]!
18df595ec	mov x0,x20
18df595f0	movk x16,#0xb986, LSL #48
18df595f4	blraa x8,x16
18df595f8	mov x0,x19
18df595fc	bl 0x1900f44e0
