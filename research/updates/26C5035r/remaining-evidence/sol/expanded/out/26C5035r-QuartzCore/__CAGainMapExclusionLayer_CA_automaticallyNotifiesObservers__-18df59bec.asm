18df59bec	pacibsp
18df59bf0	sub sp,sp,#0x40
18df59bf4	stp x20,x19,[sp, #0x20]
18df59bf8	stp x29,x30,[sp, #0x30]
18df59bfc	add x29,sp,#0x30
18df59c00	mov x19,x2
18df59c04	mov x20,x0
18df59c08	adrp x8,0x1e01cb000
18df59c0c	ldr x8,[x8, #0xd68]
18df59c10	ldr x8,[x8]
18df59c14	str x8,[sp, #0x18]
18df59c18	adrp x8,0x1e0827000
18df59c1c	ldr x0,[x8, #0xe90]
18df59c20	bl 0x190108eb0
18df59c24	cmp x19,x0
18df59c28	b.eq 0x18df59c50
18df59c2c	adrp x8,0x1e0824000
18df59c30	ldr x8,[x8, #0x148]
18df59c34	stp x20,x8,[sp, #0x8]
18df59c38	adrp x8,0x1f5057000
18df59c3c	add x1,x8,#0x1c7
18df59c40	add x0,sp,#0x8
18df59c44	mov x2,x19
18df59c48	bl 0x190108ea0
18df59c4c	b 0x18df59c54
18df59c50	mov w0,#0x0
18df59c54	ldr x8,[sp, #0x18]
18df59c58	adrp x9,0x1e01cb000
18df59c5c	ldr x9,[x9, #0xd68]
18df59c60	ldr x9,[x9]
18df59c64	cmp x9,x8
18df59c68	b.ne 0x18df59c7c
18df59c6c	ldp x29,x30,[sp, #0x30]
18df59c70	ldp x20,x19,[sp, #0x20]
18df59c74	add sp,sp,#0x40
18df59c78	retab
18df59c7c	bl 0x1900f5ac0
