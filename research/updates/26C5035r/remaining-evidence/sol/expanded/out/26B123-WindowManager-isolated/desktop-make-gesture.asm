1d2a11f54	pacibsp
1d2a11f58	stp x26,x25,[sp, #-0x50]!
1d2a11f5c	stp x24,x23,[sp, #0x10]
1d2a11f60	stp x22,x21,[sp, #0x20]
1d2a11f64	stp x20,x19,[sp, #0x30]
1d2a11f68	stp x29,x30,[sp, #0x40]
1d2a11f6c	add x29,sp,#0x40
1d2a11f70	sub sp,sp,#0x60
1d2a11f74	mov x21,x0
1d2a11f78	mov x0,#0x0
1d2a11f7c	bl 0x1d811df90
1d2a11f80	ldr x16,[x0, #-0x8]!
1d2a11f84	mov x17,x0
1d2a11f88	movk x17,#0x2e3f, LSL #48
1d2a11f8c	autda x16,x17
1d2a11f90	ldr x8,[x16, #0x40]
1d2a11f94	mov x9,x8
1d2a11f98	adrp x17,0x1e2125000
1d2a11f9c	add x17,x17,#0x200
1d2a11fa0	ldr x16,[x17]
1d2a11fa4	blraa x16,x17
1d2a11fa8	mov x9,sp
1d2a11fac	add x8,x8,#0xf
1d2a11fb0	and x8,x8,#-0x10
1d2a11fb4	sub x19,x9,x8
1d2a11fb8	mov sp,x19
1d2a11fbc	ldr w26,[x21, #0x10]
1d2a11fc0	ldp q0,q1,[x20]
1d2a11fc4	stp q0,q1,[x29, #-0x70]
1d2a11fc8	ldur q0,[x20, #0x19]
1d2a11fcc	stur q0,[x29, #-0x57]
1d2a11fd0	adrp x0,0x1ed182000
1d2a11fd4	add x0,x0,#0x1f0
1d2a11fd8	adrp x1,0x1d2b16000
1d2a11fdc	add x1,x1,#0x750
1d2a11fe0	bl 0x1d29fb904
1d2a11fe4	mov x22,x0
1d2a11fe8	ldurb w25,[x29, #-0x60]
1d2a11fec	sturb w25,[x29, #-0xa0]
1d2a11ff0	ldur q0,[x20, #0x11]
1d2a11ff4	stur q0,[x29, #-0x9f]
1d2a11ff8	ldur x8,[x20, #0x21]
1d2a11ffc	stur x8,[x29, #-0x8f]
1d2a12000	sub x0,x29,#0xa0
1d2a12004	mov x8,x19
1d2a12008	bl 0x1d2a12e2c
1d2a1200c	adrp x0,0x1e827f000
1d2a12010	add x0,x0,#0x608
1d2a12014	mov w1,#0x51
1d2a12018	mov w2,#0x7
1d2a1201c	bl 0x1d810a2f0
1d2a12020	mov x23,x0
1d2a12024	ldr x24,[x21, #0x8]
1d2a12028	ldr q0,[x21]
1d2a1202c	str q0,[x0, #0x10]
1d2a12030	fmov x21,d0
1d2a12034	str w26,[x0, #0x20]
1d2a12038	ldp q0,q1,[x20]
1d2a1203c	stur q0,[x0, #0x28]
1d2a12040	stur q1,[x0, #0x38]
1d2a12044	ldur q0,[x20, #0x19]
1d2a12048	stur q0,[x0, #0x41]
1d2a1204c	mov x0,x21
1d2a12050	mov w1,#0x2
1d2a12054	bl 0x1d8113770
1d2a12058	sub x0,x29,#0x70
1d2a1205c	sub x1,x29,#0xa0
1d2a12060	bl 0x1d2a136fc
1d2a12064	adrp x16,0x1d2a13000
1d2a12068	add x16,x16,#0x6ec
1d2a1206c	mov x17,#0x18ca
1d2a12070	pacia x16,x17
1d2a12074	mov x3,x16
1d2a12078	mov x0,x19
1d2a1207c	mov x1,x21
1d2a12080	mov x2,x24
1d2a12084	mov x4,x23
1d2a12088	mov x20,x22
1d2a1208c	bl 0x1d811dcc0
1d2a12090	mov x19,x0
1d2a12094	adrp x8,0x1d2b2b000
1d2a12098	add x8,x8,#0xaf0
1d2a1209c	sub x8,x8,#0x20
1d2a120a0	orr x1,x8,#-0x8000000000000000
1d2a120a4	mov x0,#0x30
1d2a120a8	movk x0,#0xd000, LSL #48
1d2a120ac	bl 0x1d811d970
1d2a120b0	mov x22,x0
1d2a120b4	mov x21,x1
1d2a120b8	mov x8,#-0x2000000000000000
1d2a120bc	stp xzr,x8,[x29, #-0xa0]
1d2a120c0	cmp w25,#0x1
1d2a120c4	mov w8,#0x7865
1d2a120c8	movk w8,#0x7469, LSL #16
1d2a120cc	mov x9,#0x6e65
1d2a120d0	movk x9,#0x6574, LSL #16
1d2a120d4	movk x9,#0x72, LSL #32
1d2a120d8	csel x0,x8,x9,eq
1d2a120dc	mov x8,#-0x1b00000000000000
1d2a120e0	mov x9,#-0x1c00000000000000
1d2a120e4	csel x23,x9,x8,eq
1d2a120e8	sub x20,x29,#0xa0
1d2a120ec	mov x1,x23
1d2a120f0	bl 0x1d8109450
1d2a120f4	mov x0,x23
1d2a120f8	bl 0x1d810a350
1d2a120fc	ldp x23,x24,[x29, #-0xa0]
1d2a12100	stp x22,x21,[x29, #-0xa0]
1d2a12104	mov x0,x21
1d2a12108	bl 0x1d810a370
1d2a1210c	mov w0,#0x2e
1d2a12110	mov x1,#-0x1f00000000000000
1d2a12114	bl 0x1d8109450
1d2a12118	mov x0,x23
1d2a1211c	mov x1,x24
1d2a12120	bl 0x1d8109450
1d2a12124	ldp x0,x1,[x29, #-0xa0]
1d2a12128	bl 0x1d811d970
1d2a1212c	mov x20,x0
1d2a12130	mov x22,x1
1d2a12134	mov x0,x21
1d2a12138	bl 0x1d810a350
1d2a1213c	mov x0,x24
1d2a12140	bl 0x1d810a350
1d2a12144	mov x0,x20
1d2a12148	mov x1,x22
1d2a1214c	mov x20,x19
1d2a12150	bl 0x1d811de30
1d2a12154	bl 0x1d811e0f0
1d2a12158	mov x21,x0
1d2a1215c	bl 0x1d811de10
1d2a12160	mov x0,x21
1d2a12164	bl 0x1d810a350
1d2a12168	adrp x0,0x1ed182000
1d2a1216c	add x0,x0,#0x1f8
1d2a12170	adrp x1,0x1d2b14000
1d2a12174	add x1,x1,#0x820
1d2a12178	bl 0x1d29fb904
1d2a1217c	mov x21,x0
1d2a12180	mov x0,#0x0
1d2a12184	bl 0x1d811d9b0
1d2a12188	mov x20,x0
1d2a1218c	bl 0x1d29fc6bc
1d2a12190	movk x17,#0x2e3f, LSL #48
1d2a12194	autda x16,x17
1d2a12198	mov x17,x16
1d2a1219c	xpacd x17
1d2a121a0	cmp x16,x17
1d2a121a4	b.eq 0x1d2a121ac
1d2a121a8	brk #0xc472
1d2a121ac	mov x23,x16
1d2a121b0	mov x16,x8
1d2a121b4	mov x17,x9
1d2a121b8	movk x17,#0x2e3f, LSL #48
1d2a121bc	autda x16,x17
1d2a121c0	ldr x24,[x16, #0x48]
1d2a121c4	add x8,x24,x24, LSL #0x1
1d2a121c8	ldrb w9,[x23, #0x50]
1d2a121cc	add x10,x9,#0x20
1d2a121d0	bic x25,x10,x9
1d2a121d4	add x1,x25,x8
1d2a121d8	orr x2,x9,#0x7
1d2a121dc	mov x0,x21
1d2a121e0	bl 0x1d810a2f0
1d2a121e4	mov x21,x0
1d2a121e8	adrp x8,0x1d2b14000
1d2a121ec	ldr q0,[x8, #0x7f0]
1d2a121f0	str q0,[x0, #0x10]
1d2a121f4	add x22,x0,x25
1d2a121f8	adrp x8,0x1ed183000
1d2a121fc	ldr x8,[x8, #0x1a0]
1d2a12200	cmn x8,#0x1
1d2a12204	b.eq 0x1d2a12224
1d2a12208	adrp x0,0x1ed183000
1d2a1220c	add x0,x0,#0x1a0
1d2a12210	adrp x16,0x1d2a55000
1d2a12214	add x16,x16,#0xfc
1d2a12218	paciza x16
1d2a1221c	mov x1,x16
1d2a12220	bl 0x1d810a670
1d2a12224	adrp x1,0x1ed183000
1d2a12228	add x1,x1,#0x1a8
1d2a1222c	mov x0,x20
1d2a12230	bl 0x1d29fba6c
1d2a12234	mov x1,x0
1d2a12238	ldr x25,[x23, #0x10]!
1d2a1223c	mov x26,x23
1d2a12240	movk x26,#0xe3ba, LSL #48
1d2a12244	mov x0,x22
1d2a12248	mov x2,x20
1d2a1224c	mov x17,x23
1d2a12250	movk x17,#0xe3ba, LSL #48
1d2a12254	blraa x25,x17
1d2a12258	adrp x8,0x1ed183000
1d2a1225c	ldr x8,[x8, #0x180]
1d2a12260	cmn x8,#0x1
1d2a12264	b.eq 0x1d2a12284
1d2a12268	adrp x0,0x1ed183000
1d2a1226c	add x0,x0,#0x180
1d2a12270	adrp x16,0x1d2a55000
1d2a12274	add x16,x16,#0x48
1d2a12278	paciza x16
1d2a1227c	mov x1,x16
1d2a12280	bl 0x1d810a670
1d2a12284	add x23,x22,x24
1d2a12288	adrp x1,0x1ed183000
1d2a1228c	add x1,x1,#0x188
1d2a12290	mov x0,x20
1d2a12294	bl 0x1d29fba6c
1d2a12298	mov x1,x0
1d2a1229c	mov x0,x23
1d2a122a0	mov x2,x20
1d2a122a4	blraa x25,x26
1d2a122a8	add x8,x22,x24, LSL #0x1
1d2a122ac	bl 0x1d811d980
1d2a122b0	mov x0,x21
1d2a122b4	mov x20,x19
1d2a122b8	bl 0x1d2af2684
1d2a122bc	mov x0,x21
1d2a122c0	bl 0x1d810a6c0
1d2a122c4	mov x20,x21
1d2a122c8	bl 0x1d29fb800
1d2a122cc	mov x0,x19
1d2a122d0	sub sp,x29,#0x40
1d2a122d4	ldp x29,x30,[sp, #0x40]
1d2a122d8	ldp x20,x19,[sp, #0x30]
1d2a122dc	ldp x22,x21,[sp, #0x20]
1d2a122e0	ldp x24,x23,[sp, #0x10]
1d2a122e4	ldp x26,x25,[sp], #0x50
1d2a122e8	retab
