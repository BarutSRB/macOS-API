18e0200d8	pacibsp
18e0200dc	stp d13,d12,[sp, #-0x90]!
18e0200e0	stp d11,d10,[sp, #0x10]
18e0200e4	stp d9,d8,[sp, #0x20]
18e0200e8	stp x28,x27,[sp, #0x30]
18e0200ec	stp x26,x25,[sp, #0x40]
18e0200f0	stp x24,x23,[sp, #0x50]
18e0200f4	stp x22,x21,[sp, #0x60]
18e0200f8	stp x20,x19,[sp, #0x70]
18e0200fc	stp x29,x30,[sp, #0x80]
18e020100	add x29,sp,#0x80
18e020104	sub sp,sp,#0x180
18e020108	adrp x8,0x1e01cb000
18e02010c	ldr x8,[x8, #0xd68]
18e020110	ldr x8,[x8]
18e020114	stur x8,[x29, #-0x90]
18e020118	ldr x23,[x0, #0x530]
18e02011c	ldr x22,[x0, #0x538]
18e020120	str xzr,[sp, #0x160]
18e020124	adrp x8,0x18e24a000
18e020128	add x8,x8,#0xf08
18e02012c	ldp q0,q1,[x8, #0x40]
18e020130	stp q0,q1,[sp, #0x110]
18e020134	ldp q0,q1,[x8, #0x60]
18e020138	stp q0,q1,[sp, #0x130]
18e02013c	ldp q0,q1,[x8]
18e020140	stp q0,q1,[sp, #0xd0]
18e020144	ldp q0,q1,[x8, #0x20]
18e020148	stp q0,q1,[sp, #0xf0]
18e02014c	fmov v0.2D,#0x3ff0000000000000
18e020150	str q0,[sp, #0x20]
18e020154	str q0,[sp, #0x150]
18e020158	tbnz w3,#0x1,0x18e0204bc
18e02015c	mov x20,x3
18e020160	mov x19,x1
18e020164	cbz x2,0x18e0201b0
18e020168	ldp d0,d1,[x2]
18e02016c	ldp d2,d3,[x2, #0x10]
18e020170	ldp d4,d5,[x2, #0x20]
18e020174	add x0,sp,#0x30
18e020178	bl 0x18de93f84
18e02017c	ldp q0,q1,[sp, #0x70]
18e020180	stp q0,q1,[sp, #0x110]
18e020184	ldp q0,q1,[sp, #0x90]
18e020188	stp q0,q1,[sp, #0x130]
18e02018c	ldp q0,q1,[sp, #0x30]
18e020190	stp q0,q1,[sp, #0xd0]
18e020194	ldp q0,q1,[sp, #0x50]
18e020198	stp q0,q1,[sp, #0xf0]
18e02019c	ldr q0,[sp, #0xb0]
18e0201a0	str q0,[sp, #0x150]
18e0201a4	ldrb w8,[sp, #0xc0]
18e0201a8	and w8,w8,#0x1f
18e0201ac	strb w8,[sp, #0x160]
18e0201b0	adrp x24,0x18e25e000
18e0201b4	adrp x25,0x18e25e000
18e0201b8	adrp x26,0x18e25e000
18e0201bc	cbz x23,0x18e0202c8
18e0201c0	add x27,sp,#0x30
18e0201c4	ldr d8,[x24, #0x88]
18e0201c8	ubfx w21,w20,#0x2,#0x1
18e0201cc	ldr q0,[x25, #0xd50]
18e0201d0	str q0,[sp, #0x10]
18e0201d4	ldr q0,[x26, #0xf10]
18e0201d8	str q0,[sp]
18e0201dc	mov w28,#0x10
18e0201e0	tbz w20,#0x0,0x18e0201ec
18e0201e4	ldrb w8,[x23, #0xad]
18e0201e8	tbz w8,#0x0,0x18e0202c0
18e0201ec	str xzr,[sp, #0xc0]
18e0201f0	ldp q0,q1,[x23, #0x50]
18e0201f4	stp q0,q1,[sp, #0x70]
18e0201f8	ldp q0,q1,[x23, #0x70]
18e0201fc	stp q0,q1,[sp, #0x90]
18e020200	ldp q0,q1,[x23, #0x10]
18e020204	stp q0,q1,[sp, #0x30]
18e020208	ldp q0,q1,[x23, #0x30]
18e02020c	stp q0,q1,[sp, #0x50]
18e020210	ldr q0,[x23, #0x90]
18e020214	str q0,[sp, #0xb0]
18e020218	ldrb w8,[x23, #0xa0]
18e02021c	and w8,w8,#0x1f
18e020220	strb w8,[sp, #0xc0]
18e020224	ldr d0,[sp, #0x58]
18e020228	fcmp d0,d8
18e02022c	b.le 0x18e020254
18e020230	ldr x8,[x23, #0x8]
18e020234	ldr d1,[x8, #0x60]
18e020238	add x0,sp,#0x30
18e02023c	movi v0.2D,#0x0
18e020240	movi v2.2D,#0x0
18e020244	bl 0x18debeecc
18e020248	ldrb w8,[sp, #0xc0]
18e02024c	and w8,w8,#0xffffffe0
18e020250	b 0x18e020258
18e020254	mov w8,#0x0
18e020258	ldp d0,d1,[sp, #0x98]
18e02025c	fneg d0,d0
18e020260	ldr q2,[sp, #0x10]
18e020264	str q2,[sp, #0x30]
18e020268	stp xzr,xzr,[sp, #0x40]
18e02026c	movi v3.2D,#0x0
18e020270	stp q3,q3,[x27, #0x30]
18e020274	ldr q3,[sp]
18e020278	str q3,[sp, #0x50]
18e02027c	str q2,[sp, #0x80]
18e020280	str q3,[sp, #0xa0]
18e020284	stp d0,d1,[sp, #0x98]
18e020288	ldr q0,[sp, #0x20]
18e02028c	str q0,[sp, #0xb0]
18e020290	fcmp d1,#0.0
18e020294	csel w9,w28,wzr,ne
18e020298	orr w8,w8,w9
18e02029c	strb w8,[sp, #0xc0]
18e0202a0	add x0,sp,#0x30
18e0202a4	add x1,sp,#0xd0
18e0202a8	bl 0x18deb0b34
18e0202ac	ldr x1,[x23, #0x8]
18e0202b0	add x2,sp,#0x30
18e0202b4	mov x0,x19
18e0202b8	mov x3,x21
18e0202bc	bl 0x18e016220
18e0202c0	ldr x23,[x23]
18e0202c4	cbnz x23,0x18e0201e0
18e0202c8	tbnz w20,#0x3,0x18e0204bc
18e0202cc	cbz x22,0x18e0204bc
18e0202d0	add x20,sp,#0x30
18e0202d4	ldr d10,[x24, #0x88]
18e0202d8	ldr q0,[x25, #0xd50]
18e0202dc	str q0,[sp, #0x10]
18e0202e0	ldr q0,[x26, #0xf10]
18e0202e4	str q0,[sp]
18e0202e8	mov w21,#0x10
18e0202ec	fmov d11,0x3ff0000000000000
18e0202f0	str xzr,[sp, #0xc0]
18e0202f4	ldp q0,q1,[x22, #0x50]
18e0202f8	stp q0,q1,[sp, #0x70]
18e0202fc	ldp q0,q1,[x22, #0x70]
18e020300	stp q0,q1,[sp, #0x90]
18e020304	ldp q0,q1,[x22, #0x10]
18e020308	stp q0,q1,[sp, #0x30]
18e02030c	ldp q0,q1,[x22, #0x30]
18e020310	stp q0,q1,[sp, #0x50]
18e020314	ldr q2,[x22, #0x90]
18e020318	str q2,[sp, #0xb0]
18e02031c	ldrb w8,[x22, #0xa0]
18e020320	and w9,w8,#0x1f
18e020324	strb w9,[sp, #0xc0]
18e020328	tbnz w8,#0x4,0x18e020360
18e02032c	ldr d0,[sp, #0x30]
18e020330	fmov d12,0x3ff0000000000000
18e020334	fcmp d0,d10
18e020338	fmov d1,0x3ff0000000000000
18e02033c	b.le 0x18e020400
18e020340	ldr d0,[sp, #0x58]
18e020344	fmov d8,0x3ff0000000000000
18e020348	fcmp d0,d10
18e02034c	mov v12.16B,v2.16B
18e020350	mov v1.16B,v2.16B
18e020354	fmov d9,0x3ff0000000000000
18e020358	b.gt 0x18e020400
18e02035c	b 0x18e02040c
18e020360	add x0,sp,#0x30
18e020364	bl 0x18deb2f0c
18e020368	fmov d12,0x3ff0000000000000
18e02036c	cbz w0,0x18e0203fc
18e020370	add x0,sp,#0x30
18e020374	bl 0x18deb2bb0
18e020378	cbz w0,0x18e0203fc
18e02037c	ldr d0,[sp, #0x30]
18e020380	fcmp d0,d10
18e020384	fmov d1,0x3ff0000000000000
18e020388	b.le 0x18e020400
18e02038c	ldr d0,[sp, #0x58]
18e020390	fmov d8,0x3ff0000000000000
18e020394	fcmp d0,d10
18e020398	fmov d9,0x3ff0000000000000
18e02039c	b.le 0x18e02040c
18e0203a0	ldr q1,[sp, #0x30]
18e0203a4	ldr q2,[sp, #0x50]
18e0203a8	zip1 v0.2D,v2.2D,v1.2D
18e0203ac	fmul v0.2D,v0.2D,v0.2D
18e0203b0	zip2 v1.2D,v2.2D,v1.2D
18e0203b4	fmla v0.2D,v1.2D,v1.2D
18e0203b8	ldr d1,[sp, #0xa8]
18e0203bc	fcmp d1,d11
18e0203c0	b.eq 0x18e0203d0
18e0203c4	fmul d1,d1,d1
18e0203c8	fdiv d1,d11,d1
18e0203cc	fmul v0.2D,v0.2D,v1.D[0x0]
18e0203d0	dup d2,v0.D[0x1]
18e0203d4	fcmp d2,d11
18e0203d8	cset w8,ne
18e0203dc	fcmp d0,d11
18e0203e0	csinc w8,w8,wzr,eq
18e0203e4	fsqrt d3,d2
18e0203e8	fsqrt d1,d0
18e0203ec	cmp w8,#0x0
18e0203f0	fcsel d1,d1,d0,ne
18e0203f4	fcsel d12,d3,d2,ne
18e0203f8	b 0x18e020400
18e0203fc	fmov d1,0x3ff0000000000000
18e020400	ldr d0,[sp, #0x58]
18e020404	mov v8.16B,v12.16B
18e020408	mov v9.16B,v1.16B
18e02040c	fcmp d0,d10
18e020410	b.le 0x18e020438
18e020414	ldr x8,[x22, #0x8]
18e020418	ldr d1,[x8, #0x60]
18e02041c	add x0,sp,#0x30
18e020420	movi v0.2D,#0x0
18e020424	movi v2.2D,#0x0
18e020428	bl 0x18debeecc
18e02042c	ldrb w8,[sp, #0xc0]
18e020430	and w8,w8,#0xffffffe0
18e020434	b 0x18e02043c
18e020438	mov w8,#0x0
18e02043c	ldp d0,d1,[sp, #0x98]
18e020440	fneg d0,d0
18e020444	ldr q2,[sp, #0x10]
18e020448	str q2,[sp, #0x30]
18e02044c	stp xzr,xzr,[sp, #0x40]
18e020450	movi v3.2D,#0x0
18e020454	stp q3,q3,[x20, #0x30]
18e020458	ldr q3,[sp]
18e02045c	str q3,[sp, #0x50]
18e020460	str q2,[sp, #0x80]
18e020464	str q3,[sp, #0xa0]
18e020468	stp d0,d1,[sp, #0x98]
18e02046c	ldr q0,[sp, #0x20]
18e020470	str q0,[sp, #0xb0]
18e020474	fcmp d1,#0.0
18e020478	csel w9,w21,wzr,ne
18e02047c	orr w8,w8,w9
18e020480	strb w8,[sp, #0xc0]
18e020484	add x0,sp,#0x30
18e020488	add x1,sp,#0xd0
18e02048c	bl 0x18deb0b34
18e020490	add x0,sp,#0x30
18e020494	fmov d2,0x3ff0000000000000
18e020498	mov v0.16B,v8.16B
18e02049c	mov v1.16B,v9.16B
18e0204a0	bl 0x18dedd8d8
18e0204a4	ldr x1,[x22, #0x8]
18e0204a8	add x2,sp,#0x30
18e0204ac	mov x0,x19
18e0204b0	bl 0x18e0163a4
18e0204b4	ldr x22,[x22]
18e0204b8	cbnz x22,0x18e0202f0
18e0204bc	ldur x8,[x29, #-0x90]
18e0204c0	adrp x9,0x1e01cb000
18e0204c4	ldr x9,[x9, #0xd68]
18e0204c8	ldr x9,[x9]
18e0204cc	cmp x9,x8
18e0204d0	b.ne 0x18e020500
18e0204d4	add sp,sp,#0x180
18e0204d8	ldp x29,x30,[sp, #0x80]
18e0204dc	ldp x20,x19,[sp, #0x70]
18e0204e0	ldp x22,x21,[sp, #0x60]
18e0204e4	ldp x24,x23,[sp, #0x50]
18e0204e8	ldp x26,x25,[sp, #0x40]
18e0204ec	ldp x28,x27,[sp, #0x30]
18e0204f0	ldp d9,d8,[sp, #0x20]
18e0204f4	ldp d11,d10,[sp, #0x10]
18e0204f8	ldp d13,d12,[sp], #0x90
18e0204fc	retab
18e020500	bl 0x1900f5ac0
