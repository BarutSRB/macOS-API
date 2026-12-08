1829fccf8	pacibsp
1829fccfc	stp d9,d8,[sp, #-0x30]!
1829fcd00	stp x20,x19,[sp, #0x10]
1829fcd04	stp x29,x30,[sp, #0x20]
1829fcd08	add x29,sp,#0x20
1829fcd0c	cbz x1,0x1829fcd8c
1829fcd10	mov v8.16B,v0.16B
1829fcd14	mov x19,x1
1829fcd18	fcmp s1,#0.0
1829fcd1c	b.ne 0x1829fcd78
1829fcd20	mov x20,x0
1829fcd24	mov x0,x19
1829fcd28	bl 0x1829f6bec
1829fcd2c	str s8,[x19, #0x1f4]
1829fcd30	ldrb w8,[x19, #0x966]
1829fcd34	tbz w8,#0x0,0x1829fcd8c
1829fcd38	fmov s0,0x3f800000
1829fcd3c	fcmp s8,s0
1829fcd40	fcsel s0,s0,s8,gt
1829fcd44	fcmp s8,#0.0
1829fcd48	movi v1.2D,#0x0
1829fcd4c	fcsel s0,s1,s0,mi
1829fcd50	mov x0,x20
1829fcd54	mov x1,x19
1829fcd58	ldp x29,x30,[sp, #0x20]
1829fcd5c	ldp x20,x19,[sp, #0x10]
1829fcd60	ldp d9,d8,[sp], #0x30
1829fcd64	autibsp
1829fcd68	eor x16,x30,x30, LSL #0x1
1829fcd6c	tbz x16,#0x3e,0x1829fcd74
1829fcd70	brk #0xc471
1829fcd74	b 0x1829fcd9c
1829fcd78	mov x0,x19
1829fcd7c	mov v0.16B,v8.16B
1829fcd80	mov x1,#0x0
1829fcd84	bl 0x1829f6a08
1829fcd88	str s8,[x19, #0x1f4]
1829fcd8c	ldp x29,x30,[sp, #0x20]
1829fcd90	ldp x20,x19,[sp, #0x10]
1829fcd94	ldp d9,d8,[sp], #0x30
1829fcd98	retab
