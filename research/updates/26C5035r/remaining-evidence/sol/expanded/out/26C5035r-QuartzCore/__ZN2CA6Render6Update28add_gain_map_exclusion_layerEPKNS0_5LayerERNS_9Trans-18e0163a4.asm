18e0163a4	adrp x8,0x1ed9f8000
18e0163a8	ldrb w8,[x8, #0x597]
18e0163ac	tbnz w8,#0x0,0x18e01649c
18e0163b0	pacibsp
18e0163b4	stp x22,x21,[sp, #-0x30]!
18e0163b8	stp x20,x19,[sp, #0x10]
18e0163bc	stp x29,x30,[sp, #0x20]
18e0163c0	add x29,sp,#0x20
18e0163c4	mov x21,x1
18e0163c8	ldr x8,[x1, #0x88]
18e0163cc	cbz x8,0x18e01648c
18e0163d0	ldr x22,[x8]
18e0163d4	cbz x22,0x18e01648c
18e0163d8	ldrb w8,[x22, #0xc]
18e0163dc	cmp w8,#0x15
18e0163e0	b.ne 0x18e01648c
18e0163e4	mov x20,x2
18e0163e8	mov x19,x0
18e0163ec	ldr x0,[x0]
18e0163f0	mov w1,#0xb8
18e0163f4	bl 0x18de43814
18e0163f8	add x8,x21,#0x8
18e0163fc	ldr x9,[x19, #0x538]
18e016400	str x9,[x0]
18e016404	mov w9,#0x1
18e016408	ldaddal w9,w9,[x8]
18e01640c	cbz w9,0x18e0164a0
18e016410	str x21,[x0, #0x8]
18e016414	ldp q0,q1,[x20]
18e016418	ldp q2,q3,[x20, #0x20]
18e01641c	stp q2,q3,[x0, #0x30]
18e016420	stp q0,q1,[x0, #0x10]
18e016424	ldp q0,q1,[x20, #0x40]
18e016428	ldp q2,q3,[x20, #0x60]
18e01642c	stp q2,q3,[x0, #0x70]
18e016430	stp q0,q1,[x0, #0x50]
18e016434	ldr q0,[x20, #0x80]
18e016438	str q0,[x0, #0x90]
18e01643c	ldrb w8,[x20, #0x90]
18e016440	ldrb w9,[x0, #0xa0]
18e016444	bfxil w9,w8,#0x0,#0x3
18e016448	strb w9,[x0, #0xa0]
18e01644c	ldrb w8,[x20, #0x90]
18e016450	lsr w8,w8,#0x3
18e016454	bfm w9,w8,#0x1d,#0x0
18e016458	strb w9,[x0, #0xa0]
18e01645c	ldrb w8,[x20, #0x90]
18e016460	and w8,w8,#0x10
18e016464	and w9,w9,#0xffffffef
18e016468	orr w8,w9,w8
18e01646c	strb w8,[x0, #0xa0]
18e016470	ldrb w8,[x22, #0x10]
18e016474	strb w8,[x0, #0xa8]
18e016478	ldr s0,[x22, #0x14]
18e01647c	str s0,[x0, #0xac]
18e016480	ldr w8,[x22, #0x18]
18e016484	str w8,[x0, #0xb0]
18e016488	str x0,[x19, #0x538]
18e01648c	ldp x29,x30,[sp, #0x20]
18e016490	ldp x20,x19,[sp, #0x10]
18e016494	ldp x22,x21,[sp], #0x30
18e016498	autibsp
18e01649c	ret
18e0164a0	mov x21,#0x0
18e0164a4	mov w9,#0xffffffff
18e0164a8	ldaddal w9,w8,[x8]
18e0164ac	b 0x18e016410
