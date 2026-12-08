18df59c80	pacibsp
18df59c84	sub sp,sp,#0x40
18df59c88	stp x20,x19,[sp, #0x20]
18df59c8c	stp x29,x30,[sp, #0x30]
18df59c90	add x29,sp,#0x30
18df59c94	mov x19,x2
18df59c98	mov x20,x0
18df59c9c	adrp x8,0x1e01cb000
18df59ca0	ldr x8,[x8, #0xd68]
18df59ca4	ldr x8,[x8]
18df59ca8	str x8,[sp, #0x18]
18df59cac	mov x0,x2
18df59cb0	mov w1,#0x0
18df59cb4	bl 0x18de28c88
18df59cb8	mov x8,#0x0
18df59cbc	mov w9,#0x3
18df59cc0	adrp x10,0x18e24a000
18df59cc4	add x10,x10,#0x89c
18df59cc8	ldrh w11,[x10, x8, LSL #0x1]
18df59ccc	cmp w0,w11
18df59cd0	b.eq 0x18df59ce4
18df59cd4	add x8,x8,#0x1
18df59cd8	subs x9,x9,#0x1
18df59cdc	b.ne 0x18df59cc8
18df59ce0	b 0x18df59cf8
18df59ce4	bl 0x18de2938c
18df59ce8	mov x1,x0
18df59cec	ldr x0,[x20, #0x10]
18df59cf0	mov w2,#0x10000
18df59cf4	bl 0x18de3b0bc
18df59cf8	adrp x8,0x1e0824000
18df59cfc	ldr x8,[x8, #0x150]
18df59d00	stp x20,x8,[sp, #0x8]
18df59d04	adrp x8,0x1f4a1f000
18df59d08	add x1,x8,#0xcb0
18df59d0c	add x0,sp,#0x8
18df59d10	mov x2,x19
18df59d14	bl 0x190108ea0
18df59d18	ldr x8,[sp, #0x18]
18df59d1c	adrp x9,0x1e01cb000
18df59d20	ldr x9,[x9, #0xd68]
18df59d24	ldr x9,[x9]
18df59d28	cmp x9,x8
18df59d2c	b.ne 0x18df59d40
18df59d30	ldp x29,x30,[sp, #0x30]
18df59d34	ldp x20,x19,[sp, #0x20]
18df59d38	add sp,sp,#0x40
18df59d3c	retab
18df59d40	bl 0x1900f5ac0
