1829fe7e0	pacibsp
1829fe7e4	sub sp,sp,#0x180
1829fe7e8	stp d9,d8,[sp, #0x110]
1829fe7ec	stp x28,x27,[sp, #0x120]
1829fe7f0	stp x26,x25,[sp, #0x130]
1829fe7f4	stp x24,x23,[sp, #0x140]
1829fe7f8	stp x22,x21,[sp, #0x150]
1829fe7fc	stp x20,x19,[sp, #0x160]
1829fe800	stp x29,x30,[sp, #0x170]
1829fe804	add x29,sp,#0x170
1829fe808	adrp x8,0x1e01cc000
1829fe80c	ldr x8,[x8, #0x7f0]
1829fe810	ldr x8,[x8]
1829fe814	stur x8,[x29, #-0x70]
1829fe818	cbz x1,0x1829fef48
1829fe81c	cbz w2,0x1829fef48
1829fe820	mov x20,x1
1829fe824	mov x21,x0
1829fe828	frintm s3,s0
1829fe82c	frintm s4,s1
1829fe830	fabs s1,s3
1829fe834	fabs s0,s4
1829fe838	fmov s2,0x3f800000
1829fe83c	fcmp s1,s2
1829fe840	fccmp s0,s2,#0x0,mi
1829fe844	b.mi 0x1829fe8dc
1829fe848	movi v2.2S,#0x4f, LSL #24
1829fe84c	fcmp s1,s2
1829fe850	movi v1.2S,#0x4f, LSL #24
1829fe854	fccmp s0,s1,#0x0,le
1829fe858	b.gt 0x1829fef48
1829fe85c	mov x23,x3
1829fe860	stp q4,q3,[sp, #0x20]
1829fe864	mov x19,#0x0
1829fe868	orr x8,xzr,#-0x5555555555555556
1829fe86c	stp xzr,x8,[sp, #0x48]
1829fe870	str xzr,[sp, #0x40]
1829fe874	mov w8,#0x20
1829fe878	str w8,[sp, #0x50]
1829fe87c	mov w22,w2
1829fe880	ldr w0,[x20, x19, LSL #0x2]
1829fe884	bl 0x1829ef0e4
1829fe888	cbz x0,0x1829fe898
1829fe88c	mov x1,x0
1829fe890	add x0,sp,#0x40
1829fe894	bl 0x18296ed48
1829fe898	add x19,x19,#0x1
1829fe89c	subs x22,x22,#0x1
1829fe8a0	b.ne 0x1829fe880
1829fe8a4	ldr w22,[sp, #0x48]
1829fe8a8	cbz w22,0x1829fe9bc
1829fe8ac	movi v0.16B,#0xaa
1829fe8b0	stp q0,q0,[x29, #-0x90]
1829fe8b4	cmp w22,#0x21
1829fe8b8	b.cc 0x1829fe9c8
1829fe8bc	sxtw x0,w22
1829fe8c0	mov x1,#0x4924
1829fe8c4	movk x1,#0x7777, LSL #16
1829fe8c8	movk x1,#0x40, LSL #32
1829fe8cc	movk x1,#0x100, LSL #48
1829fe8d0	bl 0x18806c4f0
1829fe8d4	str x0,[sp, #0x10]
1829fe8d8	b 0x1829fe9d0
1829fe8dc	mov x24,#0x0
1829fe8e0	mov x23,#0x0
1829fe8e4	mov w25,w2
1829fe8e8	mov x19,#0xd6d6
1829fe8ec	movk x19,#0xbd48, LSL #16
1829fe8f0	movk x19,#0x40, LSL #32
1829fe8f4	movk x19,#0xa, LSL #48
1829fe8f8	ldr w0,[x20, x24, LSL #0x2]
1829fe8fc	bl 0x1829ef0e4
1829fe900	cbz x0,0x1829fe91c
1829fe904	mov x22,x0
1829fe908	mov w0,#0x10
1829fe90c	mov x1,x19
1829fe910	bl 0x18806c4f0
1829fe914	stp x22,x23,[x0]
1829fe918	mov x23,x0
1829fe91c	add x24,x24,#0x1
1829fe920	subs x25,x25,#0x1
1829fe924	b.ne 0x1829fe8f8
1829fe928	cbz x23,0x1829fe968
1829fe92c	mov x8,#0x0
1829fe930	mov x19,x23
1829fe934	ldr x23,[x23, #0x8]
1829fe938	str x8,[x19, #0x8]
1829fe93c	mov x8,x19
1829fe940	cbnz x23,0x1829fe930
1829fe944	mov x0,x21
1829fe948	mov x1,x19
1829fe94c	bl 0x1829fd2b0
1829fe950	ldr x20,[x19, #0x8]
1829fe954	mov x0,x19
1829fe958	bl 0x18806c3d0
1829fe95c	mov x19,x20
1829fe960	cbnz x20,0x1829fe950
1829fe964	b 0x1829fef48
1829fe968	ldur x8,[x29, #-0x70]
1829fe96c	adrp x9,0x1e01cc000
1829fe970	ldr x9,[x9, #0x7f0]
1829fe974	ldr x9,[x9]
1829fe978	cmp x9,x8
1829fe97c	b.ne 0x1829fef84
1829fe980	mov x0,x21
1829fe984	mov x1,#0x0
1829fe988	ldp x29,x30,[sp, #0x170]
1829fe98c	ldp x20,x19,[sp, #0x160]
1829fe990	ldp x22,x21,[sp, #0x150]
1829fe994	ldp x24,x23,[sp, #0x140]
1829fe998	ldp x26,x25,[sp, #0x130]
1829fe99c	ldp x28,x27,[sp, #0x120]
1829fe9a0	ldp d9,d8,[sp, #0x110]
1829fe9a4	add sp,sp,#0x180
1829fe9a8	autibsp
1829fe9ac	eor x16,x30,x30, LSL #0x1
1829fe9b0	tbz x16,#0x3e,0x1829fe9b8
1829fe9b4	brk #0xc471
1829fe9b8	b 0x1829fd2b0
1829fe9bc	ldr x0,[sp, #0x40]
1829fe9c0	bl 0x18806c3d0
1829fe9c4	b 0x1829fef48
1829fe9c8	sub x8,x29,#0x90
1829fe9cc	str x8,[sp, #0x10]
1829fe9d0	ldr q1,[sp, #0x30]
1829fe9d4	str x23,[sp]
1829fe9d8	cmp w22,#0x2
1829fe9dc	b.lt 0x1829fea04
1829fe9e0	ldr x0,[sp, #0x40]
1829fe9e4	adrp x16,0x182a00000
1829fe9e8	add x16,x16,#0x58c
1829fe9ec	paciza x16
1829fe9f0	mov x3,x16
1829fe9f4	mov x1,x22
1829fe9f8	mov w2,#0x8
1829fe9fc	bl 0x188077520
1829fea00	ldr q1,[sp, #0x30]
1829fea04	mov x28,#0x0
1829fea08	str wzr,[sp, #0xc]
1829fea0c	fcvt d8,s1
1829fea10	ldr q0,[sp, #0x20]
1829fea14	fcvt d9,s0
1829fea18	ldr x8,[sp, #0x40]
1829fea1c	str x8,[sp, #0x18]
1829fea20	dup v0.4S,v0.S[0x0]
1829fea24	dup v1.4S,v1.S[0x0]
1829fea28	stp q1,q0,[sp, #0x20]
1829fea2c	ldr x8,[sp, #0x18]
1829fea30	ldr x23,[x8, x28, LSL #0x3]
1829fea34	cbz x23,0x1829fed5c
1829fea38	ldr x24,[x23, #0x180]
1829fea3c	bl 0x182abaa20
1829fea40	ldr x16,[x0]
1829fea44	mov x17,x0
1829fea48	movk x17,#0x80ec, LSL #48
1829fea4c	autda x16,x17
1829fea50	ldr x8,[x16, #0x68]!
1829fea54	movk x16,#0x2b9e, LSL #48
1829fea58	blraa x8,x16
1829fea5c	stp xzr,xzr,[x29, #-0xa0]
1829fea60	stur xzr,[x29, #-0xa8]
1829fea64	ldp x1,x2,[x0]
1829fea68	sub x8,x2,x1
1829fea6c	asr x3,x8,#0x4
1829fea70	sub x0,x29,#0xa8
1829fea74	bl 0x1826fd95c
1829fea78	ldp x9,x8,[x29, #-0xa8]
1829fea7c	sub x8,x8,x9
1829fea80	cmp x8,#0x10
1829fea84	b.ne 0x1829fea9c
1829fea88	sub x0,x29,#0xa8
1829fea8c	bl 0x1826fda70
1829fea90	ldr x8,[sp, #0x10]
1829fea94	strb wzr,[x8, x28]
1829fea98	b 0x1829febf8
1829fea9c	mov x0,x24
1829feaa0	bl 0x18807f0b0
1829feaa4	fadd d4,d0,d8
1829feaa8	stp d0,d1,[sp, #0xa8]
1829feaac	stp d2,d3,[sp, #0xb8]
1829feab0	fadd d0,d1,d9
1829feab4	stp d4,d0,[sp, #0x88]
1829feab8	stp d2,d3,[sp, #0x98]
1829feabc	orr x19,xzr,#-0x5555555555555556
1829feac0	stp x19,x19,[sp, #0x78]
1829feac4	str x19,[sp, #0x70]
1829feac8	bl 0x182abaa20
1829feacc	ldr x16,[x0]
1829fead0	mov x17,x0
1829fead4	movk x17,#0x80ec, LSL #48
1829fead8	autda x16,x17
1829feadc	ldr x9,[x16, #0xd8]!
1829feae0	add x8,sp,#0x70
1829feae4	add x1,sp,#0xa8
1829feae8	movk x16,#0x2511, LSL #48
1829feaec	blraa x9,x16
1829feaf0	stp x19,x19,[sp, #0x60]
1829feaf4	str x19,[sp, #0x58]
1829feaf8	bl 0x182abaa20
1829feafc	ldr x16,[x0]
1829feb00	mov x17,x0
1829feb04	movk x17,#0x80ec, LSL #48
1829feb08	autda x16,x17
1829feb0c	ldr x9,[x16, #0xd8]!
1829feb10	add x8,sp,#0x58
1829feb14	add x1,sp,#0x88
1829feb18	movk x16,#0x2511, LSL #48
1829feb1c	blraa x9,x16
1829feb20	ldp x8,x9,[sp, #0x70]
1829feb24	sub x10,x9,x8
1829feb28	ldp x12,x11,[sp, #0x58]
1829feb2c	sub x11,x11,x12
1829feb30	cmp x10,x11
1829feb34	b.ne 0x1829febbc
1829feb38	cmp x9,x8
1829feb3c	b.eq 0x1829febb4
1829feb40	mov x9,#0x0
1829feb44	mov w25,#0x1
1829feb48	lsl x19,x9,#0x4
1829feb4c	ldr x0,[x8, x19#0x0]
1829feb50	ldr x16,[x0]
1829feb54	mov x17,x0
1829feb58	movk x17,#0xc333, LSL #48
1829feb5c	autda x16,x17
1829feb60	ldr x8,[x16, #0x28]!
1829feb64	movk x16,#0x1608, LSL #48
1829feb68	blraa x8,x16
1829feb6c	mov x24,x0
1829feb70	ldr x8,[sp, #0x58]
1829feb74	ldr x0,[x8, x19#0x0]
1829feb78	ldr x16,[x0]
1829feb7c	mov x17,x0
1829feb80	movk x17,#0xc333, LSL #48
1829feb84	autda x16,x17
1829feb88	ldr x8,[x16, #0x28]!
1829feb8c	movk x16,#0x1608, LSL #48
1829feb90	blraa x8,x16
1829feb94	cmp w24,w0
1829feb98	b.ne 0x1829febbc
1829feb9c	mov w9,w25
1829feba0	ldp x8,x10,[sp, #0x70]
1829feba4	sub x10,x10,x8
1829feba8	add w25,w25,#0x1
1829febac	cmp x9,x10, ASR #0x4
1829febb0	b.cc 0x1829feb48
1829febb4	mov w19,#0x0
1829febb8	b 0x1829febc0
1829febbc	mov w19,#0x1
1829febc0	add x0,sp,#0x58
1829febc4	bl 0x1826fda70
1829febc8	add x0,sp,#0x70
1829febcc	bl 0x1826fda70
1829febd0	sub x0,x29,#0xa8
1829febd4	bl 0x1826fda70
1829febd8	ldr x8,[sp, #0x10]
1829febdc	strb w19,[x8, x28]
1829febe0	cbz w19,0x1829febf8
1829febe4	ldrb w8,[x23, #0x83]
1829febe8	and w8,w8,#0x2
1829febec	ldr w9,[sp, #0xc]
1829febf0	orr w9,w9,w8, LSR #0x1
1829febf4	str w9,[sp, #0xc]
1829febf8	ldr x8,[x23, #0x438]
1829febfc	cbz x8,0x1829fec0c
1829fec00	mov x0,x23
1829fec04	mov x1,x21
1829fec08	bl 0x182872f04
1829fec0c	mov x0,x23
1829fec10	bl 0x1828b119c
1829fec14	mov x24,x0
1829fec18	ldrb w8,[x23, #0x965]
1829fec1c	tbnz w8,#0x0,0x1829fec7c
1829fec20	ldr x8,[x23, #0x8b0]
1829fec24	cbz x8,0x1829fec7c
1829fec28	ldr w25,[x8]
1829fec2c	cmp w25,#0x1
1829fec30	ldp q3,q2,[sp, #0x20]
1829fec34	b.lt 0x1829fec6c
1829fec38	mov x20,#0x0
1829fec3c	add x19,x8,#0x20
1829fec40	add x8,x20,x20, LSL #0x3
1829fec44	add x0,x19,x8, LSL #0x5
1829fec48	ldp q0,q1,[x0]
1829fec4c	fadd v0.4S,v3.4S,v0.4S
1829fec50	fadd v1.4S,v2.4S,v1.4S
1829fec54	stp q0,q1,[x0]
1829fec58	bl 0x1828517fc
1829fec5c	ldp q3,q2,[sp, #0x20]
1829fec60	add x20,x20,#0x1
1829fec64	subs x25,x25,#0x1
1829fec68	b.ne 0x1829fec40
1829fec6c	ldr x0,[x23, #0x8b8]
1829fec70	cbz x0,0x1829fec7c
1829fec74	bl 0x18806c3d0
1829fec78	str xzr,[x23, #0x8b8]
1829fec7c	mov x25,#0x0
1829fec80	add x26,x23,#0x3f0
1829fec84	ldr x8,[x26, x25, LSL #0x3]
1829fec88	ldp q3,q2,[sp, #0x20]
1829fec8c	cbz x8,0x1829fecd0
1829fec90	ldr w20,[x8]
1829fec94	cmp w20,#0x1
1829fec98	b.lt 0x1829fecd0
1829fec9c	mov x19,#0x0
1829feca0	add x27,x8,#0x20
1829feca4	add x8,x19,x19, LSL #0x3
1829feca8	add x0,x27,x8, LSL #0x5
1829fecac	ldp q0,q1,[x0]
1829fecb0	fadd v0.4S,v3.4S,v0.4S
1829fecb4	fadd v1.4S,v2.4S,v1.4S
1829fecb8	stp q0,q1,[x0]
1829fecbc	bl 0x1828517fc
1829fecc0	ldp q3,q2,[sp, #0x20]
1829fecc4	add x19,x19,#0x1
1829fecc8	subs x20,x20,#0x1
1829feccc	b.ne 0x1829feca4
1829fecd0	add x25,x25,#0x1
1829fecd4	cmp x25,#0x9
1829fecd8	b.ne 0x1829fec84
1829fecdc	ldr x0,[x23, #0x180]
1829fece0	mov v0.16B,v8.16B
1829fece4	mov v1.16B,v9.16B
1829fece8	bl 0x18807eff0
1829fecec	mov x25,x0
1829fecf0	mov x0,x23
1829fecf4	mov x1,x25
1829fecf8	bl 0x1829f0fa0
1829fecfc	cbz x25,0x1829fed08
1829fed00	mov x0,x25
1829fed04	bl 0x188073780
1829fed08	mov x0,x23
1829fed0c	bl 0x1828b119c
1829fed10	cbz x0,0x1829fed40
1829fed14	mov x25,x0
1829fed18	mov x0,x24
1829fed1c	mov x1,x25
1829fed20	bl 0x18807efc0
1829fed24	mov x26,x0
1829fed28	cbz x24,0x1829fed34
1829fed2c	mov x0,x24
1829fed30	bl 0x188073780
1829fed34	mov x0,x25
1829fed38	bl 0x188073780
1829fed3c	mov x24,x26
1829fed40	mov x0,x21
1829fed44	mov x1,x23
1829fed48	mov x2,x24
1829fed4c	bl 0x182782488
1829fed50	cbz x24,0x1829fed5c
1829fed54	mov x0,x24
1829fed58	bl 0x188073780
1829fed5c	add x28,x28,#0x1
1829fed60	cmp x28,x22
1829fed64	b.cc 0x1829fea2c
1829fed68	adrp x2,0x1e226c000
1829fed6c	add x2,x2,#0xc90
1829fed70	mov x0,x21
1829fed74	mov w1,#0x0
1829fed78	bl 0x18291aca4
1829fed7c	mov x19,#0x0
1829fed80	mov w23,#0x1
1829fed84	adrp x24,0x1eb127000
1829fed88	mov x25,#-0x1
1829fed8c	ldr x20,[sp]
1829fed90	ldr x8,[sp, #0x40]
1829fed94	ldr x21,[x8, x19, LSL #0x3]
1829fed98	cbz x21,0x1829feeec
1829fed9c	ldrb w8,[x21, #0x963]
1829feda0	tbz w8,#0x2,0x1829feeec
1829feda4	ldr x8,[x21, #0x90]
1829feda8	add x8,x8,#0x4
1829fedac	ldaddal w23,w8,[x8]
1829fedb0	ldr x8,[x21, #0x30]
1829fedb4	cbz x8,0x1829feec0
1829fedb8	ldr x8,[x24, #0x458]
1829fedbc	cbz x8,0x1829fedd0
1829fedc0	ldr x8,[x8, #0x20]
1829fedc4	cbz x8,0x1829fedd0
1829fedc8	ldr x22,[x8, #0xd8]
1829fedcc	b 0x1829fedd4
1829fedd0	mov x22,#0x0
1829fedd4	ldr x8,[x21, #0x260]
1829fedd8	cbz x8,0x1829fee24
1829feddc	ldrb w8,[x8, #0x10]
1829fede0	tbz w8,#0x2,0x1829fee24
1829fede4	mov x0,x21
1829fede8	bl 0x182a2cb14
1829fedec	cbz x0,0x1829fee24
1829fedf0	mov x8,x0
1829fedf4	ldr x0,[x0, #0x48]
1829fedf8	cbz x0,0x1829fee24
1829fedfc	ldr x9,[x0, #0xa8]
1829fee00	cbz x9,0x1829fee24
1829fee04	ldr x8,[x8]
1829fee08	ldr x10,[x9]
1829fee0c	cmp x10,x8
1829fee10	b.eq 0x1829fee20
1829fee14	ldr x9,[x9, #0x8]
1829fee18	cbnz x9,0x1829fee08
1829fee1c	b 0x1829fee24
1829fee20	bl 0x182933e68
1829fee24	mov x0,x21
1829fee28	mov x1,x20
1829fee2c	bl 0x18293cedc
1829fee30	ldr w8,[x22, #0x25c]
1829fee34	ldr w9,[x21]
1829fee38	cmp w8,w9
1829fee3c	b.ne 0x1829feeb0
1829fee40	ldr x8,[x24, #0x458]
1829fee44	cbz x8,0x1829fee58
1829fee48	ldr x8,[x8, #0x20]
1829fee4c	cbz x8,0x1829fee58
1829fee50	ldr x22,[x8, #0xd8]
1829fee54	b 0x1829fee5c
1829fee58	mov x22,#0x0
1829fee5c	stp x25,x25,[sp, #0xa8]
1829fee60	add x0,sp,#0xa8
1829fee64	bl 0x18286c5f8
1829fee68	cbnz w0,0x1829feeb0
1829fee6c	ldp d8,d9,[sp, #0xa8]
1829fee70	mov x0,x21
1829fee74	bl 0x182932620
1829fee78	mov v4.16B,v0.16B
1829fee7c	mov v5.16B,v1.16B
1829fee80	mov v6.16B,v2.16B
1829fee84	mov v7.16B,v3.16B
1829fee88	mov x0,x21
1829fee8c	mov v0.16B,v8.16B
1829fee90	mov v1.16B,v9.16B
1829fee94	mov w1,#0x0
1829fee98	mov v2.16B,v4.16B
1829fee9c	mov v3.16B,v5.16B
1829feea0	mov v4.16B,v6.16B
1829feea4	mov v5.16B,v7.16B
1829feea8	mov x2,x22
1829feeac	bl 0x18288ed80
1829feeb0	mov x0,x21
1829feeb4	bl 0x1827b5a60
1829feeb8	mov x0,x21
1829feebc	bl 0x1827aaef4
1829feec0	ldr x8,[sp, #0x10]
1829feec4	ldrb w8,[x8, x19]
1829feec8	cmp w8,#0x1
1829feecc	b.ne 0x1829feedc
1829feed0	mov x0,x21
1829feed4	mov w1,#0x325
1829feed8	bl 0x182915c50
1829feedc	mov x0,x21
1829feee0	mov w1,#0x326
1829feee4	bl 0x182915c50
1829feee8	ldr w22,[sp, #0x48]
1829feeec	add x19,x19,#0x1
1829feef0	cmp x19,w22, UXTW 
1829feef4	b.cc 0x1829fed90
1829feef8	bl 0x182a7af34
1829feefc	mov w8,#0x1
1829fef00	strb w8,[x0, #0x58]
1829fef04	bl 0x182a79c0c
1829fef08	ldr x0,[sp, #0x40]
1829fef0c	bl 0x18806c3d0
1829fef10	sub x8,x29,#0x90
1829fef14	ldr x9,[sp, #0x10]
1829fef18	cmp x8,x9
1829fef1c	cset w8,ne
1829fef20	cbz x9,0x1829fef30
1829fef24	tbz w8,#0x0,0x1829fef30
1829fef28	ldr x0,[sp, #0x10]
1829fef2c	bl 0x18806c3d0
1829fef30	ldr w8,[sp, #0xc]
1829fef34	tbz w8,#0x0,0x1829fef48
1829fef38	mov x0,#0x0
1829fef3c	mov x1,#0x0
1829fef40	mov w2,#0x1
1829fef44	bl 0x1829f2058
1829fef48	ldur x8,[x29, #-0x70]
1829fef4c	adrp x9,0x1e01cc000
1829fef50	ldr x9,[x9, #0x7f0]
1829fef54	ldr x9,[x9]
1829fef58	cmp x9,x8
1829fef5c	b.ne 0x1829fef84
1829fef60	ldp x29,x30,[sp, #0x170]
1829fef64	ldp x20,x19,[sp, #0x160]
1829fef68	ldp x22,x21,[sp, #0x150]
1829fef6c	ldp x24,x23,[sp, #0x140]
1829fef70	ldp x26,x25,[sp, #0x130]
1829fef74	ldp x28,x27,[sp, #0x120]
1829fef78	ldp d9,d8,[sp, #0x110]
1829fef7c	add sp,sp,#0x180
1829fef80	retab
1829fef84	bl 0x18806c140
