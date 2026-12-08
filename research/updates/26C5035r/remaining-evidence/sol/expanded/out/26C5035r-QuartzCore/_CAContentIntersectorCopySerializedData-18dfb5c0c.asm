18dfb5c0c	pacibsp
18dfb5c10	sub sp,sp,#0x50
18dfb5c14	stp x22,x21,[sp, #0x20]
18dfb5c18	stp x20,x19,[sp, #0x30]
18dfb5c1c	stp x29,x30,[sp, #0x40]
18dfb5c20	add x29,sp,#0x40
18dfb5c24	adrp x8,0x1e01cb000
18dfb5c28	ldr x8,[x8, #0xd68]
18dfb5c2c	ldr x8,[x8]
18dfb5c30	str x8,[sp, #0x18]
18dfb5c34	cbz x0,0x18dfb5cb4
18dfb5c38	mov x20,x0
18dfb5c3c	mov x19,#0x0
18dfb5c40	ldp x9,x8,[x0]
18dfb5c44	subs x21,x8,x9
18dfb5c48	b.eq 0x18dfb5cb8
18dfb5c4c	asr x8,x21,#0x3
18dfb5c50	cmp x8,#0xbb8
18dfb5c54	b.hi 0x18dfb5cb8
18dfb5c58	lsr x8,x21,#0x3
18dfb5c5c	mov x9,#0x5452
18dfb5c60	movk x9,#0x494e, LSL #16
18dfb5c64	movk x9,#0x1, LSL #32
18dfb5c68	movk x9,#0x8, LSL #48
18dfb5c6c	stur x9,[sp, #0xc]
18dfb5c70	str w8,[sp, #0x14]
18dfb5c74	adrp x8,0x1e0163000
18dfb5c78	ldr x8,[x8, #0xfc8]
18dfb5c7c	ldr x0,[x8]
18dfb5c80	add x1,x21,#0xc
18dfb5c84	bl 0x1900ff0d0
18dfb5c88	mov x19,x0
18dfb5c8c	cbz x0,0x18dfb5cb8
18dfb5c90	add x1,sp,#0xc
18dfb5c94	mov x0,x19
18dfb5c98	mov w2,#0xc
18dfb5c9c	bl 0x1900ff0b0
18dfb5ca0	ldr x1,[x20]
18dfb5ca4	mov x0,x19
18dfb5ca8	mov x2,x21
18dfb5cac	bl 0x1900ff0b0
18dfb5cb0	b 0x18dfb5cb8
18dfb5cb4	mov x19,#0x0
18dfb5cb8	ldr x8,[sp, #0x18]
18dfb5cbc	adrp x9,0x1e01cb000
18dfb5cc0	ldr x9,[x9, #0xd68]
18dfb5cc4	ldr x9,[x9]
18dfb5cc8	cmp x9,x8
18dfb5ccc	b.ne 0x18dfb5ce8
18dfb5cd0	mov x0,x19
18dfb5cd4	ldp x29,x30,[sp, #0x40]
18dfb5cd8	ldp x20,x19,[sp, #0x30]
18dfb5cdc	ldp x22,x21,[sp, #0x20]
18dfb5ce0	add sp,sp,#0x50
18dfb5ce4	retab
18dfb5ce8	bl 0x1900f5ac0
