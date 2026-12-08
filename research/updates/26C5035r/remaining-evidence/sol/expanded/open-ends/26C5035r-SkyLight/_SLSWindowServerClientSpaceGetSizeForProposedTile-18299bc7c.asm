18299bc7c	pacibsp
18299bc80	sub sp,sp,#0xc0
18299bc84	stp d9,d8,[sp, #0x80]
18299bc88	stp x22,x21,[sp, #0x90]
18299bc8c	stp x20,x19,[sp, #0xa0]
18299bc90	stp x29,x30,[sp, #0xb0]
18299bc94	add x29,sp,#0xb0
18299bc98	mov x19,x2
18299bc9c	mov x20,x1
18299bca0	adrp x8,0x1e01cb000
18299bca4	ldr x8,[x8, #0xd68]
18299bca8	ldr x8,[x8]
18299bcac	stur x8,[x29, #-0x38]
18299bcb0	add x21,sp,#0x38
18299bcb4	stp xzr,x21,[sp, #0x38]
18299bcb8	adrp x8,0x182c55000
18299bcbc	ldr d0,[x8, #0xc48]
18299bcc0	str d0,[sp, #0x48]
18299bcc4	add x8,x21,#0x18
18299bcc8	adrp x16,0x182c3b000
18299bccc	add x16,x16,#0x558
18299bcd0	pacia x16,x8
18299bcd4	str x16,[sp, #0x50]
18299bcd8	add x8,x21,#0x20
18299bcdc	adrp x16,0x182c3b000
18299bce0	add x16,x16,#0x564
18299bce4	pacia x16,x8
18299bce8	adrp x8,0x182c78000
18299bcec	add x8,x8,#0xae0
18299bcf0	stp x16,x8,[sp, #0x58]
18299bcf4	adrp x8,0x1e0164000
18299bcf8	ldr x8,[x8, #0xda0]
18299bcfc	ldr q0,[x8]
18299bd00	stur q0,[sp, #0x68]
18299bd04	adrp x1,0x182ca0000
18299bd08	add x1,x1,#0x9fd
18299bd0c	bl 0x182991e58
18299bd10	mov x8,sp
18299bd14	adrp x16,0x1e01cb000
18299bd18	ldr x16,[x16, #0xd48]
18299bd1c	mov x17,x8
18299bd20	movk x17,#0x6ae1, LSL #48
18299bd24	pacda x16,x17
18299bd28	str x16,[sp]
18299bd2c	adrp x9,0x182c55000
18299bd30	ldr d0,[x9, #0x228]
18299bd34	str d0,[sp, #0x8]
18299bd38	add x8,x8,#0x10
18299bd3c	adrp x16,0x18299b000
18299bd40	add x16,x16,#0xdd0
18299bd44	pacia x16,x8
18299bd48	adrp x8,0x1e2230000
18299bd4c	add x8,x8,#0xcb8
18299bd50	stp x16,x8,[sp, #0x10]
18299bd54	str w0,[sp, #0x30]
18299bd58	stp x21,x20,[sp, #0x20]
18299bd5c	mov x1,sp
18299bd60	mov x0,x19
18299bd64	bl 0x182a59a60
18299bd68	ldr x8,[sp, #0x40]
18299bd6c	ldp d8,d9,[x8, #0x30]
18299bd70	add x0,sp,#0x38
18299bd74	mov w1,#0x8
18299bd78	bl 0x18806c020
18299bd7c	ldur x8,[x29, #-0x38]
18299bd80	adrp x9,0x1e01cb000
18299bd84	ldr x9,[x9, #0xd68]
18299bd88	ldr x9,[x9]
18299bd8c	cmp x9,x8
18299bd90	b.ne 0x18299bdb4
18299bd94	mov v0.16B,v8.16B
18299bd98	mov v1.16B,v9.16B
18299bd9c	ldp x29,x30,[sp, #0xb0]
18299bda0	ldp x20,x19,[sp, #0xa0]
18299bda4	ldp x22,x21,[sp, #0x90]
18299bda8	ldp d9,d8,[sp, #0x80]
18299bdac	add sp,sp,#0xc0
18299bdb0	retab
18299bdb4	bl 0x18806c140
18299bdb8	mov x19,x0
18299bdbc	add x0,sp,#0x38
18299bdc0	mov w1,#0x8
18299bdc4	bl 0x18806c020
18299bdc8	mov x0,x19
18299bdcc	bl 0x18806c090
