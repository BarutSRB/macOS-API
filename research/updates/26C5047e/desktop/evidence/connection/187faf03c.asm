187faf03c	pacibsp
187faf040	sub sp,sp,#0xc0
187faf044	stp d9,d8,[sp, #0x70]
187faf048	stp x24,x23,[sp, #0x80]
187faf04c	stp x22,x21,[sp, #0x90]
187faf050	stp x20,x19,[sp, #0xa0]
187faf054	stp x29,x30,[sp, #0xb0]
187faf058	add x29,sp,#0xb0
187faf05c	mov x20,x0
187faf060	mov x0,x1
187faf064	bl 0x18806eae0
187faf068	mov x19,x0
187faf06c	adrp x8,0x1e01ae000
187faf070	ldr x0,[x8, #0xdd0]
187faf074	bl 0x18801db00
187faf078	bl 0x18806e980
187faf07c	mov x21,x0
187faf080	mov x0,x19
187faf084	mov x2,x21
187faf088	bl 0x18801cd10
187faf08c	mov x0,x21
187faf090	bl 0x18806ead0
187faf094	adrp x8,0x1e0716000
187faf098	ldr x0,[x8, #0x170]
187faf09c	bl 0x18801ba40
187faf0a0	bl 0x18806e980
187faf0a4	mov x21,x0
187faf0a8	mov x0,x19
187faf0ac	mov x2,x21
187faf0b0	bl 0x18801c620
187faf0b4	mov x0,x21
187faf0b8	bl 0x18806ead0
187faf0bc	ldr x2,[x20, #0x20]
187faf0c0	mov x0,x19
187faf0c4	bl 0x18801c630
187faf0c8	ldr x8,[x20, #0x20]
187faf0cc	ldr x2,[x8, #0x8]
187faf0d0	mov x0,x19
187faf0d4	bl 0x188014f70
187faf0d8	add x21,sp,#0x38
187faf0dc	adrp x16,0x1e01eb000
187faf0e0	ldr x16,[x16, #0x5a8]
187faf0e4	mov x17,x21
187faf0e8	movk x17,#0x6ae1, LSL #48
187faf0ec	pacda x16,x17
187faf0f0	str x16,[sp, #0x38]
187faf0f4	adrp x8,0x187fc2000
187faf0f8	ldr d8,[x8, #0xf80]
187faf0fc	str d8,[sp, #0x40]
187faf100	add x8,x21,#0x10
187faf104	adrp x16,0x187faf000
187faf108	add x16,x16,#0x234
187faf10c	pacia x16,x8
187faf110	adrp x23,0x1e274b000
187faf114	add x23,x23,#0x290
187faf118	stp x16,x23,[sp, #0x48]
187faf11c	ldr x8,[x20, #0x20]
187faf120	str x8,[sp, #0x58]
187faf124	add x0,x21,#0x28
187faf128	add x1,x20,#0x28
187faf12c	bl 0x18806e9a0
187faf130	add x0,x21,#0x30
187faf134	add x1,x20,#0x30
187faf138	bl 0x18806e9a0
187faf13c	add x2,sp,#0x38
187faf140	mov x0,x19
187faf144	bl 0x188014390
187faf148	mov x22,sp
187faf14c	adrp x16,0x1e01eb000
187faf150	ldr x16,[x16, #0x5a8]
187faf154	mov x17,x22
187faf158	movk x17,#0x6ae1, LSL #48
187faf15c	pacda x16,x17
187faf160	str x16,[sp]
187faf164	str d8,[sp, #0x8]
187faf168	add x8,x22,#0x10
187faf16c	adrp x16,0x187faf000
187faf170	add x16,x16,#0x488
187faf174	pacia x16,x8
187faf178	stp x16,x23,[sp, #0x10]
187faf17c	ldr x8,[x20, #0x20]
187faf180	str x8,[sp, #0x20]
187faf184	add x0,x22,#0x28
187faf188	add x1,x20,#0x28
187faf18c	bl 0x18806e9a0
187faf190	add x0,x22,#0x30
187faf194	add x1,x20,#0x30
187faf198	bl 0x18806e9a0
187faf19c	mov x2,sp
187faf1a0	mov x0,x19
187faf1a4	bl 0x1880143b0
187faf1a8	add x0,x22,#0x30
187faf1ac	bl 0x18806e9b0
187faf1b0	add x0,x22,#0x28
187faf1b4	bl 0x18806e9b0
187faf1b8	add x0,x21,#0x30
187faf1bc	bl 0x18806e9b0
187faf1c0	add x0,x21,#0x28
187faf1c4	bl 0x18806e9b0
187faf1c8	mov x0,x19
187faf1cc	bl 0x18806ead0
187faf1d0	ldp x29,x30,[sp, #0xb0]
187faf1d4	ldp x20,x19,[sp, #0xa0]
187faf1d8	ldp x22,x21,[sp, #0x90]
187faf1dc	ldp x24,x23,[sp, #0x80]
187faf1e0	ldp d9,d8,[sp, #0x70]
187faf1e4	add sp,sp,#0xc0
187faf1e8	retab
187faf1ec	mov x19,x0
187faf1f0	add x0,x22,#0x30
187faf1f4	bl 0x18806e9b0
187faf1f8	add x0,x22,#0x28
187faf1fc	bl 0x18806e9b0
187faf200	add x0,x21,#0x30
187faf204	bl 0x18806e9b0
187faf208	add x0,x21,#0x28
187faf20c	bl 0x18806e9b0
187faf210	mov x0,x19
187faf214	bl 0x18806c090
187faf218	mov x19,x0
187faf21c	add x0,x21,#0x30
187faf220	bl 0x18806e9b0
187faf224	add x0,x21,#0x28
187faf228	bl 0x18806e9b0
187faf22c	mov x0,x19
187faf230	bl 0x18806c090
