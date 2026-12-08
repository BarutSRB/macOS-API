182ad05fc	pacibsp
182ad0600	sub sp,sp,#0xa0
182ad0604	stp x26,x25,[sp, #0x50]
182ad0608	stp x24,x23,[sp, #0x60]
182ad060c	stp x22,x21,[sp, #0x70]
182ad0610	stp x20,x19,[sp, #0x80]
182ad0614	stp x29,x30,[sp, #0x90]
182ad0618	add x29,sp,#0x90
182ad061c	mov x19,x5
182ad0620	mov x21,x4
182ad0624	mov x20,x3
182ad0628	mov x24,x2
182ad062c	mov x23,x1
182ad0630	mov x22,x0
182ad0634	adrp x8,0x1e01cb000
182ad0638	ldr x8,[x8, #0xd68]
182ad063c	ldr x8,[x8]
182ad0640	str x8,[sp, #0x48]
182ad0644	mov x0,#0x0
182ad0648	bl 0x182c3c060
182ad064c	cbz x0,0x182ad077c
182ad0650	bl 0x182b0714c
182ad0654	cbz x24,0x182ad077c
182ad0658	cbz x0,0x182ad077c
182ad065c	ldr x8,[x24, #0x18]
182ad0660	cbz x8,0x182ad077c
182ad0664	ldr w9,[x24, #0x4]
182ad0668	cmp w9,#0x5
182ad066c	b.ne 0x182ad07b0
182ad0670	add x9,x8,#0x2d0
182ad0674	ldr x8,[x8, #0x638]
182ad0678	mov w10,#0x1b0
182ad067c	mov x11,#0xcc
182ad0680	madd x8,x8,x10,x11
182ad0684	add x10,x9,x8
182ad0688	ldrb w8,[x10, #0x3]
182ad068c	ubfx w8,w8,#0x3,#0x1
182ad0690	tbnz w21,#0x0,0x182ad0698
182ad0694	cbz w8,0x182ad077c
182ad0698	ldp x25,x0,[x23, #0x178]
182ad069c	cbz x0,0x182ad06b0
182ad06a0	add x8,x0,#0x8
182ad06a4	mov w9,#0x1
182ad06a8	ldadd x9,x8,[x8]
182ad06ac	bl 0x1826cc07c
182ad06b0	cbz x25,0x182ad077c
182ad06b4	ldr x8,[x24, #0x18]
182ad06b8	add x9,x8,#0x2d0
182ad06bc	ldr x8,[x8, #0x638]
182ad06c0	mov w10,#0x1b0
182ad06c4	mul x8,x8,x10
182ad06c8	ldr x23,[x9, x8#0x0]
182ad06cc	cbz x23,0x182ad077c
182ad06d0	ldr x0,[x24, #0x180]
182ad06d4	bl 0x18807f0d0
182ad06d8	movi v0.2D,#0x0
182ad06dc	movi v1.2D,#0x0
182ad06e0	mov x0,x24
182ad06e4	bl 0x182a1506c
182ad06e8	ldr q4,[x22, #0x5d0]
182ad06ec	ldr q5,[x22, #0x5e0]
182ad06f0	stp q4,q5,[sp, #0x10]
182ad06f4	ldr q4,[x22, #0x5f0]
182ad06f8	str q4,[sp, #0x30]
182ad06fc	add x0,sp,#0x10
182ad0700	bl 0x18807ed80
182ad0704	fadd d1,d1,d3
182ad0708	ldr s2,[x22, #0x7a4]
182ad070c	fcvt d2,s2
182ad0710	fmul d0,d0,d2
182ad0714	fmul d1,d1,d2
182ad0718	str d2,[sp, #0x10]
182ad071c	stp xzr,xzr,[sp, #0x18]
182ad0720	stp d2,d0,[sp, #0x28]
182ad0724	str d1,[sp, #0x38]
182ad0728	mov x0,#0x0
182ad072c	bl 0x182c3c060
182ad0730	cbz x0,0x182ad07bc
182ad0734	bl 0x182b072b4
182ad0738	cbz x0,0x182ad07bc
182ad073c	ldr x22,[x25, #0x38]
182ad0740	bl 0x182b072b4
182ad0744	cbz x0,0x182ad07d0
182ad0748	mov x8,x0
182ad074c	mov w9,#0x8
182ad0750	cmp w21,#0x0
182ad0754	csel w9,wzr,w9,ne
182ad0758	orr w9,w9,w20
182ad075c	mov w10,#0x4
182ad0760	cmp w19,#0x0
182ad0764	csel w10,w10,wzr,ne
182ad0768	add x2,sp,#0x10
182ad076c	orr w3,w9,w10
182ad0770	mov x0,x23
182ad0774	mov x1,x22
182ad0778	blraaz x8
182ad077c	ldr x8,[sp, #0x48]
182ad0780	adrp x9,0x1e01cb000
182ad0784	ldr x9,[x9, #0xd68]
182ad0788	ldr x9,[x9]
182ad078c	cmp x9,x8
182ad0790	b.ne 0x182ad07e4
182ad0794	ldp x29,x30,[sp, #0x90]
182ad0798	ldp x20,x19,[sp, #0x80]
182ad079c	ldp x22,x21,[sp, #0x70]
182ad07a0	ldp x24,x23,[sp, #0x60]
182ad07a4	ldp x26,x25,[sp, #0x50]
182ad07a8	add sp,sp,#0xa0
182ad07ac	retab
182ad07b0	mov w8,#0x0
182ad07b4	tbz w21,#0x0,0x182ad0694
182ad07b8	b 0x182ad0698
182ad07bc	ldr x1,[x25, #0x38]
182ad07c0	add x2,sp,#0x10
182ad07c4	mov x0,x23
182ad07c8	bl 0x182ad07e8
182ad07cc	b 0x182ad077c
182ad07d0	bl 0x18806c340
182ad07d4	str x0,[sp]
182ad07d8	adrp x0,0x182cab000
182ad07dc	add x0,x0,#0x37a
182ad07e0	bl 0x18807b4a0
182ad07e4	bl 0x18806c140
