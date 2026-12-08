187faf234	pacibsp
187faf238	sub sp,sp,#0x60
187faf23c	stp x22,x21,[sp, #0x30]
187faf240	stp x20,x19,[sp, #0x40]
187faf244	stp x29,x30,[sp, #0x50]
187faf248	add x29,sp,#0x50
187faf24c	mov x19,x0
187faf250	mov x21,sp
187faf254	ldr x8,[x0, #0x20]
187faf258	ldr x20,[x8, #0x8]
187faf25c	adrp x16,0x1e01eb000
187faf260	ldr x16,[x16, #0x5a8]
187faf264	mov x17,x21
187faf268	movk x17,#0x6ae1, LSL #48
187faf26c	pacda x16,x17
187faf270	str x16,[sp]
187faf274	adrp x8,0x187fc2000
187faf278	ldr d0,[x8, #0xf80]
187faf27c	str d0,[sp, #0x8]
187faf280	add x8,x21,#0x10
187faf284	adrp x16,0x187faf000
187faf288	add x16,x16,#0x2e4
187faf28c	pacia x16,x8
187faf290	adrp x8,0x1e274b000
187faf294	add x8,x8,#0x260
187faf298	stp x16,x8,[sp, #0x10]
187faf29c	add x0,x21,#0x20
187faf2a0	add x1,x19,#0x28
187faf2a4	bl 0x18806e9a0
187faf2a8	add x0,x21,#0x28
187faf2ac	add x1,x19,#0x30
187faf2b0	bl 0x18806e9a0
187faf2b4	mov x1,sp
187faf2b8	mov x0,x20
187faf2bc	bl 0x188076420
187faf2c0	add x0,x21,#0x28
187faf2c4	bl 0x18806e9b0
187faf2c8	add x0,x21,#0x20
187faf2cc	bl 0x18806e9b0
187faf2d0	ldp x29,x30,[sp, #0x50]
187faf2d4	ldp x20,x19,[sp, #0x40]
187faf2d8	ldp x22,x21,[sp, #0x30]
187faf2dc	add sp,sp,#0x60
187faf2e0	retab
