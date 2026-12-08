182ad0b54	pacibsp
182ad0b58	sub sp,sp,#0x40
182ad0b5c	stp x29,x30,[sp, #0x30]
182ad0b60	add x29,sp,#0x30
182ad0b64	adrp x8,0x1e01cb000
182ad0b68	ldr x8,[x8, #0xd68]
182ad0b6c	ldr x8,[x8]
182ad0b70	stur x8,[x29, #-0x8]
182ad0b74	mov x8,sp
182ad0b78	adrp x16,0x1e01cb000
182ad0b7c	ldr x16,[x16, #0xd48]
182ad0b80	mov x17,x8
182ad0b84	movk x17,#0x6ae1, LSL #48
182ad0b88	pacda x16,x17
182ad0b8c	str x16,[sp]
182ad0b90	adrp x9,0x182c55000
182ad0b94	ldr d0,[x9, #0x268]
182ad0b98	str d0,[sp, #0x8]
182ad0b9c	add x8,x8,#0x10
182ad0ba0	adrp x16,0x182ad0000
182ad0ba4	add x16,x16,#0xc10
182ad0ba8	pacia x16,x8
182ad0bac	adrp x8,0x1e0239000
182ad0bb0	add x8,x8,#0x5e0
182ad0bb4	stp x16,x8,[sp, #0x10]
182ad0bb8	str x0,[sp, #0x20]
182ad0bbc	adrp x8,0x1eb1b9000
182ad0bc0	ldr x8,[x8, #0xaa8]
182ad0bc4	cmn x8,#0x1
182ad0bc8	b.ne 0x182ad0bf8
182ad0bcc	adrp x8,0x1eb1ac000
182ad0bd0	ldr s0,[x8, #0xc54]
182ad0bd4	ldur x8,[x29, #-0x8]
182ad0bd8	adrp x9,0x1e01cb000
182ad0bdc	ldr x9,[x9, #0xd68]
182ad0be0	ldr x9,[x9]
182ad0be4	cmp x9,x8
182ad0be8	b.ne 0x182ad0c0c
182ad0bec	ldp x29,x30,[sp, #0x30]
182ad0bf0	add sp,sp,#0x40
182ad0bf4	retab
182ad0bf8	adrp x0,0x1eb1b9000
182ad0bfc	add x0,x0,#0xaa8
182ad0c00	mov x1,sp
182ad0c04	bl 0x188076560
182ad0c08	b 0x182ad0bcc
182ad0c0c	bl 0x18806c140
