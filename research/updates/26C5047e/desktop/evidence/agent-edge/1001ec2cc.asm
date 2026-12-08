1001ec2cc	pacibsp
1001ec2d0	stp x26,x25,[sp, #-0x50]!
1001ec2d4	stp x24,x23,[sp, #0x10]
1001ec2d8	stp x22,x21,[sp, #0x20]
1001ec2dc	stp x20,x19,[sp, #0x30]
1001ec2e0	stp x29,x30,[sp, #0x40]
1001ec2e4	add x29,sp,#0x40
1001ec2e8	mov x21,x20
1001ec2ec	mov x23,x3
1001ec2f0	mov x22,x2
1001ec2f4	mov x24,x1
1001ec2f8	mov x19,x0
1001ec2fc	adrp x8,0x100610000
1001ec300	ldr x8,[x8, #0x6c0]
1001ec304	add x25,x20,x8
1001ec308	mov x0,#0x0
1001ec30c	bl 0x1001ecc50
1001ec310	mov x26,x0
1001ec314	mov x0,x25
1001ec318	mov w1,#0x1
1001ec31c	mov x2,x26
1001ec320	bl 0x100013cb0
1001ec324	cmp w0,#0x1
1001ec328	b.eq 0x1001ec374
1001ec32c	mov x0,#0x0
1001ec330	bl 0x10011db24
1001ec334	mov x20,x0
1001ec338	ldrsw x8,[x26, #0x14]
1001ec33c	add x8,x25,x8
1001ec340	ldr x0,[x8]
1001ec344	mov x1,x19
1001ec348	bl 0x10011ce5c
1001ec34c	tbz w0,#0x0,0x1001ec374
1001ec350	ldrsw x8,[x26, #0x1c]
1001ec354	add x8,x25,x8
1001ec358	ldrb w8,[x8, #0x9]
1001ec35c	sub w8,w8,#0x1
1001ec360	cmp w8,#0x1
1001ec364	b.hi 0x1001ec374
1001ec368	mov x20,x21
1001ec36c	bl 0x1001ec8b0
1001ec370	tbz w0,#0x0,0x1001ec398
1001ec374	adrp x21,0x1005dc000
1001ec378	ldr x21,[x21, #0x2c8]
1001ec37c	mov x0,x21
1001ec380	ldp x29,x30,[sp, #0x40]
1001ec384	ldp x20,x19,[sp, #0x30]
1001ec388	ldp x22,x21,[sp, #0x20]
1001ec38c	ldp x24,x23,[sp, #0x10]
1001ec390	ldp x26,x25,[sp], #0x50
1001ec394	retab
1001ec398	and w8,w23,#0xff
1001ec39c	cmp w8,#0x1
1001ec3a0	b.eq 0x1001ec3c0
1001ec3a4	ubfx w0,w23,#0x8,#0x8
1001ec3a8	fmov d0,x24
1001ec3ac	mov v0.D[0x1],x22
1001ec3b0	mov w1,#0x2
1001ec3b4	mov x20,x21
1001ec3b8	bl 0x1001ec6d0
1001ec3bc	tbz w0,#0x0,0x1001ec374
1001ec3c0	mov x0,#0x0
1001ec3c4	bl 0x1001e988c
1001ec3c8	mov x10,x0
1001ec3cc	ldr x8,[x10, #-0x8]!
1001ec3d0	mov x16,x8
1001ec3d4	mov x17,x10
1001ec3d8	movk x17,#0x2e3f, LSL #48
1001ec3dc	autda x16,x17
1001ec3e0	mov x17,x16
1001ec3e4	xpacd x17
1001ec3e8	cmp x16,x17
1001ec3ec	b.eq 0x1001ec3f4
1001ec3f0	brk #0xc472
1001ec3f4	mov x9,x16
1001ec3f8	mov x16,x8
1001ec3fc	mov x17,x10
1001ec400	movk x17,#0x2e3f, LSL #48
1001ec404	autda x16,x17
1001ec408	ldr x8,[x16, #0x48]
1001ec40c	ldrb w23,[x9, #0x50]
1001ec410	add x9,x23,#0x20
1001ec414	bic x22,x9,x23
1001ec418	adds x21,x22,x8
1001ec41c	b.cs 0x1001ec478
1001ec420	mov x20,x0
1001ec424	adrp x0,0x100610000
1001ec428	add x0,x0,#0x5e0
1001ec42c	adrp x1,0x1004cf000
1001ec430	add x1,x1,#0x6a0
1001ec434	bl 0x100003490
1001ec438	orr x2,x23,#0x7
1001ec43c	mov x1,x21
1001ec440	bl 0x1004a122c
1001ec444	mov x21,x0
1001ec448	adrp x8,0x1004a6000
1001ec44c	ldr q0,[x8, #0xd20]
1001ec450	str q0,[x0, #0x10]
1001ec454	add x0,x21,x22
1001ec458	strb wzr,[x0]
1001ec45c	str x19,[x0, #0x8]
1001ec460	mov x1,x20
1001ec464	mov w2,#0x1
1001ec468	bl 0x1004a172c
1001ec46c	mov x0,x19
1001ec470	bl 0x1004a16ac
1001ec474	b 0x1001ec37c
1001ec478	brk #0x1
