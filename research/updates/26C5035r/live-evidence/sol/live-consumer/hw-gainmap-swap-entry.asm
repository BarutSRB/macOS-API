18e1f4f74	pacibsp
18e1f4f78	stp d15,d14,[sp, #-0xa0]!
18e1f4f7c	stp d13,d12,[sp, #0x10]
18e1f4f80	stp d11,d10,[sp, #0x20]
18e1f4f84	stp d9,d8,[sp, #0x30]
18e1f4f88	stp x28,x27,[sp, #0x40]
18e1f4f8c	stp x26,x25,[sp, #0x50]
18e1f4f90	stp x24,x23,[sp, #0x60]
18e1f4f94	stp x22,x21,[sp, #0x70]
18e1f4f98	stp x20,x19,[sp, #0x80]
18e1f4f9c	stp x29,x30,[sp, #0x90]
18e1f4fa0	add x29,sp,#0x90
18e1f4fa4	sub sp,sp,#0x950
18e1f4fa8	mov x22,x1
18e1f4fac	adrp x8,0x1e01cb000
18e1f4fb0	ldr x8,[x8, #0xd68]
18e1f4fb4	ldr x8,[x8]
18e1f4fb8	stur x8,[x29, #-0xa8]
18e1f4fbc	adrp x19,0x1eb690000
18e1f4fc0	ldr x8,[x19, #0x9b8]
18e1f4fc4	cmn x8,#0x1
18e1f4fc8	str x0,[sp, #0x78]
18e1f4fcc	b.ne 0x18e1f52b0
18e1f4fd0	mov x9,x0
18e1f4fd4	adrp x20,0x1eb690000
18e1f4fd8	ldrb w8,[x20, #0x9c0]
18e1f4fdc	cmp w8,#0x1
18e1f4fe0	b.ne 0x18e1f9bb4
18e1f4fe4	ldr x24,[x22, #0x530]
18e1f4fe8	adrp x28,0x1ed9f8000
18e1f4fec	ldrb w8,[x28, #0x627]
18e1f4ff0	cmp w8,#0x1
18e1f4ff4	str x22,[sp, #0x90]
18e1f4ff8	b.eq 0x18e1f52cc
18e1f4ffc	ldr x27,[x9, #0x6538]
18e1f5000	adrp x8,0x1eb68e000
18e1f5004	ldr x8,[x8, #0x288]
18e1f5008	cmn x8,#0x1
18e1f500c	b.ne 0x18e1f54f0
18e1f5010	adrp x8,0x1eb690000
18e1f5014	ldrb w8,[x8, #0xb30]
18e1f5018	cmp w8,#0x1
18e1f501c	b.ne 0x18e1f5048
18e1f5020	ldr x8,[x19, #0x9b8]
18e1f5024	cmn x8,#0x1
18e1f5028	b.ne 0x18e1f9d90
18e1f502c	ldrb w8,[x20, #0x9c0]
18e1f5030	cmp w8,#0x1
18e1f5034	b.ne 0x18e1f5048
18e1f5038	ldr x8,[x9, #0x6538]
18e1f503c	cbz x8,0x18e1f51e8
18e1f5040	ldrb w20,[x8, #0x1d1]
18e1f5044	b 0x18e1f504c
18e1f5048	mov w20,#0x0
18e1f504c	add x0,sp,#0x200
18e1f5050	mov w1,#0x700
18e1f5054	bl 0x1900f5c30
18e1f5058	adrp x19,0x1ed9f8000
18e1f505c	ldrb w8,[x19, #0x598]
18e1f5060	mov w0,#0x1
18e1f5064	cbz x24,0x18e1f509c
18e1f5068	ldr x14,[sp, #0x78]
18e1f506c	tbnz w8,#0x0,0x18e1f50a0
18e1f5070	ldr x16,[x14]
18e1f5074	mov x17,x14
18e1f5078	movk x17,#0x27e3, LSL #48
18e1f507c	autda x16,x17
18e1f5080	ldr x8,[x16, #0x68]!
18e1f5084	mov x0,x14
18e1f5088	movk x16,#0xa738, LSL #48
18e1f508c	blraa x8,x16
18e1f5090	ldr x14,[sp, #0x78]
18e1f5094	ldrb w8,[x19, #0x598]
18e1f5098	b 0x18e1f50a0
18e1f509c	ldr x14,[sp, #0x78]
18e1f50a0	add x23,x14,#0x6, LSL #12
18e1f50a4	tbnz w8,#0x0,0x18e1f550c
18e1f50a8	adrp x8,0x1ed9f8000
18e1f50ac	ldrb w8,[x8, #0x597]
18e1f50b0	tbnz w8,#0x0,0x18e1f550c
18e1f50b4	cbz w0,0x18e1f5514
18e1f50b8	ldrb w19,[x22, #0x540]
18e1f50bc	and w8,w19,#0x2
18e1f50c0	orr w8,w20,w8, LSR #0x1
18e1f50c4	tbz w8,#0x0,0x18e1f5178
18e1f50c8	ldr w9,[x23, #0xf18]
18e1f50cc	cmp x9,#0x0
18e1f50d0	cset w8,eq
18e1f50d4	and w8,w20,w8
18e1f50d8	cmp w8,#0x1
