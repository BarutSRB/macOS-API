1001ebe10	pacibsp
1001ebe14	stp x28,x27,[sp, #-0x60]!
1001ebe18	stp x26,x25,[sp, #0x10]
1001ebe1c	stp x24,x23,[sp, #0x20]
1001ebe20	stp x22,x21,[sp, #0x30]
1001ebe24	stp x20,x19,[sp, #0x40]
1001ebe28	stp x29,x30,[sp, #0x50]
1001ebe2c	add x29,sp,#0x50
1001ebe30	sub sp,sp,#0x10
1001ebe34	mov x25,x0
1001ebe38	mov x0,#0x0
1001ebe3c	bl 0x1001e988c
1001ebe40	mov x24,x0
1001ebe44	mov x9,x0
1001ebe48	ldr x8,[x9, #-0x8]!
1001ebe4c	mov x16,x8
1001ebe50	mov x17,x9
1001ebe54	movk x17,#0x2e3f, LSL #48
1001ebe58	autda x16,x17
1001ebe5c	mov x17,x16
1001ebe60	xpacd x17
1001ebe64	cmp x16,x17
1001ebe68	b.eq 0x1001ebe70
1001ebe6c	brk #0xc472
1001ebe70	stur x16,[x29, #-0x58]
1001ebe74	mov x16,x8
1001ebe78	mov x17,x9
1001ebe7c	movk x17,#0x2e3f, LSL #48
1001ebe80	autda x16,x17
1001ebe84	ldr x8,[x16, #0x40]
1001ebe88	mov x9,x8
1001ebe8c	adrp x17,0x1005df000
1001ebe90	add x17,x17,#0x28
1001ebe94	ldr x16,[x17]
1001ebe98	blraa x16,x17
1001ebe9c	mov x9,sp
1001ebea0	add x8,x8,#0xf
1001ebea4	and x8,x8,#-0x10
1001ebea8	sub x22,x9,x8
1001ebeac	mov sp,x22
1001ebeb0	adrp x0,0x100605000
1001ebeb4	add x0,x0,#0xe8
1001ebeb8	adrp x1,0x1004bb000
1001ebebc	add x1,x1,#0x120
1001ebec0	bl 0x100003490
1001ebec4	ldr x16,[x0, #-0x8]!
1001ebec8	mov x17,x0
1001ebecc	movk x17,#0x2e3f, LSL #48
1001ebed0	autda x16,x17
1001ebed4	ldr x9,[x16, #0x40]
1001ebed8	add x8,x9,#0xf
1001ebedc	and x8,x8,#-0x10
1001ebee0	adrp x17,0x1005df000
1001ebee4	add x17,x17,#0x28
1001ebee8	ldr x16,[x17]
1001ebeec	blraa x16,x17
1001ebef0	mov x9,sp
1001ebef4	sub x27,x9,x8
1001ebef8	mov sp,x27
1001ebefc	mov x0,#0x0
1001ebf00	bl 0x1001bb95c
1001ebf04	mov x28,x0
1001ebf08	mov x8,x0
1001ebf0c	ldr x16,[x8, #-0x8]!
1001ebf10	mov x17,x8
1001ebf14	movk x17,#0x2e3f, LSL #48
1001ebf18	autda x16,x17
1001ebf1c	ldr x8,[x16, #0x40]
1001ebf20	mov x9,x8
1001ebf24	adrp x17,0x1005df000
1001ebf28	add x17,x17,#0x28
1001ebf2c	ldr x16,[x17]
1001ebf30	blraa x16,x17
1001ebf34	mov x9,sp
1001ebf38	add x8,x8,#0xf
1001ebf3c	and x8,x8,#-0x10
1001ebf40	sub x23,x9,x8
1001ebf44	mov sp,x23
1001ebf48	mov x0,#0x0
1001ebf4c	bl 0x1001ecc50
1001ebf50	mov x26,x0
1001ebf54	mov x8,x0
1001ebf58	ldr x16,[x8, #-0x8]!
1001ebf5c	mov x17,x8
1001ebf60	movk x17,#0x2e3f, LSL #48
1001ebf64	autda x16,x17
1001ebf68	ldr x8,[x16, #0x40]
1001ebf6c	mov x9,x8
1001ebf70	adrp x17,0x1005df000
1001ebf74	add x17,x17,#0x28
1001ebf78	ldr x16,[x17]
1001ebf7c	blraa x16,x17
1001ebf80	mov x9,sp
1001ebf84	add x8,x8,#0xf
1001ebf88	and x8,x8,#-0x10
1001ebf8c	sub x19,x9,x8
1001ebf90	mov sp,x19
1001ebf94	adrp x8,0x100610000
1001ebf98	ldr x8,[x8, #0x6c0]
1001ebf9c	add x21,x20,x8
1001ebfa0	mov x0,x21
1001ebfa4	mov w1,#0x1
1001ebfa8	mov x2,x26
1001ebfac	bl 0x100013cb0
1001ebfb0	cmp w0,#0x1
1001ebfb4	b.eq 0x1001ec288
1001ebfb8	adrp x16,0x1001ec000
1001ebfbc	add x16,x16,#0xc50
1001ebfc0	mov x17,#0xcad6
1001ebfc4	pacia x16,x17
1001ebfc8	mov x2,x16
1001ebfcc	mov x0,x21
1001ebfd0	mov x1,x19
1001ebfd4	bl 0x1001f0eb0
1001ebfd8	ldr x0,[x25, #0x18]
1001ebfdc	mov x8,x27
1001ebfe0	bl 0x1001bb220
1001ebfe4	mov x0,x27
1001ebfe8	mov w1,#0x1
1001ebfec	mov x2,x28
1001ebff0	bl 0x100013cb0
1001ebff4	cmp w0,#0x1
1001ebff8	b.ne 0x1001ec034
1001ebffc	adrp x16,0x1001ec000
1001ec000	add x16,x16,#0xc50
1001ec004	mov x17,#0xf03c
1001ec008	pacia x16,x17
1001ec00c	mov x1,x16
1001ec010	mov x0,x19
1001ec014	bl 0x1001f124c
1001ec018	adrp x1,0x100605000
1001ec01c	add x1,x1,#0xe8
1001ec020	adrp x2,0x1004bb000
1001ec024	add x2,x2,#0x120
1001ec028	mov x0,x27
1001ec02c	bl 0x100013e80
1001ec030	b 0x1001ec288
1001ec034	adrp x16,0x1001bb000
1001ec038	add x16,x16,#0x95c
1001ec03c	mov x17,#0x93bd
1001ec040	pacia x16,x17
1001ec044	mov x2,x16
1001ec048	mov x0,x27
1001ec04c	mov x1,x23
1001ec050	bl 0x1001f11f8
1001ec054	ldrb w16,[x25, #0x10]
1001ec058	cmp x16,#0x5
1001ec05c	csel x16,x16,xzr,ls
1001ec060	adrp x17,0x1001ec000
1001ec064	add x17,x17,#0x2b4
1001ec068	ldrsw x16,[x17, x16, LSL #0x2]
1001ec06c	adr x17,0x1001ec06c
1001ec070	add x16,x17,x16
1001ec074	br x16
1001ec078	adrp x16,0x1001bb000
1001ec07c	add x16,x16,#0x95c
1001ec080	mov x17,#0xf03c
1001ec084	pacia x16,x17
1001ec088	mov x1,x16
1001ec08c	mov x0,x23
1001ec090	bl 0x1001f124c
1001ec094	adrp x16,0x1001ec000
1001ec098	add x16,x16,#0xc50
1001ec09c	mov x17,#0xf03c
1001ec0a0	pacia x16,x17
1001ec0a4	mov x1,x16
1001ec0a8	mov x0,x19
1001ec0ac	bl 0x1001f124c
1001ec0b0	adrp x8,0x100610000
1001ec0b4	ldr x8,[x8, #0x6d8]
1001ec0b8	mov w9,#0x2
1001ec0bc	strb w9,[x20, x8]
1001ec0c0	b 0x1001ec288
1001ec0c4	adrp x16,0x1001bb000
1001ec0c8	add x16,x16,#0x95c
1001ec0cc	mov x17,#0xf03c
1001ec0d0	pacia x16,x17
1001ec0d4	mov x1,x16
1001ec0d8	mov x0,x23
1001ec0dc	bl 0x1001f124c
1001ec0e0	ldrsw x8,[x26, #0x20]
1001ec0e4	add x8,x19,x8
1001ec0e8	ldrb w21,[x8]
1001ec0ec	adrp x16,0x1001ec000
1001ec0f0	add x16,x16,#0xc50
1001ec0f4	mov x17,#0xf03c
1001ec0f8	pacia x16,x17
1001ec0fc	mov x1,x16
1001ec100	mov x0,x19
1001ec104	bl 0x1001f124c
1001ec108	adrp x8,0x100610000
1001ec10c	ldr x8,[x8, #0x6d8]
1001ec110	strb w21,[x20, x8]
1001ec114	b 0x1001ec288
1001ec118	adrp x8,0x100610000
1001ec11c	ldr x8,[x8, #0x6d8]
1001ec120	ldrb w1,[x20, x8]
1001ec124	mov w9,#0x2
1001ec128	strb w9,[x20, x8]
1001ec12c	ldp x8,x9,[x23]
1001ec130	adrp x10,0x100610000
1001ec134	ldr x10,[x10, #0x6d0]
1001ec138	add x11,x20,x10
1001ec13c	ldp x10,x11,[x11]
1001ec140	cmp x8,x10
1001ec144	ccmp x9,x11,#0x0,eq
1001ec148	b.ne 0x1001ec250
1001ec14c	ldr q0,[x23, #0x10]
1001ec150	ldrb w0,[x25, #0x40]
1001ec154	bl 0x1001ec6d0
1001ec158	tbz w0,#0x0,0x1001ec250
1001ec15c	ldrsw x8,[x26, #0x14]
1001ec160	add x8,x19,x8
1001ec164	ldr x20,[x8]
1001ec168	mov w8,#0x1
1001ec16c	strb w8,[x22]
1001ec170	str x20,[x22, #0x8]
1001ec174	mov x0,x22
1001ec178	mov x1,x24
1001ec17c	mov w2,#0x1
1001ec180	bl 0x1004a172c
1001ec184	mov x0,x20
1001ec188	bl 0x1004a16ac
1001ec18c	adrp x3,0x1005dc000
1001ec190	ldr x3,[x3, #0x2c8]
1001ec194	mov w0,#0x0
1001ec198	mov w1,#0x1
1001ec19c	mov w2,#0x1
1001ec1a0	bl 0x100128fe4
1001ec1a4	mov x20,x0
1001ec1a8	ldp x21,x8,[x0, #0x10]
1001ec1ac	add x24,x21,#0x1
1001ec1b0	cmp x21,x8, LSR #0x1
1001ec1b4	b.cc 0x1001ec1d4
1001ec1b8	cmp x8,#0x1
1001ec1bc	cset w0,hi
1001ec1c0	mov x1,x24
1001ec1c4	mov w2,#0x1
1001ec1c8	mov x3,x20
1001ec1cc	bl 0x100128fe4
1001ec1d0	mov x20,x0
1001ec1d4	ldur x10,[x29, #-0x58]
1001ec1d8	str x24,[x20, #0x10]
1001ec1dc	ldrb w8,[x10, #0x50]
1001ec1e0	add x9,x8,#0x20
1001ec1e4	bic x8,x9,x8
1001ec1e8	add x9,x20,x8
1001ec1ec	ldr x8,[x10, #0x48]
1001ec1f0	mul x8,x8,x21
1001ec1f4	add x1,x9,x8
1001ec1f8	adrp x16,0x1001e9000
1001ec1fc	add x16,x16,#0x88c
1001ec200	mov x17,#0x93bd
1001ec204	pacia x16,x17
1001ec208	mov x2,x16
1001ec20c	mov x0,x22
1001ec210	bl 0x1001f11f8
1001ec214	adrp x16,0x1001bb000
1001ec218	add x16,x16,#0x95c
1001ec21c	mov x17,#0xf03c
1001ec220	pacia x16,x17
1001ec224	mov x1,x16
1001ec228	mov x0,x23
1001ec22c	bl 0x1001f124c
1001ec230	adrp x16,0x1001ec000
1001ec234	add x16,x16,#0xc50
1001ec238	mov x17,#0xf03c
1001ec23c	pacia x16,x17
1001ec240	mov x1,x16
1001ec244	mov x0,x19
1001ec248	bl 0x1001f124c
1001ec24c	b 0x1001ec290
1001ec250	adrp x16,0x1001bb000
1001ec254	add x16,x16,#0x95c
1001ec258	mov x17,#0xf03c
1001ec25c	pacia x16,x17
1001ec260	mov x1,x16
1001ec264	mov x0,x23
1001ec268	bl 0x1001f124c
1001ec26c	adrp x16,0x1001ec000
1001ec270	add x16,x16,#0xc50
1001ec274	mov x17,#0xf03c
1001ec278	pacia x16,x17
1001ec27c	mov x1,x16
1001ec280	mov x0,x19
1001ec284	bl 0x1001f124c
1001ec288	adrp x20,0x1005dc000
1001ec28c	ldr x20,[x20, #0x2c8]
1001ec290	mov x0,x20
1001ec294	sub sp,x29,#0x50
1001ec298	ldp x29,x30,[sp, #0x50]
1001ec29c	ldp x20,x19,[sp, #0x40]
1001ec2a0	ldp x22,x21,[sp, #0x30]
1001ec2a4	ldp x24,x23,[sp, #0x20]
1001ec2a8	ldp x26,x25,[sp, #0x10]
1001ec2ac	ldp x28,x27,[sp], #0x60
1001ec2b0	retab
