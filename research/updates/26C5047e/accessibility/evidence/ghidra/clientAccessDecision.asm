192a0d0a4	pacibsp
192a0d0a8	sub sp,sp,#0xb0
192a0d0ac	stp x24,x23,[sp, #0x70]
192a0d0b0	stp x22,x21,[sp, #0x80]
192a0d0b4	stp x20,x19,[sp, #0x90]
192a0d0b8	stp x29,x30,[sp, #0xa0]
192a0d0bc	add x29,sp,#0xa0
192a0d0c0	mov x20,x3
192a0d0c4	mov x19,x2
192a0d0c8	mov x21,x0
192a0d0cc	adrp x8,0x1e01eb000
192a0d0d0	ldr x8,[x8, #0x5c8]
192a0d0d4	ldr x8,[x8]
192a0d0d8	stur x8,[x29, #-0x38]
192a0d0dc	mov w8,#0x1
192a0d0e0	strb w8,[x3]
192a0d0e4	adrp x23,0x1eb95b000
192a0d0e8	ldr x8,[x23, #0x158]
192a0d0ec	cbz x8,0x192a0d178
192a0d0f0	mov x0,x19
192a0d0f4	mov w1,#0x0
192a0d0f8	bl 0x192a10b84
192a0d0fc	bl 0x1929fbb0c
192a0d100	cbz w0,0x192a0d110
192a0d104	bl 0x192a0f604
192a0d108	mov w0,#0x0
192a0d10c	bl 0x192a0628c
192a0d110	ldr x8,[x23, #0x158]
192a0d114	ldp q0,q1,[x21]
192a0d118	stp q0,q1,[sp, #0x20]
192a0d11c	add x0,sp,#0x20
192a0d120	blraaz x8
192a0d124	mov x21,x0
192a0d128	bl 0x1929fbb0c
192a0d12c	mov x19,x0
192a0d130	bl 0x192a0fb74
192a0d134	mov x1,x0
192a0d138	mov x0,x19
192a0d13c	bl 0x192a0fe2c
192a0d140	strb w0,[x20]
192a0d144	ldur x8,[x29, #-0x38]
192a0d148	adrp x9,0x1e01eb000
192a0d14c	ldr x9,[x9, #0x5c8]
192a0d150	ldr x9,[x9]
192a0d154	cmp x9,x8
192a0d158	b.ne 0x192a0d29c
192a0d15c	mov x0,x21
192a0d160	ldp x29,x30,[sp, #0xa0]
192a0d164	ldp x20,x19,[sp, #0x90]
192a0d168	ldp x22,x21,[sp, #0x80]
192a0d16c	ldp x24,x23,[sp, #0x70]
192a0d170	add sp,sp,#0xb0
192a0d174	retab
192a0d178	adrp x23,0x1eb95a000
192a0d17c	ldr x8,[x23, #0xec0]
192a0d180	cbz x8,0x192a0d1b0
192a0d184	mov w20,#0x0
192a0d188	mov w1,#0x1
192a0d18c	mov x0,x19
192a0d190	bl 0x192a10b84
192a0d194	ldr x8,[x23, #0xec0]
192a0d198	cbz x8,0x192a0d21c
192a0d19c	ldp q0,q1,[x21]
192a0d1a0	stp q0,q1,[sp, #0x20]
192a0d1a4	add x0,sp,#0x20
192a0d1a8	blraaz x8
192a0d1ac	b 0x192a0d23c
192a0d1b0	mov x22,x1
192a0d1b4	bl 0x1929fbb0c
192a0d1b8	cbz w0,0x192a0d250
192a0d1bc	mov x0,x19
192a0d1c0	mov w1,#0x2
192a0d1c4	bl 0x192a10b84
192a0d1c8	bl 0x192a0f604
192a0d1cc	mov w0,#0x0
192a0d1d0	bl 0x192a0628c
192a0d1d4	ldp q0,q1,[x21]
192a0d1d8	stp q0,q1,[sp, #0x40]
192a0d1dc	movi v0.2D,#0x0
192a0d1e0	stp q0,q0,[sp, #0x20]
192a0d1e4	mov w8,#0x8
192a0d1e8	str w8,[sp]
192a0d1ec	adrp x8,0x1e01eb000
192a0d1f0	ldr x8,[x8, #0x850]
192a0d1f4	ldr w0,[x8]
192a0d1f8	add x2,sp,#0x20
192a0d1fc	mov x3,sp
192a0d200	mov w1,#0xf
192a0d204	bl 0x198107450
192a0d208	cbz w0,0x192a0d268
192a0d20c	mov w21,#0x0
192a0d210	mov w8,#0x7
192a0d214	str w8,[x19, #0x18]
192a0d218	b 0x192a0d28c
192a0d21c	adrp x8,0x1e01da000
192a0d220	ldr x8,[x8, #0x7c0]
192a0d224	ldr x0,[x8]
192a0d228	ldp q0,q1,[x21]
192a0d22c	stp q0,q1,[sp, #0x20]
192a0d230	add x1,sp,#0x20
192a0d234	mov x2,#0x0
192a0d238	bl 0x19810d740
192a0d23c	cmp w0,#0x0
192a0d240	cset w21,ne
192a0d244	cbz w20,0x192a0d144
192a0d248	str w21,[x19, #0x4]
192a0d24c	b 0x192a0d144
192a0d250	ldr x8,[x23, #0xec0]
192a0d254	cmp x8,#0x0
192a0d258	cset w20,eq
192a0d25c	mov w8,#0x3
192a0d260	csinc w1,w8,wzr,eq
192a0d264	b 0x192a0d18c
192a0d268	ldp q0,q1,[sp, #0x20]
192a0d26c	stp q0,q1,[sp]
192a0d270	add x0,sp,#0x40
192a0d274	mov x1,sp
192a0d278	mov x2,#0x0
192a0d27c	mov x3,x22
192a0d280	mov x4,x19
192a0d284	bl 0x192a06878
192a0d288	mov x21,x0
192a0d28c	bl 0x192a0fb74
192a0d290	mov x1,x0
192a0d294	mov w0,#0x1
192a0d298	b 0x192a0d13c
192a0d29c	bl 0x198104320
