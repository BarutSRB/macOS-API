1827cc090	pacibsp
1827cc094	sub sp,sp,#0xb0
1827cc098	stp x26,x25,[sp, #0x60]
1827cc09c	stp x24,x23,[sp, #0x70]
1827cc0a0	stp x22,x21,[sp, #0x80]
1827cc0a4	stp x20,x19,[sp, #0x90]
1827cc0a8	stp x29,x30,[sp, #0xa0]
1827cc0ac	add x29,sp,#0xa0
1827cc0b0	adrp x8,0x1e01cc000
1827cc0b4	ldr x8,[x8, #0x7f0]
1827cc0b8	ldr x8,[x8]
1827cc0bc	stur x8,[x29, #-0x48]
1827cc0c0	cmp w4,w2
1827cc0c4	b.ne 0x1827cc1ac
1827cc0c8	mov x21,x3
1827cc0cc	cbz x3,0x1827cc1ac
1827cc0d0	mov x22,x1
1827cc0d4	cbz x1,0x1827cc1ac
1827cc0d8	cbz w2,0x1827cc1ac
1827cc0dc	cbz w4,0x1827cc1ac
1827cc0e0	mov x20,x5
1827cc0e4	mov x19,x0
1827cc0e8	mov x23,#0x0
1827cc0ec	mov w24,w2
1827cc0f0	orr x8,xzr,#-0x5555555555555556
1827cc0f4	stp xzr,x8,[sp, #0x48]
1827cc0f8	mov w8,#0x8000
1827cc0fc	cmp x24,#0x8, LSL #12
1827cc100	csel x8,x24,x8,cc
1827cc104	str xzr,[sp, #0x40]
1827cc108	str w8,[sp, #0x50]
1827cc10c	adrp x8,0x1eb127000
1827cc110	ldr x8,[x8, #0x458]
1827cc114	ldr x8,[x8, #0x20]
1827cc118	ldr x8,[x8, #0x100]
1827cc11c	ldr x25,[x8]
1827cc120	ldr w0,[x22, x23, LSL #0x2]
1827cc124	bl 0x1829ef0e4
1827cc128	cmp x0,x25
1827cc12c	ccmp x19,#0x0,#0x4,eq
1827cc130	csel x1,xzr,x0,ne
1827cc134	add x0,sp,#0x40
1827cc138	bl 0x18296ed48
1827cc13c	add x23,x23,#0x1
1827cc140	subs x24,x24,#0x1
1827cc144	b.ne 0x1827cc120
1827cc148	add x8,sp,#0x8
1827cc14c	adrp x16,0x1e01cc000
1827cc150	ldr x16,[x16, #0x7d0]
1827cc154	mov x17,x8
1827cc158	movk x17,#0x6ae1, LSL #48
1827cc15c	pacda x16,x17
1827cc160	str x16,[sp, #0x8]
1827cc164	adrp x9,0x182c2b000
1827cc168	ldr d0,[x9, #0xf8]
1827cc16c	str d0,[sp, #0x10]
1827cc170	add x8,x8,#0x10
1827cc174	adrp x16,0x1827cd000
1827cc178	add x16,x16,#0x4f8
1827cc17c	pacia x16,x8
1827cc180	adrp x8,0x1e0241000
1827cc184	add x8,x8,#0x930
1827cc188	stp x16,x8,[sp, #0x18]
1827cc18c	stp x21,x19,[sp, #0x28]
1827cc190	str w20,[sp, #0x38]
1827cc194	add x1,sp,#0x40
1827cc198	add x2,sp,#0x8
1827cc19c	mov x0,x19
1827cc1a0	bl 0x1827cb434
1827cc1a4	ldr x0,[sp, #0x40]
1827cc1a8	bl 0x18806c3d0
1827cc1ac	ldur x8,[x29, #-0x48]
1827cc1b0	adrp x9,0x1e01cc000
1827cc1b4	ldr x9,[x9, #0x7f0]
1827cc1b8	ldr x9,[x9]
1827cc1bc	cmp x9,x8
1827cc1c0	b.ne 0x1827cc1e0
1827cc1c4	ldp x29,x30,[sp, #0xa0]
1827cc1c8	ldp x20,x19,[sp, #0x90]
1827cc1cc	ldp x22,x21,[sp, #0x80]
1827cc1d0	ldp x24,x23,[sp, #0x70]
1827cc1d4	ldp x26,x25,[sp, #0x60]
1827cc1d8	add sp,sp,#0xb0
1827cc1dc	retab
1827cc1e0	bl 0x18806c140
