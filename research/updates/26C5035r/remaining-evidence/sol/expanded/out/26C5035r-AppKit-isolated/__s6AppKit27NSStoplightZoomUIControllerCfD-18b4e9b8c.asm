18b4e9b8c	pacibsp
18b4e9b90	sub sp,sp,#0x40
18b4e9b94	stp x22,x21,[sp, #0x10]
18b4e9b98	stp x20,x19,[sp, #0x20]
18b4e9b9c	stp x29,x30,[sp, #0x30]
18b4e9ba0	add x29,sp,#0x30
18b4e9ba4	adrp x8,0x1eb4c8000
18b4e9ba8	ldr x19,[x8, #0x458]
18b4e9bac	ldr x0,[x20, x19#0x0]
18b4e9bb0	bl 0x19005d9d0
18b4e9bb4	ldr x0,[x20, x19#0x0]
18b4e9bb8	str xzr,[x20, x19#0x0]
18b4e9bbc	bl 0x190108f10
18b4e9bc0	bl 0x18b4ecf38
18b4e9bc4	adrp x8,0x1eb4c8000
18b4e9bc8	ldr x9,[x8, #0x460]
18b4e9bcc	add x8,x20,x9
18b4e9bd0	ldrb w9,[x8, #0x8]
18b4e9bd4	cmp w9,#0x1
18b4e9bd8	b.eq 0x18b4e9c1c
18b4e9bdc	ldr x19,[x8]
18b4e9be0	str xzr,[x8]
18b4e9be4	mov w9,#0x1
18b4e9be8	strb w9,[x8, #0x8]
18b4e9bec	adrp x8,0x1ed99d000
18b4e9bf0	add x8,x8,#0x1e0
18b4e9bf4	ldr x0,[x8]
18b4e9bf8	cbz x0,0x18b4e9c5c
18b4e9bfc	bl 0x190062e50
18b4e9c00	mov x29,x29
18b4e9c04	bl 0x190108f50
18b4e9c08	mov x21,x0
18b4e9c0c	mov x2,x19
18b4e9c10	bl 0x190037f50
18b4e9c14	mov x0,x21
18b4e9c18	bl 0x190108f10
18b4e9c1c	adrp x8,0x1eb4c8000
18b4e9c20	ldr x8,[x8, #0x468]
18b4e9c24	ldr x0,[x20, x8#0x0]
18b4e9c28	str xzr,[x20, x8#0x0]
18b4e9c2c	bl 0x190108f10
18b4e9c30	bl 0x18b4f1600
18b4e9c34	adrp x8,0x1f54e2000
18b4e9c38	add x1,x8,#0x1b0
18b4e9c3c	stp x20,x0,[sp]
18b4e9c40	mov x0,sp
18b4e9c44	bl 0x190108ea0
18b4e9c48	ldp x29,x30,[sp, #0x30]
18b4e9c4c	ldp x20,x19,[sp, #0x20]
18b4e9c50	ldp x22,x21,[sp, #0x10]
18b4e9c54	add sp,sp,#0x40
18b4e9c58	retab
18b4e9c5c	brk #0x1
