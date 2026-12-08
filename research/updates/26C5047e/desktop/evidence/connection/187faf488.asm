187faf488	pacibsp
187faf48c	sub sp,sp,#0x60
187faf490	stp x22,x21,[sp, #0x30]
187faf494	stp x20,x19,[sp, #0x40]
187faf498	stp x29,x30,[sp, #0x50]
187faf49c	add x29,sp,#0x50
187faf4a0	mov x19,x0
187faf4a4	mov x21,sp
187faf4a8	ldr x8,[x0, #0x20]
187faf4ac	ldr x20,[x8, #0x8]
187faf4b0	adrp x16,0x1e01eb000
187faf4b4	ldr x16,[x16, #0x5a8]
187faf4b8	mov x17,x21
187faf4bc	movk x17,#0x6ae1, LSL #48
187faf4c0	pacda x16,x17
187faf4c4	str x16,[sp]
187faf4c8	adrp x8,0x187fc2000
187faf4cc	ldr d0,[x8, #0xf80]
187faf4d0	str d0,[sp, #0x8]
187faf4d4	add x8,x21,#0x10
187faf4d8	adrp x16,0x187faf000
187faf4dc	add x16,x16,#0x538
187faf4e0	pacia x16,x8
187faf4e4	adrp x8,0x1e274b000
187faf4e8	add x8,x8,#0x260
187faf4ec	stp x16,x8,[sp, #0x10]
187faf4f0	add x0,x21,#0x20
187faf4f4	add x1,x19,#0x28
187faf4f8	bl 0x18806e9a0
187faf4fc	add x0,x21,#0x28
187faf500	add x1,x19,#0x30
187faf504	bl 0x18806e9a0
187faf508	mov x1,sp
187faf50c	mov x0,x20
187faf510	bl 0x188076420
187faf514	add x0,x21,#0x28
187faf518	bl 0x18806e9b0
187faf51c	add x0,x21,#0x20
187faf520	bl 0x18806e9b0
187faf524	ldp x29,x30,[sp, #0x50]
187faf528	ldp x20,x19,[sp, #0x40]
187faf52c	ldp x22,x21,[sp, #0x30]
187faf530	add sp,sp,#0x60
187faf534	retab
