182a1cd64	pacibsp
182a1cd68	stp x26,x25,[sp, #-0x50]!
182a1cd6c	stp x24,x23,[sp, #0x10]
182a1cd70	stp x22,x21,[sp, #0x20]
182a1cd74	stp x20,x19,[sp, #0x30]
182a1cd78	stp x29,x30,[sp, #0x40]
182a1cd7c	add x29,sp,#0x40
182a1cd80	mov x23,x4
182a1cd84	mov x19,x3
182a1cd88	mov x21,x2
182a1cd8c	mov x20,x1
182a1cd90	bl 0x1828d09d4
182a1cd94	cbz x0,0x182a1cf14
182a1cd98	mov x24,x0
182a1cd9c	ldrb w8,[x0, #0x8b]
182a1cda0	tbnz w8,#0x1,0x182a1cdb0
182a1cda4	ldrh w8,[x24, #0x2e0]
182a1cda8	tst w8,#0x18
182a1cdac	b.eq 0x182a1cf14
182a1cdb0	lsr w8,w23,#0x1a
182a1cdb4	cbnz w8,0x182a1cf1c
182a1cdb8	lsl w22,w23,#0x5
182a1cdbc	mov x1,#0xb150
182a1cdc0	movk x1,#0xe0ea, LSL #16
182a1cdc4	movk x1,#0x40, LSL #32
182a1cdc8	movk x1,#0x100, LSL #48
182a1cdcc	mov x0,x22
182a1cdd0	bl 0x18806c4f0
182a1cdd4	cbz x0,0x182a1cf1c
182a1cdd8	mov x25,x0
182a1cddc	cbz w23,0x182a1cedc
182a1cde0	mov x8,#0x0
182a1cde4	mov w9,w23
182a1cde8	adrp x10,0x1e0164000
182a1cdec	ldr x10,[x10, #0xe08]
182a1cdf0	adrp x11,0x1e0164000
182a1cdf4	ldr x11,[x11, #0xdf8]
182a1cdf8	ldp q0,q1,[x10]
182a1cdfc	ldp q2,q3,[x11]
182a1ce00	mov x10,#0x7ff0000000000000
182a1ce04	add x11,x25,x8, LSL #0x5
182a1ce08	add x12,x19,x8, LSL #0x5
182a1ce0c	ldp q5,q4,[x12]
182a1ce10	fmov x12,d5
182a1ce14	and x12,x12,#0x7fffffffffffffff
182a1ce18	cmp x12,x10
182a1ce1c	b.eq 0x182a1ce3c
182a1ce20	fmov x12,d4
182a1ce24	and x12,x12,#0x7fffffffffffffff
182a1ce28	cmp x12,x10
182a1ce2c	b.eq 0x182a1ce70
182a1ce30	mov v6.16B,v5.16B
182a1ce34	mov v7.16B,v4.16B
182a1ce38	b 0x182a1ceac
182a1ce3c	dup d6,v5.D[0x1]
182a1ce40	fmov x12,d6
182a1ce44	and x12,x12,#0x7fffffffffffffff
182a1ce48	cmp x12,x10
182a1ce4c	b.ne 0x182a1ce20
182a1ce50	fcmp d4,#0.0
182a1ce54	b.ne 0x182a1ce20
182a1ce58	dup d6,v4.D[0x1]
182a1ce5c	fcmp d6,#0.0
182a1ce60	mov v6.16B,v0.16B
182a1ce64	mov v7.16B,v1.16B
182a1ce68	b.ne 0x182a1ce20
182a1ce6c	b 0x182a1ceac
182a1ce70	dup d6,v4.D[0x1]
182a1ce74	fmov x12,d6
182a1ce78	and x12,x12,#0x7fffffffffffffff
182a1ce7c	cmp x12,x10
182a1ce80	cset w12,eq
182a1ce84	fcmp d5,#0.0
182a1ce88	ccmp w12,#0x0,#0x4,eq
182a1ce8c	b.eq 0x182a1ce30
182a1ce90	dup d6,v5.D[0x1]
182a1ce94	fcmp d6,#0.0
182a1ce98	mov v6.16B,v5.16B
182a1ce9c	mov v7.16B,v4.16B
182a1cea0	b.ne 0x182a1ceac
182a1cea4	mov v6.16B,v2.16B
182a1cea8	mov v7.16B,v3.16B
182a1ceac	stp q6,q7,[x11]
182a1ceb0	add x8,x8,#0x1
182a1ceb4	subs x9,x9,#0x1
182a1ceb8	b.ne 0x182a1ce04
182a1cebc	mov x0,x24
182a1cec0	mov x1,x20
182a1cec4	mov x2,x21
182a1cec8	mov x3,x25
182a1cecc	mov x4,x23
182a1ced0	mov w5,#0xfeff
182a1ced4	movk w5,#0x7fff, LSL #16
182a1ced8	bl 0x1827cc090
182a1cedc	mov x0,x25
182a1cee0	bl 0x18806c3d0
182a1cee4	adrp x23,0x1e01cc000
182a1cee8	ldr x23,[x23, #0xa78]
182a1ceec	ldr w0,[x23]
182a1cef0	lsl w2,w21,#0x2
182a1cef4	mov x1,x20
182a1cef8	bl 0x18806c8c0
182a1cefc	ldr w0,[x23]
182a1cf00	mov x1,x19
182a1cf04	mov x2,x22
182a1cf08	bl 0x18806c8c0
182a1cf0c	mov w0,#0x0
182a1cf10	b 0x182a1cf20
182a1cf14	mov w0,#0x3ea
182a1cf18	b 0x182a1cf20
182a1cf1c	mov w0,#0x3e8
182a1cf20	ldp x29,x30,[sp, #0x40]
182a1cf24	ldp x20,x19,[sp, #0x30]
182a1cf28	ldp x22,x21,[sp, #0x20]
182a1cf2c	ldp x24,x23,[sp, #0x10]
182a1cf30	ldp x26,x25,[sp], #0x50
182a1cf34	retab
