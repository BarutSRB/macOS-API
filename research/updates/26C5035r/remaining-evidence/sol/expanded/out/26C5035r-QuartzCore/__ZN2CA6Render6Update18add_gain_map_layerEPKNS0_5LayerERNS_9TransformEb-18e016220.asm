18e016220	adrp x8,0x1ed9f8000
18e016224	ldrb w8,[x8, #0x597]
18e016228	tbnz w8,#0x0,0x18e016390
18e01622c	pacibsp
18e016230	stp x22,x21,[sp, #-0x30]!
18e016234	stp x20,x19,[sp, #0x10]
18e016238	stp x29,x30,[sp, #0x20]
18e01623c	add x29,sp,#0x20
18e016240	mov x20,x1
18e016244	ldr x8,[x1, #0x88]
18e016248	cbz x8,0x18e016380
18e01624c	ldr x8,[x8]
18e016250	cbz x8,0x18e016380
18e016254	ldr w9,[x8, #0xc]
18e016258	and w10,w9,#0xff
18e01625c	cmp w10,#0x14
18e016260	b.ne 0x18e016380
18e016264	mov x21,x3
18e016268	mov x22,x2
18e01626c	mov x19,x0
18e016270	ldrb w10,[x8, #0x10]
18e016274	cbnz w10,0x18e016290
18e016278	ldr s0,[x8, #0x14]
18e01627c	and w8,w9,#0x100
18e016280	fmov s1,0x3f800000
18e016284	fcmp s0,s1
18e016288	ccmp w8,#0x0,#0x0,ge
18e01628c	b.eq 0x18e016380
18e016290	ldr x0,[x19]
18e016294	mov w1,#0xb8
18e016298	bl 0x18de43814
18e01629c	add x8,x20,#0x8
18e0162a0	ldr x9,[x19, #0x530]
18e0162a4	str x9,[x0]
18e0162a8	mov w9,#0x1
18e0162ac	ldaddal w9,w10,[x8]
18e0162b0	mov x9,x20
18e0162b4	cbz w10,0x18e016394
18e0162b8	str x9,[x0, #0x8]
18e0162bc	ldp q0,q1,[x22]
18e0162c0	ldp q2,q3,[x22, #0x20]
18e0162c4	stp q2,q3,[x0, #0x30]
18e0162c8	stp q0,q1,[x0, #0x10]
18e0162cc	ldp q0,q1,[x22, #0x40]
18e0162d0	ldp q2,q3,[x22, #0x60]
18e0162d4	stp q2,q3,[x0, #0x70]
18e0162d8	stp q0,q1,[x0, #0x50]
18e0162dc	ldr q0,[x22, #0x80]
18e0162e0	str q0,[x0, #0x90]
18e0162e4	ldrb w8,[x22, #0x90]
18e0162e8	ldrb w9,[x0, #0xa0]
18e0162ec	bfxil w9,w8,#0x0,#0x3
18e0162f0	strb w9,[x0, #0xa0]
18e0162f4	ldrb w8,[x22, #0x90]
18e0162f8	lsr w8,w8,#0x3
18e0162fc	bfm w9,w8,#0x1d,#0x0
18e016300	strb w9,[x0, #0xa0]
18e016304	ldrb w8,[x22, #0x90]
18e016308	and w8,w8,#0x10
18e01630c	and w9,w9,#0xffffffef
18e016310	orr w8,w9,w8
18e016314	strb w8,[x0, #0xa0]
18e016318	strb w21,[x0, #0xa9]
18e01631c	strb wzr,[x0, #0xa8]
18e016320	ldr x8,[x20, #0x88]
18e016324	cbz x8,0x18e01637c
18e016328	ldr x8,[x8]
18e01632c	cbz x8,0x18e01637c
18e016330	ldrb w9,[x8, #0xc]
18e016334	cmp w9,#0x14
18e016338	b.ne 0x18e01637c
18e01633c	ldrb w9,[x8, #0x10]
18e016340	strb w9,[x0, #0xa8]
18e016344	ldrb w9,[x8, #0xd]
18e016348	and w9,w9,#0x1
18e01634c	strb w9,[x0, #0xaa]
18e016350	ldr w9,[x8, #0xc]
18e016354	ubfx w9,w9,#0x9,#0x1
18e016358	strb w9,[x0, #0xab]
18e01635c	ldr w9,[x8, #0xc]
18e016360	ubfx w9,w9,#0xa,#0x1
18e016364	strb w9,[x0, #0xac]
18e016368	ldr w9,[x8, #0xc]
18e01636c	ubfx w9,w9,#0xb,#0x1
18e016370	strb w9,[x0, #0xad]
18e016374	ldr s0,[x8, #0x14]
18e016378	str s0,[x0, #0xb0]
18e01637c	str x0,[x19, #0x530]
18e016380	ldp x29,x30,[sp, #0x20]
18e016384	ldp x20,x19,[sp, #0x10]
18e016388	ldp x22,x21,[sp], #0x30
18e01638c	autibsp
18e016390	ret
18e016394	mov x9,#0x0
18e016398	mov w10,#0xffffffff
18e01639c	ldaddal w10,w8,[x8]
18e0163a0	b 0x18e0162b8
