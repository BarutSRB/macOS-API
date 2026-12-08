18b4e9c88	pacibsp
18b4e9c8c	stp x22,x21,[sp, #-0x30]!
18b4e9c90	stp x20,x19,[sp, #0x10]
18b4e9c94	stp x29,x30,[sp, #0x20]
18b4e9c98	add x29,sp,#0x20
18b4e9c9c	mov x19,x0
18b4e9ca0	adrp x8,0x1eb4c8000
18b4e9ca4	ldr x8,[x8, #0x470]
18b4e9ca8	ldr x0,[x0, x8#0x0]
18b4e9cac	bl 0x190108f10
18b4e9cb0	adrp x8,0x1eb4c8000
18b4e9cb4	ldr x8,[x8, #0x468]
18b4e9cb8	ldr x0,[x19, x8#0x0]
18b4e9cbc	bl 0x190108f10
18b4e9cc0	adrp x8,0x1eb4c8000
18b4e9cc4	ldr x8,[x8, #0x478]
18b4e9cc8	ldr x0,[x19, x8#0x0]
18b4e9ccc	bl 0x190108f10
18b4e9cd0	adrp x8,0x1eb4c8000
18b4e9cd4	ldr x8,[x8, #0x480]
18b4e9cd8	ldr x0,[x19, x8#0x0]
18b4e9cdc	bl 0x190108f10
18b4e9ce0	adrp x8,0x1eb4c8000
18b4e9ce4	ldr x8,[x8, #0x488]
18b4e9ce8	add x0,x19,x8
18b4e9cec	adrp x20,0x1ed99b000
18b4e9cf0	add x20,x20,#0xec0
18b4e9cf4	adrp x21,0x18b7d7000
18b4e9cf8	add x21,x21,#0x500
18b4e9cfc	mov x1,x20
18b4e9d00	mov x2,x21
18b4e9d04	bl 0x18b219a74
18b4e9d08	adrp x8,0x1eb4c8000
18b4e9d0c	ldr x8,[x8, #0x498]
18b4e9d10	add x0,x19,x8
18b4e9d14	mov x1,x20
18b4e9d18	mov x2,x21
18b4e9d1c	bl 0x18b219a74
18b4e9d20	adrp x8,0x1eb4c8000
18b4e9d24	ldr x8,[x8, #0x4a0]
18b4e9d28	add x0,x19,x8
18b4e9d2c	mov x1,x20
18b4e9d30	mov x2,x21
18b4e9d34	bl 0x18b219a74
18b4e9d38	adrp x8,0x1eb4c8000
18b4e9d3c	ldr x8,[x8, #0x4a8]
18b4e9d40	add x0,x19,x8
18b4e9d44	mov x1,x20
18b4e9d48	mov x2,x21
18b4e9d4c	bl 0x18b219a74
18b4e9d50	adrp x8,0x1eb4c8000
18b4e9d54	ldr x8,[x8, #0x4b0]
18b4e9d58	add x0,x19,x8
18b4e9d5c	mov x1,x20
18b4e9d60	mov x2,x21
18b4e9d64	bl 0x18b219a74
18b4e9d68	adrp x8,0x1eb4c8000
18b4e9d6c	ldr x8,[x8, #0x4b8]
18b4e9d70	add x0,x19,x8
18b4e9d74	mov x1,x20
18b4e9d78	mov x2,x21
18b4e9d7c	bl 0x18b219a74
18b4e9d80	adrp x8,0x1eb4c8000
18b4e9d84	ldr x8,[x8, #0x4c0]
18b4e9d88	add x0,x19,x8
18b4e9d8c	mov x1,x20
18b4e9d90	mov x2,x21
18b4e9d94	bl 0x18b219a74
18b4e9d98	adrp x8,0x1eb4c8000
18b4e9d9c	ldr x8,[x8, #0x458]
18b4e9da0	ldr x0,[x19, x8#0x0]
18b4e9da4	bl 0x190108f10
18b4e9da8	adrp x8,0x1eb4c8000
18b4e9dac	ldr x8,[x8, #0x450]
18b4e9db0	ldr x0,[x19, x8#0x0]
18b4e9db4	bl 0x1901095f0
18b4e9db8	adrp x8,0x1eb4c8000
18b4e9dbc	ldr x8,[x8, #0x4c8]
18b4e9dc0	ldr x0,[x19, x8#0x0]
18b4e9dc4	ldp x29,x30,[sp, #0x20]
18b4e9dc8	ldp x20,x19,[sp, #0x10]
18b4e9dcc	ldp x22,x21,[sp], #0x30
18b4e9dd0	autibsp
18b4e9dd4	eor x16,x30,x30, LSL #0x1
18b4e9dd8	tbz x16,#0x3e,0x18b4e9de0
18b4e9ddc	brk #0xc471
18b4e9de0	b 0x190109c20
