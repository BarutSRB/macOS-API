1829ee660	pacibsp
1829ee664	sub sp,sp,#0x130
1829ee668	stp d9,d8,[sp, #0xc0]
1829ee66c	stp x28,x27,[sp, #0xd0]
1829ee670	stp x26,x25,[sp, #0xe0]
1829ee674	stp x24,x23,[sp, #0xf0]
1829ee678	stp x22,x21,[sp, #0x100]
1829ee67c	stp x20,x19,[sp, #0x110]
1829ee680	stp x29,x30,[sp, #0x120]
1829ee684	add x29,sp,#0x120
1829ee688	mov x19,x1
1829ee68c	mov x20,x0
1829ee690	adrp x8,0x1e01eb000
1829ee694	ldr x8,[x8, #0x5c8]
1829ee698	ldr x8,[x8]
1829ee69c	stur x8,[x29, #-0x70]
1829ee6a0	ldp w8,w27,[x0, #0x24]
1829ee6a4	ldp x24,x22,[x1]
1829ee6a8	cmp w8,#0x1
1829ee6ac	b.ne 0x1829ee6fc
1829ee6b0	cmp x24,x22
1829ee6b4	b.eq 0x1829ee7b0
1829ee6b8	mov w23,#0x0
1829ee6bc	mov x28,#0x0
1829ee6c0	adrp x21,0x182cad000
1829ee6c4	add x21,x21,#0x44f
1829ee6c8	adrp x25,0x182cad000
1829ee6cc	add x25,x25,#0x45b
1829ee6d0	ldr x0,[x24], #0x8
1829ee6d4	mov x1,x21
1829ee6d8	bl 0x18286bd50
1829ee6dc	cmp w0,#0x0
1829ee6e0	csel x28,x25,x28,ne
1829ee6e4	orr w23,w0,w23
1829ee6e8	cmp x24,x22
1829ee6ec	b.ne 0x1829ee6d0
1829ee6f0	tbz w27,#0x0,0x1829ee7bc
1829ee6f4	mov w21,#0x0
1829ee6f8	b 0x1829ee7d8
1829ee6fc	cmp x24,x22
1829ee700	b.eq 0x1829ee730
1829ee704	adrp x21,0x182cad000
1829ee708	add x21,x21,#0x476
1829ee70c	ldr x0,[x24]
1829ee710	mov x1,x21
1829ee714	bl 0x18286bd50
1829ee718	tbnz w0,#0x0,0x1829ee730
1829ee71c	add x24,x24,#0x8
1829ee720	cmp x24,x22
1829ee724	b.ne 0x1829ee70c
1829ee728	mov x24,x22
1829ee72c	b 0x1829ee770
1829ee730	cmp x24,x22
1829ee734	b.eq 0x1829ee770
1829ee738	add x23,x24,#0x8
1829ee73c	cmp x23,x22
1829ee740	b.eq 0x1829ee770
1829ee744	adrp x21,0x182cad000
1829ee748	add x21,x21,#0x476
1829ee74c	ldr x0,[x23]
1829ee750	mov x1,x21
1829ee754	bl 0x18286bd50
1829ee758	tbnz w0,#0x0,0x1829ee764
1829ee75c	ldr x8,[x23]
1829ee760	str x8,[x24], #0x8
1829ee764	add x23,x23,#0x8
1829ee768	cmp x23,x22
1829ee76c	b.ne 0x1829ee74c
1829ee770	ldp x8,x9,[x19]
1829ee774	cmp x24,x9
1829ee778	b.eq 0x1829ee7a8
1829ee77c	sub x10,x24,x8
1829ee780	add x21,x8,x10
1829ee784	sub x8,x9,x24
1829ee788	add x1,x21,x8
1829ee78c	sub x22,x9,x1
1829ee790	mov x0,x21
1829ee794	mov x2,x22
1829ee798	bl 0x18806c560
1829ee79c	add x24,x21,x22
1829ee7a0	str x24,[x19, #0x8]
1829ee7a4	ldr x8,[x19]
1829ee7a8	cmp x8,x24
1829ee7ac	b.eq 0x1829ee9cc
1829ee7b0	mov x28,#0x0
1829ee7b4	mov w23,#0x0
1829ee7b8	tbnz w27,#0x0,0x1829ee6f4
1829ee7bc	mov x0,x20
1829ee7c0	bl 0x1829eb7d8
1829ee7c4	mov x21,x0
1829ee7c8	ldrb w8,[x20, #0x4c]
1829ee7cc	tbnz w8,#0x0,0x1829ee7d8
1829ee7d0	ldrb w8,[x20, #0x50]
1829ee7d4	tbz w8,#0x0,0x1829eea08
1829ee7d8	ldrb w8,[x20, #0x4c]
1829ee7dc	tbz w8,#0x0,0x1829ee810
1829ee7e0	ldrb w8,[x20, #0x51]
1829ee7e4	tbnz w8,#0x0,0x1829ee838
1829ee7e8	stp xzr,xzr,[sp, #0x40]
1829ee7ec	str xzr,[sp, #0x50]
1829ee7f0	add x2,sp,#0x40
1829ee7f4	mov x0,x20
1829ee7f8	mov w1,#0xfffffffe
1829ee7fc	bl 0x1829ebe60
1829ee800	cbnz w0,0x1829ee838
1829ee804	mov w8,#0x1
1829ee808	strb w8,[x20, #0x51]
1829ee80c	b 0x1829ee838
1829ee810	ldrb w9,[x20, #0x4d]
1829ee814	ldrb w8,[x20, #0x4e]
1829ee818	tbz w9,#0x0,0x1829ee824
1829ee81c	cbnz w8,0x1829ee7e0
1829ee820	b 0x1829ee838
1829ee824	tbnz w8,#0x0,0x1829ee7e0
1829ee828	ldrb w8,[x20, #0x4f]
1829ee82c	tbnz w8,#0x0,0x1829ee838
1829ee830	ldrb w8,[x20, #0x50]
1829ee834	tbz w8,#0x0,0x1829eeaf0
1829ee838	ldrb w8,[x20, #0x4d]
1829ee83c	tbnz w8,#0x0,0x1829ee84c
1829ee840	ldrb w8,[x20, #0x4f]
1829ee844	cmp w8,#0x1
1829ee848	b.ne 0x1829ee87c
1829ee84c	ldrb w8,[x20, #0x52]
1829ee850	tbnz w8,#0x0,0x1829ee87c
1829ee854	stp xzr,xzr,[sp, #0x40]
1829ee858	str xzr,[sp, #0x50]
1829ee85c	add x2,sp,#0x40
1829ee860	mov x0,x20
1829ee864	mov w1,#0xffffffff
1829ee868	bl 0x1829ebe60
1829ee86c	cbnz w0,0x1829ee87c
1829ee870	mov w8,#0x1
1829ee874	strb w8,[x20, #0x52]
1829ee878	strb w8,[x20, #0x4d]
1829ee87c	ldrb w8,[x20, #0x50]
1829ee880	cmp w8,#0x1
1829ee884	b.ne 0x1829ee8bc
1829ee888	ldrb w8,[x20, #0x4d]
1829ee88c	tbnz w8,#0x0,0x1829ee8bc
1829ee890	ldrb w8,[x20, #0x53]
1829ee894	tbnz w8,#0x0,0x1829ee8bc
1829ee898	stp xzr,xzr,[sp, #0x40]
1829ee89c	str xzr,[sp, #0x50]
1829ee8a0	add x2,sp,#0x40
1829ee8a4	mov x0,x20
1829ee8a8	mov w1,#0xffffffff
1829ee8ac	bl 0x1829ebe60
1829ee8b0	cbnz w0,0x1829ee8bc
1829ee8b4	mov w8,#0x1
1829ee8b8	strb w8,[x20, #0x53]
1829ee8bc	mov w21,#0x0
1829ee8c0	adrp x8,0x182cb7000
1829ee8c4	add x8,x8,#0xaf2
1829ee8c8	cmp x28,#0x0
1829ee8cc	csel x28,x8,x28,eq
1829ee8d0	mov w22,#0x1
1829ee8d4	tbnz w21,#0x0,0x1829ee998
1829ee8d8	cbz w22,0x1829ee998
1829ee8dc	ldrb w8,[x20, #0x104]
1829ee8e0	tbz w8,#0x0,0x1829ee998
1829ee8e4	tbnz w27,#0x0,0x1829ee998
1829ee8e8	ldp x8,x9,[x19]
1829ee8ec	cmp x8,x9
1829ee8f0	b.eq 0x1829ee900
1829ee8f4	ldr x8,[x8]
1829ee8f8	ldr w23,[x8, #0x8]
1829ee8fc	b 0x1829ee904
1829ee900	mov w23,#0x0
1829ee904	adrp x8,0x1ed96f000
1829ee908	ldr x21,[x8, #0xf68]
1829ee90c	mov x0,x21
1829ee910	mov w1,#0x0
1829ee914	bl 0x1880770b0
1829ee918	cbz w0,0x1829ee998
1829ee91c	ldr w8,[x20, #0x20]
1829ee920	adrp x9,0x182cbb000
1829ee924	add x9,x9,#0xfe4
1829ee928	cmp x28,#0x0
1829ee92c	csel x9,x9,x28,eq
1829ee930	mov w10,#0x1
1829ee934	lsl x10,x10,x23
1829ee938	ldr x11,[x20, #0x30]
1829ee93c	adrp x12,0x182c5d000
1829ee940	ldr d0,[x12, #0x168]
1829ee944	str s0,[sp, #0x40]
1829ee948	str w8,[sp, #0x44]
1829ee94c	mov w8,#0x820
1829ee950	strh w8,[sp, #0x48]
1829ee954	stur x9,[sp, #0x4a]
1829ee958	mov w8,#0x400
1829ee95c	strh w8,[sp, #0x52]
1829ee960	str w23,[sp, #0x54]
1829ee964	strh w8,[sp, #0x58]
1829ee968	stur w10,[sp, #0x5a]
1829ee96c	strh w8,[sp, #0x5e]
1829ee970	str w11,[sp, #0x60]
1829ee974	adrp x0,0x1826b0000
1829ee978	add x0,x0,#0x0
1829ee97c	adrp x3,0x182d00000
1829ee980	add x3,x3,#0x6b9
1829ee984	add x4,sp,#0x40
1829ee988	mov x1,x21
1829ee98c	mov w2,#0x0
1829ee990	mov w5,#0x24
1829ee994	bl 0x188075f70
1829ee998	orr w8,w22,w27
1829ee99c	tbz w8,#0x0,0x1829ee9cc
1829ee9a0	ldp w21,w20,[x20, #0x20]
1829ee9a4	add x0,sp,#0x10
1829ee9a8	mov x1,x19
1829ee9ac	bl 0x182840698
1829ee9b0	add x2,sp,#0x10
1829ee9b4	mov x0,x21
1829ee9b8	mov x1,x20
1829ee9bc	bl 0x1829ee454
1829ee9c0	ldr x0,[sp, #0x10]
1829ee9c4	cbz x0,0x1829ee9cc
1829ee9c8	bl 0x1880808d0
1829ee9cc	ldur x8,[x29, #-0x70]
1829ee9d0	adrp x9,0x1e01eb000
1829ee9d4	ldr x9,[x9, #0x5c8]
1829ee9d8	ldr x9,[x9]
1829ee9dc	cmp x9,x8
1829ee9e0	b.ne 0x1829ef0ec
1829ee9e4	ldp x29,x30,[sp, #0x120]
1829ee9e8	ldp x20,x19,[sp, #0x110]
1829ee9ec	ldp x22,x21,[sp, #0x100]
1829ee9f0	ldp x24,x23,[sp, #0xf0]
1829ee9f4	ldp x26,x25,[sp, #0xe0]
1829ee9f8	ldp x28,x27,[sp, #0xd0]
1829ee9fc	ldp d9,d8,[sp, #0xc0]
1829eea00	add sp,sp,#0x130
1829eea04	retab
1829eea08	ldp w8,w9,[x20, #0x40]
1829eea0c	cmp w8,w9
1829eea10	b.eq 0x1829ee7d8
1829eea14	adrp x24,0x1eb1e4000
1829eea18	ldr d0,[x24, #0x2f0]
1829eea1c	fcmp d0,#0.0
1829eea20	b.eq 0x1829ee7d8
1829eea24	ldr d0,[x20, #0xd0]
1829eea28	fcmp d0,#0.0
1829eea2c	b.eq 0x1829ee7d8
1829eea30	bl 0x182713924
1829eea34	ldr d1,[x20, #0xd0]
1829eea38	fsub d8,d0,d1
1829eea3c	ldr d0,[x24, #0x2f0]
1829eea40	fcmp d8,d0
1829eea44	b.lt 0x1829ee7d8
1829eea48	mov w8,#0x1
1829eea4c	strb w8,[x20, #0x4c]
1829eea50	ldr w1,[x20, #0x20]
1829eea54	ldrb w2,[x20, #0x24]
1829eea58	ldr w3,[x20, #0x98]
1829eea5c	mov w0,#0x2
1829eea60	mov v0.16B,v8.16B
1829eea64	bl 0x18271a9e0
1829eea68	mov x0,x20
1829eea6c	bl 0x1829ee3b8
1829eea70	ldrb w8,[x20, #0x104]
1829eea74	cmp w8,#0x1
1829eea78	b.ne 0x1829eeae4
1829eea7c	adrp x8,0x1ed96f000
1829eea80	ldr x22,[x8, #0xf68]
1829eea84	mov x0,x22
1829eea88	mov w1,#0x0
1829eea8c	bl 0x1880770b0
1829eea90	cbz w0,0x1829eeae4
1829eea94	ldr w8,[x20, #0x20]
1829eea98	ldr x9,[x24, #0x2f0]
1829eea9c	adrp x10,0x182c5d000
1829eeaa0	ldr d0,[x10, #0x458]
1829eeaa4	str s0,[sp, #0x40]
1829eeaa8	str w8,[sp, #0x44]
1829eeaac	mov w8,#0x800
1829eeab0	strh w8,[sp, #0x48]
1829eeab4	stur d8,[sp, #0x4a]
1829eeab8	strh w8,[sp, #0x52]
1829eeabc	stur x9,[sp, #0x54]
1829eeac0	adrp x0,0x1826b0000
1829eeac4	add x0,x0,#0x0
1829eeac8	adrp x3,0x182d00000
1829eeacc	add x3,x3,#0x693
1829eead0	add x4,sp,#0x40
1829eead4	mov x1,x22
1829eead8	mov w2,#0x0
1829eeadc	mov w5,#0x1c
1829eeae0	bl 0x188075f70
1829eeae4	adrp x28,0x182cad000
1829eeae8	add x28,x28,#0x465
1829eeaec	b 0x1829ee7d8
1829eeaf0	tbz w23,#0x0,0x1829eeafc
1829eeaf4	mov w21,#0x0
1829eeaf8	b 0x1829ee8d0
1829eeafc	stp xzr,xzr,[sp, #0x28]
1829eeb00	str xzr,[sp, #0x38]
1829eeb04	adrp x8,0x1eb1f1000
1829eeb08	ldr x8,[x8, #0x238]
1829eeb0c	cmn x8,#0x1
1829eeb10	b.ne 0x1829ef0d4
1829eeb14	adrp x8,0x1eb1f1000
1829eeb18	ldr w8,[x8, #0x240]
1829eeb1c	str w8,[sp, #0x8]
1829eeb20	tbz w27,#0x0,0x1829eeb3c
1829eeb24	ldur q0,[x20, #0xa4]
1829eeb28	ldur q1,[x20, #0xb4]
1829eeb2c	stp q0,q1,[sp, #0x40]
1829eeb30	add x0,sp,#0x40
1829eeb34	bl 0x182738940
1829eeb38	mov x21,x0
1829eeb3c	cmp w21,#0x1
1829eeb40	b.eq 0x1829eeb58
1829eeb44	cbnz w21,0x1829eeb60
1829eeb48	ldr w8,[x20, #0xc4]
1829eeb4c	cmp w8,#0x1
1829eeb50	cset w24,eq
1829eeb54	b 0x1829eeb64
1829eeb58	mov w24,#0x1
1829eeb5c	b 0x1829eeb64
1829eeb60	mov w24,#0x0
1829eeb64	ldp x25,x26,[x19]
1829eeb68	cmp x25,x26
1829eeb6c	b.eq 0x1829eee88
1829eeb70	mov x21,#0x0
1829eeb74	str x26,[sp]
1829eeb78	ldr x22,[x25]
1829eeb7c	ldr w23,[x22, #0x80]
1829eeb80	and w9,w23,#0xbfffffff
1829eeb84	str w9,[x22, #0x80]
1829eeb88	ldr w8,[x22, #0x8]
1829eeb8c	tbnz w27,#0x0,0x1829eeba4
1829eeb90	ldr w10,[x20, #0x24]
1829eeb94	and w11,w8,#0xfffffffe
1829eeb98	cmp w10,#0x1
1829eeb9c	ccmp w11,#0xa,#0x0,ls
1829eeba0	b.eq 0x1829eebc8
1829eeba4	cmp w8,#0x1d
1829eeba8	b.ne 0x1829eebe0
1829eebac	ldr w10,[x22, #0x88]
1829eebb0	cmp w10,#0x3f
1829eebb4	b.ne 0x1829eebe0
1829eebb8	ldrb w11,[x20, #0x100]
1829eebbc	mov x10,x9
1829eebc0	tbz w11,#0x3,0x1829eebd8
1829eebc4	b 0x1829eebe0
1829eebc8	ldrh w11,[x22, #0x90]
1829eebcc	mov x10,x23
1829eebd0	cmp w11,#0x7f
1829eebd4	b.ne 0x1829eebe0
1829eebd8	orr w9,w10,#0x40000000
1829eebdc	str w9,[x22, #0x80]
1829eebe0	mov w10,#0x1
1829eebe4	lsl x10,x10,x8
1829eebe8	ldr w11,[x20, #0x30]
1829eebec	and w11,w10,w11
1829eebf0	and x10,x10,#0xc00
1829eebf4	cmp w11,#0x0
1829eebf8	ccmp x10,#0x0,#0x4,ne
1829eebfc	b.eq 0x1829eeccc
1829eec00	ldr w10,[x20, #0x100]
1829eec04	ldr w11,[sp, #0x8]
1829eec08	tst w10,w11
1829eec0c	b.eq 0x1829eec94
1829eec10	tbz w10,#0x2,0x1829eeccc
1829eec14	adrp x10,0x1eb1ef000
1829eec18	ldr x10,[x10, #0x8c0]
1829eec1c	cbz x10,0x1829eeccc
1829eec20	ldr x10,[x10, #0x20]
1829eec24	cbz x10,0x1829eeccc
1829eec28	ldr x10,[x10, #0xd0]
1829eec2c	cbz x10,0x1829eeccc
1829eec30	ldr x10,[x10, #0x8]
1829eec34	cbz x10,0x1829eeccc
1829eec38	ldr x10,[x10]
1829eec3c	ldrb w10,[x10, #0x2a]
1829eec40	cmp w10,#0x1
1829eec44	b.ne 0x1829eeccc
1829eec48	ldrh w10,[x22, #0x90]
1829eec4c	sub w11,w10,#0x60
1829eec50	cmp w11,#0x1e
1829eec54	b.hi 0x1829eec70
1829eec58	mov w12,#0x1
1829eec5c	lsl w11,w12,w11
1829eec60	mov w12,#0xaabf
1829eec64	movk w12,#0x7d42, LSL #16
1829eec68	tst w11,w12
1829eec6c	b.ne 0x1829eeccc
1829eec70	cmp w10,#0x35
1829eec74	b.hi 0x1829eecc4
1829eec78	mov w11,#0x1
1829eec7c	lsl x10,x11,x10
1829eec80	mov x11,#0x1000000000
1829eec84	movk x11,#0x2b, LSL #48
1829eec88	tst x10,x11
1829eec8c	b.eq 0x1829eecc4
1829eec90	b 0x1829eeccc
1829eec94	adrp x10,0x1eb1ef000
1829eec98	ldr x10,[x10, #0x8c0]
1829eec9c	cbz x10,0x1829eeccc
1829eeca0	ldr x10,[x10, #0x20]
1829eeca4	cbz x10,0x1829eeccc
1829eeca8	ldr x10,[x10, #0xd0]
1829eecac	cbz x10,0x1829eeccc
1829eecb0	ldr x10,[x10, #0x8]
1829eecb4	cbz x10,0x1829eeccc
1829eecb8	ldr x10,[x10]
1829eecbc	ldrb w10,[x10, #0x2a]
1829eecc0	tbz w10,#0x0,0x1829eeccc
1829eecc4	orr w9,w9,#0x40000000
1829eecc8	str w9,[x22, #0x80]
1829eeccc	cbz w24,0x1829eee48
1829eecd0	mov x26,x24
1829eecd4	ldr w24,[x20, #0x28]
1829eecd8	tbnz w24,#0x0,0x1829eed04
1829eecdc	sub w8,w8,#0x5
1829eece0	cmp w8,#0x16
1829eece4	b.hi 0x1829eecf8
1829eece8	mov w9,#0x7
1829eecec	movk w9,#0x4c, LSL #16
1829eecf0	lsr w8,w9,w8
1829eecf4	tbnz w8,#0x0,0x1829eed04
1829eecf8	mov x0,x22
1829eecfc	bl 0x182893c14
1829eed00	cbz w0,0x1829eee20
1829eed04	ldr w8,[x20, #0x24]
1829eed08	cmp w8,#0x3
1829eed0c	b.eq 0x1829eed54
1829eed10	cmp w8,#0x2
1829eed14	b.ne 0x1829eee20
1829eed18	ldr w8,[x22, #0x80]
1829eed1c	mov w9,#0x2
1829eed20	movk w9,#0x8000, LSL #16
1829eed24	tst w8,w9
1829eed28	b.ne 0x1829eee20
1829eed2c	ldr w0,[x22, #0x7c]
1829eed30	bl 0x1828f6d80
1829eed34	cbz x0,0x1829eee20
1829eed38	movi v0.16B,#0xaa
1829eed3c	stp q0,q0,[sp, #0x40]
1829eed40	ldr x0,[x0, #0x270]
1829eed44	cbz x0,0x1829eedb8
1829eed48	add x8,sp,#0x40
1829eed4c	bl 0x18801b250
1829eed50	b 0x1829eedc0
1829eed54	ldr w0,[x20, #0x94]
1829eed58	bl 0x1828f6d80
1829eed5c	cbz x0,0x1829eee20
1829eed60	tbnz w24,#0x0,0x1829eed80
1829eed64	movi v0.16B,#0xaa
1829eed68	stp q0,q0,[sp, #0x40]
1829eed6c	ldr x0,[x0, #0x270]
1829eed70	cbz x0,0x1829eedac
1829eed74	add x8,sp,#0x40
1829eed78	bl 0x18801b250
1829eed7c	b 0x1829eedc4
1829eed80	ldr x8,[x20, #0x98]
1829eed84	ldr x9,[x0, #0x268]
1829eed88	cmp x8,x9
1829eed8c	b.eq 0x1829eedec
1829eed90	movi v0.16B,#0xaa
1829eed94	stp q0,q0,[sp, #0x40]
1829eed98	ldr x0,[x0, #0x270]
1829eed9c	cbz x0,0x1829eedf4
1829eeda0	add x8,sp,#0x40
1829eeda4	bl 0x18801b250
1829eeda8	b 0x1829eedfc
1829eedac	movi v0.2D,#0x0
1829eedb0	stp q0,q0,[sp, #0x40]
1829eedb4	b 0x1829eedc4
1829eedb8	movi v0.2D,#0x0
1829eedbc	stp q0,q0,[sp, #0x40]
1829eedc0	tbnz w24,#0x0,0x1829eedfc
1829eedc4	ldur q0,[x20, #0xa4]
1829eedc8	ldur q1,[x20, #0xb4]
1829eedcc	stp q0,q1,[sp, #0x90]
1829eedd0	ldp q0,q1,[sp, #0x40]
1829eedd4	stp q0,q1,[sp, #0x70]
1829eedd8	add x0,sp,#0x90
1829eeddc	add x1,sp,#0x70
1829eede0	mov w2,#0x0
1829eede4	bl 0x18273884c
1829eede8	tbz w0,#0x0,0x1829eee20
1829eedec	mov x24,x26
1829eedf0	b 0x1829eee44
1829eedf4	movi v0.2D,#0x0
1829eedf8	stp q0,q0,[sp, #0x40]
1829eedfc	ldur q0,[x20, #0xa4]
1829eee00	ldur q1,[x20, #0xb4]
1829eee04	stp q0,q1,[sp, #0x90]
1829eee08	ldp q0,q1,[sp, #0x40]
1829eee0c	stp q0,q1,[sp, #0x70]
1829eee10	add x0,sp,#0x90
1829eee14	add x1,sp,#0x70
1829eee18	bl 0x182738a70
1829eee1c	tbnz w0,#0x0,0x1829eedec
1829eee20	ldr w8,[x22, #0x80]
1829eee24	orr w8,w8,#0x40000000
1829eee28	str w8,[x22, #0x80]
1829eee2c	ldr x8,[sp, #0x38]
1829eee30	cmp x21,x8
1829eee34	b.cs 0x1829eee74
1829eee38	str x22,[x21], #0x8
1829eee3c	mov x24,x26
1829eee40	str x21,[sp, #0x30]
1829eee44	ldr x26,[sp]
1829eee48	ldr w8,[x22, #0x80]
1829eee4c	eor w8,w8,w23
1829eee50	tbz w8,#0x1e,0x1829eee64
1829eee54	ldr x0,[x22, #0x110]
1829eee58	cbz x0,0x1829eee60
1829eee5c	bl 0x188073780
1829eee60	str xzr,[x22, #0x110]
1829eee64	add x25,x25,#0x8
1829eee68	cmp x25,x26
1829eee6c	b.eq 0x1829eee8c
1829eee70	b 0x1829eeb78
1829eee74	add x0,sp,#0x28
1829eee78	mov x1,x22
1829eee7c	bl 0x18271a23c
1829eee80	mov x21,x0
1829eee84	b 0x1829eee3c
1829eee88	mov x21,#0x0
1829eee8c	mov x13,x20
1829eee90	ldp x8,x9,[x13, #0x58]!
1829eee94	cmp x9,x8
1829eee98	b.eq 0x1829ef05c
1829eee9c	str x13,[sp]
1829eeea0	ldr x8,[x20, #0x70]
1829eeea4	cbnz x8,0x1829eeeb8
1829eeea8	mov x0,#0x0
1829eeeac	mov x1,#0x0
1829eeeb0	bl 0x188072ef0
1829eeeb4	str x0,[x20, #0x70]
1829eeeb8	ldp x22,x8,[x19]
1829eeebc	str x8,[sp, #0x8]
1829eeec0	cmp x22,x8
1829eeec4	b.eq 0x1829ef030
1829eeec8	ldr x23,[sp, #0x28]
1829eeecc	ldr x24,[x22]
1829eeed0	cmp x23,x21
1829eeed4	b.eq 0x1829eef54
1829eeed8	mov x8,x23
1829eeedc	ldr x9,[x8]
1829eeee0	cmp x9,x24
1829eeee4	b.eq 0x1829eeef8
1829eeee8	add x8,x8,#0x8
1829eeeec	cmp x8,x21
1829eeef0	b.ne 0x1829eeedc
1829eeef4	b 0x1829eef54
1829eeef8	cmp x8,x21
1829eeefc	b.eq 0x1829eef54
1829eef00	tbnz w27,#0x0,0x1829eefec
1829eef04	mov w0,#0x118
1829eef08	mov x1,#0x918
1829eef0c	movk x1,#0x2101, LSL #16
1829eef10	movk x1,#0xc40, LSL #32
1829eef14	movk x1,#0x10e, LSL #48
1829eef18	bl 0x188080900
1829eef1c	mov x25,x0
1829eef20	mov x1,x24
1829eef24	bl 0x1826ba0c0
1829eef28	ldp x0,x8,[x20, #0x60]
1829eef2c	cmp x0,x8
1829eef30	b.cs 0x1829ef010
1829eef34	str x25,[x0], #0x8
1829eef38	str x0,[x20, #0x60]
1829eef3c	ldp x0,x8,[x20, #0x80]
1829eef40	cmp x0,x8
1829eef44	b.cs 0x1829ef020
1829eef48	str x25,[x0], #0x8
1829eef4c	str x0,[x20, #0x80]
1829eef50	b 0x1829eefec
1829eef54	ldr x8,[x24, #0x110]
1829eef58	cbnz x8,0x1829eef8c
1829eef5c	mov x0,#0x0
1829eef60	mov x1,#0x0
1829eef64	bl 0x188072ef0
1829eef68	mov x25,x0
1829eef6c	adrp x16,0x1829ef000
1829eef70	add x16,x16,#0xf0
1829eef74	paciza x16
1829eef78	mov x1,x16
1829eef7c	mov x0,x24
1829eef80	mov x2,x25
1829eef84	bl 0x182784d08
1829eef88	str x25,[x24, #0x110]
1829eef8c	mov w0,#0x118
1829eef90	mov x1,#0x918
1829eef94	movk x1,#0x2101, LSL #16
1829eef98	movk x1,#0xc40, LSL #32
1829eef9c	movk x1,#0x10e, LSL #48
1829eefa0	bl 0x188080900
1829eefa4	mov x25,x0
1829eefa8	mov x1,x24
1829eefac	bl 0x1826ba0c0
1829eefb0	ldp x0,x8,[x20, #0x60]
1829eefb4	cmp x0,x8
1829eefb8	b.cs 0x1829ef000
1829eefbc	str x25,[x0], #0x8
1829eefc0	str x0,[x20, #0x60]
1829eefc4	ldr x25,[x20, #0x70]
1829eefc8	ldr x0,[x24, #0x110]
1829eefcc	bl 0x188072f20
1829eefd0	mov x26,x0
1829eefd4	ldr x0,[x24, #0x110]
1829eefd8	bl 0x188072f30
1829eefdc	mov x2,x0
1829eefe0	mov x0,x25
1829eefe4	mov x1,x26
1829eefe8	bl 0x188072ed0
1829eefec	add x22,x22,#0x8
1829eeff0	ldr x8,[sp, #0x8]
1829eeff4	cmp x22,x8
1829eeff8	b.ne 0x1829eeecc
1829eeffc	b 0x1829ef030
1829ef000	ldr x0,[sp]
1829ef004	mov x1,x25
1829ef008	bl 0x18271a23c
1829ef00c	b 0x1829eefc0
1829ef010	ldr x0,[sp]
1829ef014	mov x1,x25
1829ef018	bl 0x18271a23c
1829ef01c	b 0x1829eef38
1829ef020	add x0,x20,#0x78
1829ef024	mov x1,x25
1829ef028	bl 0x1829ef3b8
1829ef02c	b 0x1829eef4c
1829ef030	ldp x8,x9,[x20, #0x78]
1829ef034	cmp x8,x9
1829ef038	b.eq 0x1829ef054
1829ef03c	ldr x0,[x20, #0x70]
1829ef040	cbz x0,0x1829ef048
1829ef044	bl 0x188073780
1829ef048	str xzr,[x20, #0x70]
1829ef04c	mov x0,x20
1829ef050	bl 0x1829ef17c
1829ef054	mov w21,#0x0
1829ef058	b 0x1829ef0bc
1829ef05c	ldrb w8,[x20, #0x28]
1829ef060	tbnz w8,#0x0,0x1829ef074
1829ef064	ldr w8,[x20, #0x3c]
1829ef068	ldr w9,[x20, #0x44]
1829ef06c	cmp w8,w9
1829ef070	b.ne 0x1829eee9c
1829ef074	ldp x8,x9,[x19]
1829ef078	cmp x8,x9
1829ef07c	b.eq 0x1829ef0a8
1829ef080	ldr x10,[x20, #0x30]
1829ef084	ldr x11,[x8]
1829ef088	ldr w12,[x11, #0x8]
1829ef08c	lsr x12,x10,x12
1829ef090	tbz w12,#0x0,0x1829ef09c
1829ef094	ldrb w11,[x11, #0x83]
1829ef098	tbz w11,#0x6,0x1829eee9c
1829ef09c	add x8,x8,#0x8
1829ef0a0	cmp x8,x9
1829ef0a4	b.ne 0x1829ef084
1829ef0a8	adrp x8,0x182cad000
1829ef0ac	add x8,x8,#0x46d
1829ef0b0	cmp x28,#0x0
1829ef0b4	csel x28,x8,x28,eq
1829ef0b8	mov w21,#0x1
1829ef0bc	ldr x0,[sp, #0x28]
1829ef0c0	cbz x0,0x1829ef0c8
1829ef0c4	bl 0x1880808d0
1829ef0c8	mov x22,x21
1829ef0cc	tbnz w21,#0x0,0x1829ee998
1829ef0d0	b 0x1829ee8d8
1829ef0d4	adrp x0,0x1eb1f1000
1829ef0d8	add x0,x0,#0x238
1829ef0dc	adrp x1,0x1e2266000
1829ef0e0	add x1,x1,#0xbe8
1829ef0e4	bl 0x188076560
1829ef0e8	b 0x1829eeb14
1829ef0ec	bl 0x18806c140
