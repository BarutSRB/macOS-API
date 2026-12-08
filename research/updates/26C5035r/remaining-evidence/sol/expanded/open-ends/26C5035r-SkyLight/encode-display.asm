182af2988	pacibsp
182af298c	sub sp,sp,#0x1d0
182af2990	stp d9,d8,[sp, #0x160]
182af2994	stp x28,x27,[sp, #0x170]
182af2998	stp x26,x25,[sp, #0x180]
182af299c	stp x24,x23,[sp, #0x190]
182af29a0	stp x22,x21,[sp, #0x1a0]
182af29a4	stp x20,x19,[sp, #0x1b0]
182af29a8	stp x29,x30,[sp, #0x1c0]
182af29ac	add x29,sp,#0x1c0
182af29b0	mov x23,x1
182af29b4	mov x19,x0
182af29b8	adrp x8,0x1e01cb000
182af29bc	ldr x8,[x8, #0xd68]
182af29c0	ldr x8,[x8]
182af29c4	stur x8,[x29, #-0x70]
182af29c8	ldp x9,x8,[x0]
182af29cc	sub x20,x8,x9
182af29d0	add x1,x20,#0x4
182af29d4	bl 0x1828fea2c
182af29d8	ldr x8,[x19]
182af29dc	mov w9,#0xa
182af29e0	str w9,[x8, x20#0x0]
182af29e4	ldr x16,[x23]
182af29e8	mov x24,x23
182af29ec	movk x24,#0xc333, LSL #48
182af29f0	mov x17,x23
182af29f4	movk x17,#0xc333, LSL #48
182af29f8	autda x16,x17
182af29fc	ldr x8,[x16, #0x28]!
182af2a00	mov x0,x23
182af2a04	movk x16,#0x1608, LSL #48
182af2a08	blraa x8,x16
182af2a0c	mov x21,x0
182af2a10	ldp x9,x8,[x19]
182af2a14	sub x20,x8,x9
182af2a18	add x1,x20,#0x4
182af2a1c	mov x0,x19
182af2a20	bl 0x1828fea2c
182af2a24	mov x17,x23
182af2a28	ldr x8,[x19]
182af2a2c	str w21,[x8, x20#0x0]
182af2a30	ldr x16,[x23]
182af2a34	movk x17,#0xc333, LSL #48
182af2a38	autda x16,x17
182af2a3c	mov x17,x16
182af2a40	xpacd x17
182af2a44	cmp x16,x17
182af2a48	b.eq 0x182af2a50
182af2a4c	brk #0xc472
182af2a50	add x8,x16,#0x520
182af2a54	ldr x9,[x16, #0x520]
182af2a58	mov x0,x23
182af2a5c	mov x17,x8
182af2a60	movk x17,#0x79f1, LSL #48
182af2a64	blraa x9,x17
182af2a68	mov x21,x0
182af2a6c	ldp x9,x8,[x19]
182af2a70	sub x20,x8,x9
182af2a74	add x1,x20,#0x4
182af2a78	mov x0,x19
182af2a7c	bl 0x1828fea2c
182af2a80	mov x17,x23
182af2a84	ldr x8,[x19]
182af2a88	str w21,[x8, x20#0x0]
182af2a8c	ldr x16,[x23]
182af2a90	movk x17,#0xc333, LSL #48
182af2a94	autda x16,x17
182af2a98	mov x17,x16
182af2a9c	xpacd x17
182af2aa0	cmp x16,x17
182af2aa4	b.eq 0x182af2aac
182af2aa8	brk #0xc472
182af2aac	add x8,x16,#0x520
182af2ab0	ldr x9,[x16, #0x520]
182af2ab4	mov x0,x23
182af2ab8	mov x17,x8
182af2abc	movk x17,#0x79f1, LSL #48
182af2ac0	blraa x9,x17
182af2ac4	mov x21,x0
182af2ac8	ldp x9,x8,[x19]
182af2acc	sub x20,x8,x9
182af2ad0	add x1,x20,#0x4
182af2ad4	mov x0,x19
182af2ad8	bl 0x1828fea2c
182af2adc	ldr x8,[x19]
182af2ae0	str w21,[x8, x20#0x0]
182af2ae4	ldr x16,[x23]
182af2ae8	mov x17,x23
182af2aec	movk x17,#0xc333, LSL #48
182af2af0	autda x16,x17
182af2af4	ldr x8,[x16, #0x48]!
182af2af8	mov x0,x23
182af2afc	movk x16,#0x1eeb, LSL #48
182af2b00	blraa x8,x16
182af2b04	mov x21,x0
182af2b08	ldp x9,x8,[x19]
182af2b0c	sub x20,x8,x9
182af2b10	add x1,x20,#0x4
182af2b14	mov x0,x19
182af2b18	bl 0x1828fea2c
182af2b1c	ldr x8,[x19]
182af2b20	str w21,[x8, x20#0x0]
182af2b24	ldr x16,[x23]
182af2b28	mov x17,x23
182af2b2c	movk x17,#0xc333, LSL #48
182af2b30	autda x16,x17
182af2b34	ldr x8,[x16, #0x40]!
182af2b38	mov x0,x23
182af2b3c	movk x16,#0x5e61, LSL #48
182af2b40	blraa x8,x16
182af2b44	mov x21,x0
182af2b48	ldp x9,x8,[x19]
182af2b4c	sub x20,x8,x9
182af2b50	add x1,x20,#0x4
182af2b54	mov x0,x19
182af2b58	bl 0x1828fea2c
182af2b5c	ldr x8,[x19]
182af2b60	str w21,[x8, x20#0x0]
182af2b64	ldr x16,[x23]
182af2b68	mov x17,x23
182af2b6c	movk x17,#0xc333, LSL #48
182af2b70	autda x16,x17
182af2b74	ldr x8,[x16, #0x38]!
182af2b78	mov x0,x23
182af2b7c	movk x16,#0x1363, LSL #48
182af2b80	blraa x8,x16
182af2b84	mov x21,x0
182af2b88	ldp x9,x8,[x19]
182af2b8c	sub x20,x8,x9
182af2b90	add x1,x20,#0x4
182af2b94	mov x0,x19
182af2b98	bl 0x1828fea2c
182af2b9c	ldr x8,[x19]
182af2ba0	str w21,[x8, x20#0x0]
182af2ba4	ldr w20,[x23, #0x470]
182af2ba8	ldp x9,x8,[x19]
182af2bac	sub x21,x8,x9
182af2bb0	add x1,x21,#0x4
182af2bb4	mov x0,x19
182af2bb8	bl 0x1828fea2c
182af2bbc	ldr x8,[x19]
182af2bc0	str w20,[x8, x21#0x0]
182af2bc4	ldr x16,[x23]
182af2bc8	mov x17,x23
182af2bcc	movk x17,#0xc333, LSL #48
182af2bd0	autda x16,x17
182af2bd4	ldr x8,[x16, #0x68]!
182af2bd8	mov x0,x23
182af2bdc	movk x16,#0xca8, LSL #48
182af2be0	blraa x8,x16
182af2be4	mov x21,x0
182af2be8	ldp x9,x8,[x19]
182af2bec	sub x20,x8,x9
182af2bf0	add x1,x20,#0x4
182af2bf4	mov x0,x19
182af2bf8	bl 0x1828fea2c
182af2bfc	mov x17,x23
182af2c00	ldr x8,[x19]
182af2c04	str w21,[x8, x20#0x0]
182af2c08	ldr x16,[x23]
182af2c0c	movk x17,#0xc333, LSL #48
182af2c10	autda x16,x17
182af2c14	mov x17,x16
182af2c18	xpacd x17
182af2c1c	cmp x16,x17
182af2c20	b.eq 0x182af2c28
182af2c24	brk #0xc472
182af2c28	add x8,x16,#0x770
182af2c2c	ldr x9,[x16, #0x770]
182af2c30	mov x0,x23
182af2c34	mov x17,x8
182af2c38	movk x17,#0xdd59, LSL #48
182af2c3c	blraa x9,x17
182af2c40	mov x21,x0
182af2c44	ldp x9,x8,[x19]
182af2c48	sub x20,x8,x9
182af2c4c	add x1,x20,#0x4
182af2c50	mov x0,x19
182af2c54	bl 0x1828fea2c
182af2c58	mov x17,x23
182af2c5c	ldr x8,[x19]
182af2c60	str w21,[sp, #0x6c]
182af2c64	str w21,[x8, x20#0x0]
182af2c68	ldr x16,[x23]
182af2c6c	movk x17,#0xc333, LSL #48
182af2c70	autda x16,x17
182af2c74	mov x17,x16
182af2c78	xpacd x17
182af2c7c	cmp x16,x17
182af2c80	b.eq 0x182af2c88
182af2c84	brk #0xc472
182af2c88	add x8,x16,#0x330
182af2c8c	ldr x9,[x16, #0x330]
182af2c90	mov x0,x23
182af2c94	mov x17,x8
182af2c98	movk x17,#0xb898, LSL #48
182af2c9c	blraa x9,x17
182af2ca0	cbz x0,0x182af2cd0
182af2ca4	ldr x16,[x23]
182af2ca8	autda x16,x24
182af2cac	mov x17,#0x330
182af2cb0	add x16,x16,x17
182af2cb4	ldr x8,[x16]
182af2cb8	mov x0,x23
182af2cbc	movk x16,#0xb898, LSL #48
182af2cc0	blraa x8,x16
182af2cc4	bl 0x18807e7e0
182af2cc8	mov x22,x0
182af2ccc	b 0x182af2cd4
182af2cd0	mov w22,#0x0
182af2cd4	ldp x9,x8,[x19]
182af2cd8	sub x20,x8,x9
182af2cdc	add x1,x20,#0x4
182af2ce0	mov x0,x19
182af2ce4	bl 0x1828fea2c
182af2ce8	ldr x8,[x19]
182af2cec	str w22,[x8, x20#0x0]
182af2cf0	ldp x9,x8,[x19]
182af2cf4	sub x20,x8,x9
182af2cf8	add x1,x20,#0x4
182af2cfc	mov x0,x19
182af2d00	bl 0x1828fea2c
182af2d04	ldr x8,[x19]
182af2d08	str wzr,[x8, x20#0x0]
182af2d0c	ldr x16,[x23]
182af2d10	mov x17,x24
182af2d14	autda x16,x17
182af2d18	mov x17,x16
182af2d1c	xpacd x17
182af2d20	cmp x16,x17
182af2d24	b.eq 0x182af2d2c
182af2d28	brk #0xc472
182af2d2c	ldr x8,[x16]
182af2d30	mov x0,x23
182af2d34	movk x16,#0xe069, LSL #48
182af2d38	blraa x8,x16
182af2d3c	mov x22,x0
182af2d40	ldp x9,x8,[x19]
182af2d44	sub x20,x8,x9
182af2d48	add x1,x20,#0x4
182af2d4c	mov x0,x19
182af2d50	bl 0x1828fea2c
182af2d54	ldr x8,[x19]
182af2d58	str w22,[x8, x20#0x0]
182af2d5c	ldr x16,[x23]
182af2d60	autda x16,x24
182af2d64	ldr x8,[x16, #0x8]!
182af2d68	mov x0,x23
182af2d6c	movk x16,#0x3cc8, LSL #48
182af2d70	blraa x8,x16
182af2d74	mov x22,x0
182af2d78	ldp x9,x8,[x19]
182af2d7c	sub x20,x8,x9
182af2d80	add x1,x20,#0x4
182af2d84	mov x0,x19
182af2d88	bl 0x1828fea2c
182af2d8c	ldr x8,[x19]
182af2d90	str w22,[x8, x20#0x0]
182af2d94	ldr x16,[x23]
182af2d98	autda x16,x24
182af2d9c	ldr x8,[x16, #0x10]!
182af2da0	mov x0,x23
182af2da4	movk x16,#0xd70c, LSL #48
182af2da8	blraa x8,x16
182af2dac	mov x22,x0
182af2db0	ldp x9,x8,[x19]
182af2db4	sub x20,x8,x9
182af2db8	add x1,x20,#0x4
182af2dbc	mov x0,x19
182af2dc0	bl 0x1828fea2c
182af2dc4	ldr x8,[x19]
182af2dc8	str w22,[x8, x20#0x0]
182af2dcc	ldr x16,[x23]
182af2dd0	autda x16,x24
182af2dd4	ldr x8,[x16, #0x50]!
182af2dd8	mov x0,x23
182af2ddc	movk x16,#0x3a64, LSL #48
182af2de0	blraa x8,x16
182af2de4	stp x0,x1,[x29, #-0x80]
182af2de8	sub x1,x29,#0x80
182af2dec	mov x0,x19
182af2df0	bl 0x1828fe70c
182af2df4	ldr x16,[x23]
182af2df8	autda x16,x24
182af2dfc	ldr x8,[x16, #0xa8]!
182af2e00	mov x0,x23
182af2e04	movk x16,#0x79ac, LSL #48
182af2e08	blraa x8,x16
182af2e0c	stp d0,d1,[x29, #-0xa0]
182af2e10	stp d2,d3,[x29, #-0x90]
182af2e14	sub x1,x29,#0xa0
182af2e18	mov x0,x19
182af2e1c	bl 0x1828fe9a4
182af2e20	ldr x16,[x23]
182af2e24	autda x16,x24
182af2e28	ldr x8,[x16, #0xb0]!
182af2e2c	mov x0,x23
182af2e30	movk x16,#0x8060, LSL #48
182af2e34	blraa x8,x16
182af2e38	stp d0,d1,[x29, #-0xc0]
182af2e3c	stp d2,d3,[x29, #-0xb0]
182af2e40	sub x1,x29,#0xc0
182af2e44	mov x0,x19
182af2e48	bl 0x1828fe9a4
182af2e4c	ldr x16,[x23]
182af2e50	autda x16,x24
182af2e54	ldr x8,[x16, #0xb8]!
182af2e58	mov x0,x23
182af2e5c	movk x16,#0xb498, LSL #48
182af2e60	blraa x8,x16
182af2e64	stp d0,d1,[sp, #0xe0]
182af2e68	stp d2,d3,[sp, #0xf0]
182af2e6c	add x1,sp,#0xe0
182af2e70	mov x0,x19
182af2e74	bl 0x1828fe9a4
182af2e78	ldr x16,[x23]
182af2e7c	autda x16,x24
182af2e80	ldr x8,[x16, #0xe0]!
182af2e84	mov x0,x23
182af2e88	movk x16,#0xa824, LSL #48
182af2e8c	blraa x8,x16
182af2e90	stp d0,d1,[sp, #0xd0]
182af2e94	add x1,sp,#0xd0
182af2e98	mov x0,x19
182af2e9c	bl 0x1828fe934
182af2ea0	mov x17,x24
182af2ea4	ldr x16,[x23]
182af2ea8	autda x16,x17
182af2eac	mov x17,x16
182af2eb0	xpacd x17
182af2eb4	cmp x16,x17
182af2eb8	b.eq 0x182af2ec0
182af2ebc	brk #0xc472
182af2ec0	add x8,x16,#0x170
182af2ec4	ldr x9,[x16, #0x170]
182af2ec8	mov x0,x23
182af2ecc	mov x17,x8
182af2ed0	movk x17,#0x4fef, LSL #48
182af2ed4	blraa x9,x17
182af2ed8	mov x22,x0
182af2edc	ldp x9,x8,[x19]
182af2ee0	sub x20,x8,x9
182af2ee4	add x1,x20,#0x1
182af2ee8	mov x0,x19
182af2eec	bl 0x1828fea2c
182af2ef0	mov x17,x24
182af2ef4	ldr x8,[x19]
182af2ef8	strb w22,[x8, x20]
182af2efc	ldr x16,[x23]
182af2f00	autda x16,x17
182af2f04	mov x17,x16
182af2f08	xpacd x17
182af2f0c	cmp x16,x17
182af2f10	b.eq 0x182af2f18
182af2f14	brk #0xc472
182af2f18	add x8,x16,#0x198
182af2f1c	ldr x9,[x16, #0x198]
182af2f20	mov x0,x23
182af2f24	mov x17,x8
182af2f28	movk x17,#0x444a, LSL #48
182af2f2c	blraa x9,x17
182af2f30	mov x22,x0
182af2f34	ldp x9,x8,[x19]
182af2f38	sub x20,x8,x9
182af2f3c	add x1,x20,#0x1
182af2f40	mov x0,x19
182af2f44	bl 0x1828fea2c
182af2f48	mov x17,x24
182af2f4c	ldr x8,[x19]
182af2f50	strb w22,[x8, x20]
182af2f54	ldr x16,[x23]
182af2f58	autda x16,x17
182af2f5c	mov x17,x16
182af2f60	xpacd x17
182af2f64	cmp x16,x17
182af2f68	b.eq 0x182af2f70
182af2f6c	brk #0xc472
182af2f70	add x8,x16,#0x1a0
182af2f74	ldr x9,[x16, #0x1a0]
182af2f78	mov x0,x23
182af2f7c	mov x17,x8
182af2f80	movk x17,#0x9cb9, LSL #48
182af2f84	blraa x9,x17
182af2f88	mov x22,x0
182af2f8c	ldp x9,x8,[x19]
182af2f90	sub x20,x8,x9
182af2f94	add x1,x20,#0x1
182af2f98	mov x0,x19
182af2f9c	bl 0x1828fea2c
182af2fa0	mov x17,x24
182af2fa4	ldr x8,[x19]
182af2fa8	strb w22,[x8, x20]
182af2fac	ldr x16,[x23]
182af2fb0	autda x16,x17
182af2fb4	mov x17,x16
182af2fb8	xpacd x17
182af2fbc	cmp x16,x17
182af2fc0	b.eq 0x182af2fc8
182af2fc4	brk #0xc472
182af2fc8	add x8,x16,#0x1a8
182af2fcc	ldr x9,[x16, #0x1a8]
182af2fd0	mov x0,x23
182af2fd4	mov x17,x8
182af2fd8	movk x17,#0x1ffd, LSL #48
182af2fdc	blraa x9,x17
182af2fe0	mov x22,x0
182af2fe4	ldp x9,x8,[x19]
182af2fe8	sub x20,x8,x9
182af2fec	add x1,x20,#0x1
182af2ff0	mov x0,x19
182af2ff4	bl 0x1828fea2c
182af2ff8	mov x17,x24
182af2ffc	ldr x8,[x19]
182af3000	strb w22,[x8, x20]
182af3004	ldr x16,[x23]
182af3008	autda x16,x17
182af300c	mov x17,x16
182af3010	xpacd x17
182af3014	cmp x16,x17
182af3018	b.eq 0x182af3020
182af301c	brk #0xc472
182af3020	add x8,x16,#0x1b0
182af3024	ldr x9,[x16, #0x1b0]
182af3028	mov x0,x23
182af302c	mov x17,x8
182af3030	movk x17,#0xf084, LSL #48
182af3034	blraa x9,x17
182af3038	mov x22,x0
182af303c	ldp x9,x8,[x19]
182af3040	sub x20,x8,x9
182af3044	add x1,x20,#0x1
182af3048	mov x0,x19
182af304c	bl 0x1828fea2c
182af3050	ldr x8,[x19]
182af3054	strb w22,[x8, x20]
182af3058	ldp x9,x8,[x19]
182af305c	sub x20,x8,x9
182af3060	add x1,x20,#0x1
182af3064	mov x0,x19
182af3068	bl 0x1828fea2c
182af306c	mov x17,x24
182af3070	ldr x8,[x19]
182af3074	strb wzr,[x8, x20]
182af3078	ldr x16,[x23]
182af307c	autda x16,x17
182af3080	mov x17,x16
182af3084	xpacd x17
182af3088	cmp x16,x17
182af308c	b.eq 0x182af3094
182af3090	brk #0xc472
182af3094	add x8,x16,#0x1e0
182af3098	ldr x9,[x16, #0x1e0]
182af309c	mov x0,x23
182af30a0	mov x17,x8
182af30a4	movk x17,#0x9f26, LSL #48
182af30a8	blraa x9,x17
182af30ac	mov x22,x0
182af30b0	ldp x9,x8,[x19]
182af30b4	sub x20,x8,x9
182af30b8	add x1,x20,#0x1
182af30bc	mov x0,x19
182af30c0	bl 0x1828fea2c
182af30c4	ldr x8,[x19]
182af30c8	strb w22,[x8, x20]
182af30cc	ldp x9,x8,[x19]
182af30d0	sub x20,x8,x9
182af30d4	add x1,x20,#0x1
182af30d8	mov x0,x19
182af30dc	bl 0x1828fea2c
182af30e0	ldr x8,[x19]
182af30e4	strb wzr,[x8, x20]
182af30e8	ldp x9,x8,[x19]
182af30ec	sub x20,x8,x9
182af30f0	add x1,x20,#0x1
182af30f4	mov x0,x19
182af30f8	bl 0x1828fea2c
182af30fc	mov x17,x24
182af3100	mov w8,#0x1
182af3104	ldr x9,[x19]
182af3108	strb w8,[x9, x20]
182af310c	ldr x16,[x23]
182af3110	autda x16,x17
182af3114	mov x17,x16
182af3118	xpacd x17
182af311c	cmp x16,x17
182af3120	b.eq 0x182af3128
182af3124	brk #0xc472
182af3128	add x8,x16,#0x220
182af312c	ldr x9,[x16, #0x220]
182af3130	mov x0,x23
182af3134	mov x17,x8
182af3138	movk x17,#0x14d5, LSL #48
182af313c	blraa x9,x17
182af3140	mov x22,x0
182af3144	ldp x9,x8,[x19]
182af3148	sub x20,x8,x9
182af314c	add x1,x20,#0x1
182af3150	mov x0,x19
182af3154	bl 0x1828fea2c
182af3158	mov x17,x24
182af315c	ldr x8,[x19]
182af3160	strb w22,[x8, x20]
182af3164	ldr x16,[x23]
182af3168	autda x16,x17
182af316c	mov x17,x16
182af3170	xpacd x17
182af3174	cmp x16,x17
182af3178	b.eq 0x182af3180
182af317c	brk #0xc472
182af3180	add x8,x16,#0x260
182af3184	ldr x9,[x16, #0x260]
182af3188	mov x0,x23
182af318c	mov x17,x8
182af3190	movk x17,#0xf27b, LSL #48
182af3194	blraa x9,x17
182af3198	mov w22,#0x0
182af319c	tbnz w0,#0x0,0x182af31c4
182af31a0	ldr x16,[x23]
182af31a4	autda x16,x24
182af31a8	mov x17,#0x228
182af31ac	add x16,x16,x17
182af31b0	ldr x8,[x16]
182af31b4	mov x0,x23
182af31b8	movk x16,#0x99e0, LSL #48
182af31bc	blraa x8,x16
182af31c0	mov x22,x0
182af31c4	ldp x9,x8,[x19]
182af31c8	sub x20,x8,x9
182af31cc	add x1,x20,#0x1
182af31d0	mov x0,x19
182af31d4	bl 0x1828fea2c
182af31d8	mov x17,x24
182af31dc	ldr x8,[x19]
182af31e0	strb w22,[x8, x20]
182af31e4	ldr x16,[x23]
182af31e8	autda x16,x17
182af31ec	mov x17,x16
182af31f0	xpacd x17
182af31f4	cmp x16,x17
182af31f8	b.eq 0x182af3200
182af31fc	brk #0xc472
182af3200	add x8,x16,#0x210
182af3204	ldr x9,[x16, #0x210]
182af3208	mov x0,x23
182af320c	mov x17,x8
182af3210	movk x17,#0xff6b, LSL #48
182af3214	blraa x9,x17
182af3218	mov x22,x0
182af321c	ldp x9,x8,[x19]
182af3220	sub x20,x8,x9
182af3224	add x1,x20,#0x1
182af3228	mov x0,x19
182af322c	bl 0x1828fea2c
182af3230	mov x17,x24
182af3234	ldr x8,[x19]
182af3238	strb w22,[x8, x20]
182af323c	ldr x16,[x23]
182af3240	autda x16,x17
182af3244	mov x17,x16
182af3248	xpacd x17
182af324c	cmp x16,x17
182af3250	b.eq 0x182af3258
182af3254	brk #0xc472
182af3258	add x8,x16,#0x210
182af325c	ldr x9,[x16, #0x210]
182af3260	mov x0,x23
182af3264	mov x17,x8
182af3268	movk x17,#0xff6b, LSL #48
182af326c	blraa x9,x17
182af3270	mov x22,x0
182af3274	ldp x9,x8,[x19]
182af3278	sub x20,x8,x9
182af327c	add x1,x20,#0x1
182af3280	mov x0,x19
182af3284	bl 0x1828fea2c
182af3288	mov x17,x24
182af328c	ldr x8,[x19]
182af3290	strb w22,[x8, x20]
182af3294	ldr x16,[x23]
182af3298	autda x16,x17
182af329c	mov x17,x16
182af32a0	xpacd x17
182af32a4	cmp x16,x17
182af32a8	b.eq 0x182af32b0
182af32ac	brk #0xc472
182af32b0	add x8,x16,#0x218
182af32b4	ldr x9,[x16, #0x218]
182af32b8	mov x0,x23
182af32bc	mov x17,x8
182af32c0	movk x17,#0xaad0, LSL #48
182af32c4	blraa x9,x17
182af32c8	mov x22,x0
182af32cc	ldp x9,x8,[x19]
182af32d0	sub x20,x8,x9
182af32d4	add x1,x20,#0x1
182af32d8	mov x0,x19
182af32dc	bl 0x1828fea2c
182af32e0	mov x17,x24
182af32e4	ldr x8,[x19]
182af32e8	strb w22,[x8, x20]
182af32ec	ldr x16,[x23]
182af32f0	autda x16,x17
182af32f4	mov x17,x16
182af32f8	xpacd x17
182af32fc	cmp x16,x17
182af3300	b.eq 0x182af3308
182af3304	brk #0xc472
182af3308	add x8,x16,#0x228
182af330c	ldr x9,[x16, #0x228]
182af3310	mov x0,x23
182af3314	mov x17,x8
182af3318	movk x17,#0x99e0, LSL #48
182af331c	blraa x9,x17
182af3320	cbz w0,0x182af334c
182af3324	ldr x16,[x23]
182af3328	autda x16,x24
182af332c	mov x17,#0x1c0
182af3330	add x16,x16,x17
182af3334	ldr x8,[x16]
182af3338	mov x0,x23
182af333c	movk x16,#0x7d7, LSL #48
182af3340	blraa x8,x16
182af3344	eor w20,w0,#0x1
182af3348	b 0x182af3350
182af334c	mov w20,#0x0
182af3350	ldp x9,x8,[x19]
182af3354	sub x21,x8,x9
182af3358	add x1,x21,#0x1
182af335c	mov x0,x19
182af3360	bl 0x1828fea2c
182af3364	mov x17,x24
182af3368	ldr x8,[x19]
182af336c	strb w20,[x8, x21]
182af3370	ldr x16,[x23]
182af3374	autda x16,x17
182af3378	mov x17,x16
182af337c	xpacd x17
182af3380	cmp x16,x17
182af3384	b.eq 0x182af338c
182af3388	brk #0xc472
182af338c	add x8,x16,#0x240
182af3390	ldr x9,[x16, #0x240]
182af3394	mov x0,x23
182af3398	mov x17,x8
182af339c	movk x17,#0xfe00, LSL #48
182af33a0	blraa x9,x17
182af33a4	mov x22,x0
182af33a8	ldp x9,x8,[x19]
182af33ac	sub x20,x8,x9
182af33b0	add x1,x20,#0x1
182af33b4	mov x0,x19
182af33b8	bl 0x1828fea2c
182af33bc	ldr x8,[x19]
182af33c0	strb w22,[x8, x20]
182af33c4	ldp x9,x8,[x19]
182af33c8	sub x20,x8,x9
182af33cc	add x1,x20,#0x1
182af33d0	mov x0,x19
182af33d4	bl 0x1828fea2c
182af33d8	ldr x8,[x19]
182af33dc	mov w9,#0x1
182af33e0	strb w9,[x8, x20]
182af33e4	ldp x9,x8,[x19]
182af33e8	sub x20,x8,x9
182af33ec	add x1,x20,#0x1
182af33f0	mov x0,x19
182af33f4	bl 0x1828fea2c
182af33f8	mov x17,x24
182af33fc	ldr x8,[x19]
182af3400	strb wzr,[x8, x20]
182af3404	ldr x16,[x23]
182af3408	autda x16,x17
182af340c	mov x17,x16
182af3410	xpacd x17
182af3414	cmp x16,x17
182af3418	b.eq 0x182af3420
182af341c	brk #0xc472
182af3420	add x8,x16,#0x258
182af3424	ldr x9,[x16, #0x258]
182af3428	mov x0,x23
182af342c	mov x17,x8
182af3430	movk x17,#0x73ac, LSL #48
182af3434	blraa x9,x17
182af3438	mov x22,x0
182af343c	ldp x9,x8,[x19]
182af3440	sub x20,x8,x9
182af3444	add x1,x20,#0x1
182af3448	mov x0,x19
182af344c	bl 0x1828fea2c
182af3450	ldr x8,[x19]
182af3454	strb w22,[x8, x20]
182af3458	mov x0,x23
182af345c	bl 0x182ac71d4
182af3460	mov w22,#0x0
182af3464	tbnz w0,#0x0,0x182af348c
182af3468	ldr x16,[x23]
182af346c	autda x16,x24
182af3470	mov x17,#0x260
182af3474	add x16,x16,x17
182af3478	ldr x8,[x16]
182af347c	mov x0,x23
182af3480	movk x16,#0xf27b, LSL #48
182af3484	blraa x8,x16
182af3488	mov x22,x0
182af348c	str x24,[sp, #0x8]
182af3490	mov x21,x19
182af3494	ldr x8,[x21, #0x8]!
182af3498	ldr x9,[x19]
182af349c	sub x20,x8,x9
182af34a0	add x1,x20,#0x1
182af34a4	mov x0,x19
182af34a8	bl 0x1828fea2c
182af34ac	ldr x8,[x19]
182af34b0	strb w22,[x8, x20]
182af34b4	ldr x8,[x21]
182af34b8	ldr x9,[x19]
182af34bc	sub x20,x8,x9
182af34c0	add x1,x20,#0x4
182af34c4	mov x0,x19
182af34c8	bl 0x1828fea2c
182af34cc	ldr x8,[x19]
182af34d0	str wzr,[x8, x20#0x0]
182af34d4	ldr x8,[x21]
182af34d8	ldr x9,[x19]
182af34dc	sub x20,x8,x9
182af34e0	add x1,x20,#0x4
182af34e4	mov x0,x19
182af34e8	bl 0x1828fea2c
182af34ec	ldr x8,[x19]
182af34f0	str wzr,[x8, x20#0x0]
182af34f4	add x0,sp,#0x90
182af34f8	mov x1,x23
182af34fc	bl 0x182abc08c
182af3500	add x22,x23,#0xdc8
182af3504	mov x0,x22
182af3508	bl 0x182a0d1b0
182af350c	ldr q0,[sp, #0x90]
182af3510	str q0,[x22]
182af3514	ldr x8,[sp, #0xa0]
182af3518	str x8,[x23, #0xdd8]
182af351c	stp xzr,xzr,[sp, #0x98]
182af3520	str xzr,[sp, #0x90]
182af3524	add x0,sp,#0x90
182af3528	bl 0x182920ee4
182af352c	add x0,sp,#0x90
182af3530	mov x1,x23
182af3534	bl 0x182abc08c
182af3538	ldp x9,x8,[sp, #0x90]
182af353c	sub x8,x8,x9
182af3540	lsr x8,x8,#0x3
182af3544	mov w9,#0x7bdf
182af3548	movk w9,#0xbdef, LSL #16
182af354c	mul w8,w8,w9
182af3550	str w8,[x23, #0xde0]
182af3554	add x0,sp,#0x90
182af3558	bl 0x182920ee4
182af355c	ldr w8,[x23, #0x8e8]
182af3560	str w8,[x23, #0xde4]
182af3564	ldr x0,[x23, #0x958]
182af3568	bl 0x182916030
182af356c	str x0,[x23, #0xde8]
182af3570	str x1,[x23, #0xdf0]
182af3574	add x20,sp,#0xb8
182af3578	add x0,sp,#0xb8
182af357c	mov x1,x23
182af3580	bl 0x182abc08c
182af3584	str x23,[sp]
182af3588	ldur x22,[x20, #0x8]
182af358c	ldr x28,[sp, #0xb8]
182af3590	ldr x8,[x21]
182af3594	ldr x9,[x19]
182af3598	sub x20,x8,x9
182af359c	add x1,x20,#0x4
182af35a0	mov x0,x19
182af35a4	bl 0x1828fea2c
182af35a8	str x22,[sp, #0x60]
182af35ac	subs x8,x22,x28
182af35b0	lsr x8,x8,#0x3
182af35b4	mov w9,#0x7bdf
182af35b8	movk w9,#0xbdef, LSL #16
182af35bc	mul w8,w8,w9
182af35c0	ldr x9,[x19]
182af35c4	str w8,[x9, x20#0x0]
182af35c8	b.eq 0x182af3b70
182af35cc	adrp x8,0x182c57000
182af35d0	ldr q0,[x8, #0x7d0]
182af35d4	str q0,[sp, #0x50]
182af35d8	adrp x8,0x182c57000
182af35dc	ldr q0,[x8, #0x7e0]
182af35e0	str q0,[sp, #0x40]
182af35e4	adrp x8,0x182c57000
182af35e8	ldr q0,[x8, #0x7a0]
182af35ec	str q0,[sp, #0x30]
182af35f0	adrp x8,0x182c57000
182af35f4	ldr q0,[x8, #0x7b0]
182af35f8	str q0,[sp, #0x20]
182af35fc	adrp x8,0x182c57000
182af3600	ldr q0,[x8, #0x7c0]
182af3604	str q0,[sp, #0x10]
182af3608	orr x26,xzr,#-0x5555555555555556
182af360c	ldp x9,x8,[x19]
182af3610	sub x20,x8,x9
182af3614	add x1,x20,#0x4
182af3618	mov x0,x19
182af361c	bl 0x1828fea2c
182af3620	ldr x8,[x19]
182af3624	mov w9,#0x6
182af3628	str w9,[x8, x20#0x0]
182af362c	ldr w20,[x28]
182af3630	ldp x9,x8,[x19]
182af3634	sub x21,x8,x9
182af3638	add x1,x21,#0x4
182af363c	mov x0,x19
182af3640	bl 0x1828fea2c
182af3644	ldr x8,[x19]
182af3648	str w20,[x8, x21#0x0]
182af364c	ldr w20,[x28]
182af3650	ldp x9,x8,[x19]
182af3654	sub x21,x8,x9
182af3658	add x1,x21,#0x4
182af365c	mov x0,x19
182af3660	bl 0x1828fea2c
182af3664	ldr x8,[x19]
182af3668	str w20,[x8, x21#0x0]
182af366c	ldr w8,[x28, #0xc0]
182af3670	lsr w9,w8,#0x7
182af3674	lsl w10,w8,#0x18
182af3678	and w10,w10,#0x60000000
182af367c	lsr w11,w8,#0x6
182af3680	and w11,w11,#0x8
182af3684	bfxil w10,w8,#0x1,#0x2
182af3688	bfm w11,w9,#0xc,#0x0
182af368c	orr w9,w11,w10
182af3690	and w10,w9,#0xfffffff9
182af3694	tst w8,#0x1
182af3698	csel w9,w10,w9,ne
182af369c	and w10,w8,#0x4
182af36a0	dup v0.4S,w8
182af36a4	ldp q1,q2,[sp, #0x40]
182af36a8	ushl v0.4S,v0.4S,v2.4S
182af36ac	and v0.16B,v0.16B,v1.16B
182af36b0	ext v1.16B,v0.16B,v0.16B,0x8
182af36b4	orr v0.8B,v0.8B,v1.8B
182af36b8	fmov x8,d0
182af36bc	lsr x12,x8,#0x20
182af36c0	orr w8,w8,w10
182af36c4	orr w8,w8,w12
182af36c8	orr w9,w11,w9
182af36cc	orr w20,w8,w9
182af36d0	ldp x9,x8,[x19]
182af36d4	sub x21,x8,x9
182af36d8	add x1,x21,#0x4
182af36dc	mov x0,x19
182af36e0	bl 0x1828fea2c
182af36e4	ldr x8,[x19]
182af36e8	str w20,[x8, x21#0x0]
182af36ec	ldr w8,[x28, #0xc0]
182af36f0	lsr w9,w8,#0xe
182af36f4	and w10,w8,#0x6
182af36f8	dup v0.4S,w8
182af36fc	ldp q2,q1,[sp, #0x20]
182af3700	ushl v1.4S,v0.4S,v1.4S
182af3704	ushl v0.4S,v0.4S,v2.4S
182af3708	mov v1.S[0x3],v0.S[0x3]
182af370c	ldr q0,[sp, #0x10]
182af3710	and v0.16B,v1.16B,v0.16B
182af3714	lsl w8,w8,#0x6
182af3718	and w8,w8,#0x200000
182af371c	ext v1.16B,v0.16B,v0.16B,0x8
182af3720	orr v0.8B,v0.8B,v1.8B
182af3724	fmov x11,d0
182af3728	lsr x12,x11,#0x20
182af372c	orr w10,w11,w10
182af3730	orr w10,w10,w12
182af3734	bfm w8,w9,#0x9,#0x0
182af3738	orr w8,w10,w8
182af373c	orr w20,w8,#0x1
182af3740	ldp x9,x8,[x19]
182af3744	sub x21,x8,x9
182af3748	add x1,x21,#0x4
182af374c	mov x0,x19
182af3750	bl 0x1828fea2c
182af3754	ldr x8,[x19]
182af3758	str w20,[x8, x21#0x0]
182af375c	ldr s8,[x28, #0x38]
182af3760	ldp x9,x8,[x19]
182af3764	sub x20,x8,x9
182af3768	add x1,x20,#0x4
182af376c	mov x0,x19
182af3770	bl 0x1828fea2c
182af3774	ldr x8,[x19]
182af3778	str s8,[x8,x20]
182af377c	ldr w8,[sp, #0x6c]
182af3780	cmp w8,#0x10e
182af3784	b.eq 0x182af3794
182af3788	ldr w8,[sp, #0x6c]
182af378c	cmp w8,#0x5a
182af3790	b.ne 0x182af37a8
182af3794	ldrb w8,[x28, #0xc0]
182af3798	tbnz w8,#0x3,0x182af37a8
182af379c	mov w20,#0x1
182af37a0	mov w8,#0x8
182af37a4	b 0x182af37b0
182af37a8	mov w20,#0x0
182af37ac	mov w8,#0x4
182af37b0	ldr w21,[x28, x8#0x0]
182af37b4	ldp x9,x8,[x19]
182af37b8	sub x22,x8,x9
182af37bc	add x1,x22,#0x4
182af37c0	mov x0,x19
182af37c4	bl 0x1828fea2c
182af37c8	ldr x8,[x19]
182af37cc	str w21,[x8, x22#0x0]
182af37d0	ldp x9,x8,[x19]
182af37d4	sub x22,x8,x9
182af37d8	cmp w20,#0x0
182af37dc	mov w8,#0x8
182af37e0	mov w9,#0x4
182af37e4	csel x8,x9,x8,ne
182af37e8	ldr w20,[x28, x8#0x0]
182af37ec	mov w8,#0x18
182af37f0	mov w9,#0x1c
182af37f4	csel x23,x9,x8,ne
182af37f8	csel x24,x8,x9,ne
182af37fc	mov w8,#0xd8
182af3800	mov w9,#0xdc
182af3804	csel x25,x9,x8,ne
182af3808	csel x27,x8,x9,ne
182af380c	add x1,x22,#0x4
182af3810	mov x0,x19
182af3814	bl 0x1828fea2c
182af3818	ldr x8,[x19]
182af381c	str w20,[x8, x22#0x0]
182af3820	ldr w20,[x28, x23#0x0]
182af3824	ldp x9,x8,[x19]
182af3828	sub x22,x8,x9
182af382c	add x1,x22,#0x4
182af3830	mov x0,x19
182af3834	bl 0x1828fea2c
182af3838	ldr x8,[x19]
182af383c	str w20,[x8, x22#0x0]
182af3840	ldr w20,[x28, x24#0x0]
182af3844	ldp x9,x8,[x19]
182af3848	sub x22,x8,x9
182af384c	add x1,x22,#0x4
182af3850	mov x0,x19
182af3854	bl 0x1828fea2c
182af3858	ldr x8,[x19]
182af385c	str w20,[x8, x22#0x0]
182af3860	lsl w20,w21,#0x2
182af3864	ldp x9,x8,[x19]
182af3868	sub x21,x8,x9
182af386c	add x1,x21,#0x4
182af3870	mov x0,x19
182af3874	bl 0x1828fea2c
182af3878	ldr x8,[x19]
182af387c	str w20,[x8, x21#0x0]
182af3880	ldr w20,[x28, x25#0x0]
182af3884	ldp x9,x8,[x19]
182af3888	sub x21,x8,x9
182af388c	add x1,x21,#0x4
182af3890	mov x0,x19
182af3894	bl 0x1828fea2c
182af3898	ldr x8,[x19]
182af389c	str w20,[x8, x21#0x0]
182af38a0	ldr w20,[x28, x27#0x0]
182af38a4	ldp x9,x8,[x19]
182af38a8	sub x21,x8,x9
182af38ac	add x1,x21,#0x4
182af38b0	mov x0,x19
182af38b4	bl 0x1828fea2c
182af38b8	ldr x8,[x19]
182af38bc	str w20,[x8, x21#0x0]
182af38c0	ldr s8,[x28, #0x14]
182af38c4	ldp x9,x8,[x19]
182af38c8	sub x20,x8,x9
182af38cc	add x1,x20,#0x4
182af38d0	mov x0,x19
182af38d4	bl 0x1828fea2c
182af38d8	ldr x8,[x19]
182af38dc	str s8,[x8,x20]
182af38e0	stp x26,x26,[sp, #0x98]
182af38e4	str x26,[sp, #0x90]
182af38e8	ldrsb w8,[x28, #0xf7]
182af38ec	tbnz w8,#0x1f,0x182af3904
182af38f0	ldur q0,[x28, #0xe0]
182af38f4	str q0,[sp, #0x90]
182af38f8	ldur x8,[x28, #0xf0]
182af38fc	str x8,[sp, #0xa0]
182af3900	b 0x182af3910
182af3904	ldp x1,x2,[x28, #0xe0]
182af3908	add x0,sp,#0x90
182af390c	bl 0x1826f1340
182af3910	ldp x9,x8,[x19]
182af3914	sub x20,x8,x9
182af3918	ldrb w8,[sp, #0xa7]
182af391c	sxtb w21,w8
182af3920	ldr x9,[sp, #0x98]
182af3924	cmp w21,#0x0
182af3928	csel x8,x9,x8,lt
182af392c	add x23,x8,#0x1
182af3930	add x1,x23,x20
182af3934	mov x0,x19
182af3938	bl 0x1828fea2c
182af393c	cmp w21,#0x0
182af3940	ldr x8,[x19]
182af3944	ldr x22,[sp, #0x90]
182af3948	add x9,sp,#0x90
182af394c	csel x1,x22,x9,lt
182af3950	add x0,x8,x20
182af3954	mov x2,x23
182af3958	bl 0x18806c550
182af395c	ldr w20,[x28, #0xc8]
182af3960	ldp x9,x8,[x19]
182af3964	sub x23,x8,x9
182af3968	add x1,x23,#0x4
182af396c	mov x0,x19
182af3970	bl 0x1828fea2c
182af3974	ldr x8,[x19]
182af3978	str w20,[x8, x23#0x0]
182af397c	ldr w20,[x28, #0xcc]
182af3980	ldp x9,x8,[x19]
182af3984	sub x23,x8,x9
182af3988	add x1,x23,#0x4
182af398c	mov x0,x19
182af3990	bl 0x1828fea2c
182af3994	ldr x8,[x19]
182af3998	str w20,[x8, x23#0x0]
182af399c	ldr w20,[x28, #0xd0]
182af39a0	ldp x9,x8,[x19]
182af39a4	sub x23,x8,x9
182af39a8	add x1,x23,#0x4
182af39ac	mov x0,x19
182af39b0	bl 0x1828fea2c
182af39b4	ldr x8,[x19]
182af39b8	str w20,[x8, x23#0x0]
182af39bc	ldr w20,[x28, #0xd4]
182af39c0	ldp x9,x8,[x19]
182af39c4	sub x23,x8,x9
182af39c8	add x1,x23,#0x4
182af39cc	mov x0,x19
182af39d0	bl 0x1828fea2c
182af39d4	ldr x8,[x19]
182af39d8	str w20,[x8, x23#0x0]
182af39dc	ldp x9,x8,[x19]
182af39e0	sub x20,x8,x9
182af39e4	add x1,x20,#0x1
182af39e8	mov x0,x19
182af39ec	bl 0x1828fea2c
182af39f0	ldr x8,[x19]
182af39f4	strb wzr,[x8, x20]
182af39f8	stp x26,x26,[sp, #0x78]
182af39fc	str x26,[sp, #0x70]
182af3a00	add x0,sp,#0x70
182af3a04	add x1,x28,#0x40
182af3a08	bl 0x18291f56c
182af3a0c	ldp x20,x27,[sp, #0x70]
182af3a10	ldp x9,x8,[x19]
182af3a14	sub x24,x8,x9
182af3a18	add x1,x24,#0x4
182af3a1c	mov x0,x19
182af3a20	bl 0x1828fea2c
182af3a24	mov x23,x20
182af3a28	subs x8,x27,x20
182af3a2c	lsr x8,x8,#0x3
182af3a30	ldr x9,[x19]
182af3a34	str w8,[x9, x24#0x0]
182af3a38	b.eq 0x182af3a74
182af3a3c	ldr x0,[x23], #0x8
182af3a40	bl 0x182916030
182af3a44	mov x24,x0
182af3a48	mov x25,x1
182af3a4c	ldp x9,x8,[x19]
182af3a50	sub x26,x8,x9
182af3a54	add x1,x26,#0x10
182af3a58	mov x0,x19
182af3a5c	bl 0x1828fea2c
182af3a60	ldr x8,[x19]
182af3a64	add x9,x8,x26
182af3a68	stp x24,x25,[x9]
182af3a6c	cmp x23,x27
182af3a70	b.ne 0x182af3a3c
182af3a74	ldr w23,[x28, #0xc0]
182af3a78	ldp x9,x8,[x19]
182af3a7c	sub x24,x8,x9
182af3a80	add x1,x24,#0x1
182af3a84	mov x0,x19
182af3a88	bl 0x1828fea2c
182af3a8c	ubfx w8,w23,#0xa,#0x1
182af3a90	ldr x9,[x19]
182af3a94	strb w8,[x9, x24]
182af3a98	ldr s8,[x28, #0x3c]
182af3a9c	ldp x9,x8,[x19]
182af3aa0	sub x23,x8,x9
182af3aa4	add x1,x23,#0x4
182af3aa8	mov x0,x19
182af3aac	bl 0x1828fea2c
182af3ab0	ldr x8,[x19]
182af3ab4	str s8,[x8,x23]
182af3ab8	ldrb w23,[x28, #0xc1]
182af3abc	ldp x9,x8,[x19]
182af3ac0	sub x24,x8,x9
182af3ac4	add x1,x24,#0x1
182af3ac8	mov x0,x19
182af3acc	bl 0x1828fea2c
182af3ad0	and w8,w23,#0x1
182af3ad4	ldr x9,[x19]
182af3ad8	strb w8,[x9, x24]
182af3adc	ldr w23,[x28, #0xc0]
182af3ae0	ldp x9,x8,[x19]
182af3ae4	sub x24,x8,x9
182af3ae8	add x1,x24,#0x1
182af3aec	mov x0,x19
182af3af0	bl 0x1828fea2c
182af3af4	ubfx w8,w23,#0xb,#0x1
182af3af8	ldr x9,[x19]
182af3afc	strb w8,[x9, x24]
182af3b00	ldr s8,[x28, #0xc4]
182af3b04	ldp x9,x8,[x19]
182af3b08	sub x23,x8,x9
182af3b0c	add x1,x23,#0x4
182af3b10	mov x0,x19
182af3b14	bl 0x1828fea2c
182af3b18	ldr x8,[x19]
182af3b1c	str s8,[x8,x23]
182af3b20	ldrb w23,[x28, #0xc2]
182af3b24	ldp x9,x8,[x19]
182af3b28	sub x24,x8,x9
182af3b2c	add x1,x24,#0x1
182af3b30	mov x0,x19
182af3b34	bl 0x1828fea2c
182af3b38	and w8,w23,#0x1
182af3b3c	ldr x9,[x19]
182af3b40	strb w8,[x9, x24]
182af3b44	cbz x20,0x182af3b50
182af3b48	mov x0,x20
182af3b4c	bl 0x188080890
182af3b50	orr x26,xzr,#-0x5555555555555556
182af3b54	tbz w21,#0x1f,0x182af3b60
182af3b58	mov x0,x22
182af3b5c	bl 0x188080890
182af3b60	add x28,x28,#0xf8
182af3b64	ldr x8,[sp, #0x60]
182af3b68	cmp x28,x8
182af3b6c	b.ne 0x182af360c
182af3b70	ldr x23,[sp]
182af3b74	ldr w20,[x23, #0x8e8]
182af3b78	ldp x9,x8,[x19]
182af3b7c	sub x21,x8,x9
182af3b80	add x1,x21,#0x4
182af3b84	mov x0,x19
182af3b88	bl 0x1828fea2c
182af3b8c	ldr x8,[x19]
182af3b90	str w20,[x8, x21#0x0]
182af3b94	ldr x0,[x23, #0x958]
182af3b98	bl 0x182916030
182af3b9c	mov x21,x0
182af3ba0	mov x22,x1
182af3ba4	ldp x9,x8,[x19]
182af3ba8	sub x20,x8,x9
182af3bac	add x1,x20,#0x10
182af3bb0	mov x0,x19
182af3bb4	bl 0x1828fea2c
182af3bb8	ldr x8,[x19]
182af3bbc	add x9,x8,x20
182af3bc0	stp x21,x22,[x9]
182af3bc4	ldp q0,q1,[x23, #0x210]
182af3bc8	stp q0,q1,[sp, #0x90]
182af3bcc	add x1,sp,#0x90
182af3bd0	mov x0,x19
182af3bd4	bl 0x1828fe9a4
182af3bd8	ldr w20,[x23, #0x2f0]
182af3bdc	ldp x9,x8,[x19]
182af3be0	sub x21,x8,x9
182af3be4	add x1,x21,#0x4
182af3be8	mov x0,x19
182af3bec	bl 0x1828fea2c
182af3bf0	ldr x22,[sp, #0x8]
182af3bf4	mov x17,x22
182af3bf8	ldr x8,[x19]
182af3bfc	str w20,[x8, x21#0x0]
182af3c00	ldr x16,[x23]
182af3c04	autda x16,x17
182af3c08	mov x17,x16
182af3c0c	xpacd x17
182af3c10	cmp x16,x17
182af3c14	b.eq 0x182af3c1c
182af3c18	brk #0xc472
182af3c1c	add x8,x16,#0x268
182af3c20	ldr x9,[x16, #0x268]
182af3c24	mov x0,x23
182af3c28	mov x17,x8
182af3c2c	movk x17,#0x4939, LSL #48
182af3c30	blraa x9,x17
182af3c34	mov x21,x0
182af3c38	ldp x9,x8,[x19]
182af3c3c	sub x20,x8,x9
182af3c40	add x1,x20,#0x1
182af3c44	mov x0,x19
182af3c48	bl 0x1828fea2c
182af3c4c	ldr x8,[x19]
182af3c50	strb w21,[x8, x20]
182af3c54	mov x0,x23
182af3c58	bl 0x182ac71d4
182af3c5c	mov x21,x0
182af3c60	ldp x9,x8,[x19]
182af3c64	sub x20,x8,x9
182af3c68	add x1,x20,#0x1
182af3c6c	mov x0,x19
182af3c70	bl 0x1828fea2c
182af3c74	mov x17,x22
182af3c78	ldr x8,[x19]
182af3c7c	strb w21,[x8, x20]
182af3c80	ldr x16,[x23]
182af3c84	autda x16,x17
182af3c88	mov x17,x16
182af3c8c	xpacd x17
182af3c90	cmp x16,x17
182af3c94	b.eq 0x182af3c9c
182af3c98	brk #0xc472
182af3c9c	add x8,x16,#0x858
182af3ca0	ldr x9,[x16, #0x858]
182af3ca4	mov x0,x23
182af3ca8	mov x17,x8
182af3cac	movk x17,#0xcb08, LSL #48
182af3cb0	blraa x9,x17
182af3cb4	mov x21,x0
182af3cb8	ldp x9,x8,[x19]
182af3cbc	sub x20,x8,x9
182af3cc0	add x1,x20,#0x8
182af3cc4	mov x0,x19
182af3cc8	bl 0x1828fea2c
182af3ccc	mov x17,x22
182af3cd0	ldr x8,[x19]
182af3cd4	str x21,[x8, x20#0x0]
182af3cd8	ldr x16,[x23]
182af3cdc	autda x16,x17
182af3ce0	mov x17,x16
182af3ce4	xpacd x17
182af3ce8	cmp x16,x17
182af3cec	b.eq 0x182af3cf4
182af3cf0	brk #0xc472
182af3cf4	add x8,x16,#0x4e0
182af3cf8	ldr x9,[x16, #0x4e0]
182af3cfc	mov x0,x23
182af3d00	mov x17,x8
182af3d04	movk x17,#0xd91e, LSL #48
182af3d08	blraa x9,x17
182af3d0c	mov x21,x0
182af3d10	ldp x9,x8,[x19]
182af3d14	sub x20,x8,x9
182af3d18	add x1,x20,#0x1
182af3d1c	mov x0,x19
182af3d20	bl 0x1828fea2c
182af3d24	ldr x8,[x19]
182af3d28	strb w21,[x8, x20]
182af3d2c	ldr d8,[x23, #0x2c0]
182af3d30	ldp x9,x8,[x19]
182af3d34	sub x20,x8,x9
182af3d38	add x1,x20,#0x8
182af3d3c	mov x0,x19
182af3d40	bl 0x1828fea2c
182af3d44	ldr x8,[x19]
182af3d48	str d8,[x8,x20]
182af3d4c	ldr d8,[x23, #0x2c8]
182af3d50	ldp x9,x8,[x19]
182af3d54	sub x20,x8,x9
182af3d58	add x1,x20,#0x8
182af3d5c	mov x0,x19
182af3d60	bl 0x1828fea2c
182af3d64	ldr x8,[x19]
182af3d68	str d8,[x8,x20]
182af3d6c	ldr d8,[x23, #0x2b0]
182af3d70	ldp x9,x8,[x19]
182af3d74	sub x20,x8,x9
182af3d78	add x1,x20,#0x8
182af3d7c	mov x0,x19
182af3d80	bl 0x1828fea2c
182af3d84	ldr x8,[x19]
182af3d88	str d8,[x8,x20]
182af3d8c	ldr d8,[x23, #0x2b8]
182af3d90	ldp x9,x8,[x19]
182af3d94	sub x20,x8,x9
182af3d98	add x1,x20,#0x8
182af3d9c	mov x0,x19
182af3da0	bl 0x1828fea2c
182af3da4	ldr x8,[x19]
182af3da8	str d8,[x8,x20]
182af3dac	ldp q0,q1,[x23, #0x230]
182af3db0	stp q0,q1,[sp, #0x70]
182af3db4	add x1,sp,#0x70
182af3db8	mov x0,x19
182af3dbc	bl 0x1828fe9a4
182af3dc0	ldp q0,q1,[x23, #0x250]
182af3dc4	stp q0,q1,[sp, #0x70]
182af3dc8	add x1,sp,#0x70
182af3dcc	mov x0,x19
182af3dd0	bl 0x1828fe9a4
182af3dd4	ldp q0,q1,[x23, #0x270]
182af3dd8	stp q0,q1,[sp, #0x70]
182af3ddc	add x1,sp,#0x70
182af3de0	mov x0,x19
182af3de4	bl 0x1828fe9a4
182af3de8	ldp q0,q1,[x23, #0x290]
182af3dec	stp q0,q1,[sp, #0x70]
182af3df0	add x1,sp,#0x70
182af3df4	mov x0,x19
182af3df8	bl 0x1828fe9a4
182af3dfc	mov x17,x22
182af3e00	ldr x16,[x23]
182af3e04	autda x16,x17
182af3e08	mov x17,x16
182af3e0c	xpacd x17
182af3e10	cmp x16,x17
182af3e14	b.eq 0x182af3e1c
182af3e18	brk #0xc472
182af3e1c	add x8,x16,#0x4f8
182af3e20	ldr x9,[x16, #0x4f8]
182af3e24	mov x0,x23
182af3e28	mov x17,x8
182af3e2c	movk x17,#0xac63, LSL #48
182af3e30	blraa x9,x17
182af3e34	mov x21,x0
182af3e38	ldp x9,x8,[x19]
182af3e3c	sub x20,x8,x9
182af3e40	add x1,x20,#0x1
182af3e44	mov x0,x19
182af3e48	bl 0x1828fea2c
182af3e4c	mov x17,x22
182af3e50	ldr x8,[x19]
182af3e54	strb w21,[x8, x20]
182af3e58	ldr x16,[x23]
182af3e5c	autda x16,x17
182af3e60	mov x17,x16
182af3e64	xpacd x17
182af3e68	cmp x16,x17
182af3e6c	b.eq 0x182af3e74
182af3e70	brk #0xc472
182af3e74	add x8,x16,#0x500
182af3e78	ldr x9,[x16, #0x500]
182af3e7c	mov x0,x23
182af3e80	mov x17,x8
182af3e84	movk x17,#0x2878, LSL #48
182af3e88	blraa x9,x17
182af3e8c	mov x21,x0
182af3e90	ldp x9,x8,[x19]
182af3e94	sub x20,x8,x9
182af3e98	add x1,x20,#0x1
182af3e9c	mov x0,x19
182af3ea0	bl 0x1828fea2c
182af3ea4	mov x17,x22
182af3ea8	ldr x8,[x19]
182af3eac	strb w21,[x8, x20]
182af3eb0	ldr x16,[x23]
182af3eb4	autda x16,x17
182af3eb8	mov x17,x16
182af3ebc	xpacd x17
182af3ec0	cmp x16,x17
182af3ec4	b.eq 0x182af3ecc
182af3ec8	brk #0xc472
182af3ecc	add x8,x16,#0x150
182af3ed0	ldr x9,[x16, #0x150]
182af3ed4	mov x0,x23
182af3ed8	mov x17,x8
182af3edc	movk x17,#0xbc43, LSL #48
182af3ee0	blraa x9,x17
182af3ee4	mov x21,x0
182af3ee8	ldp x9,x8,[x19]
182af3eec	sub x20,x8,x9
182af3ef0	add x1,x20,#0x1
182af3ef4	mov x0,x19
182af3ef8	bl 0x1828fea2c
182af3efc	ldr x8,[x19]
182af3f00	strb w21,[x8, x20]
182af3f04	mov x0,x23
182af3f08	bl 0x182ad632c
182af3f0c	mov x21,x0
182af3f10	ldp x9,x8,[x19]
182af3f14	sub x20,x8,x9
182af3f18	add x1,x20,#0x1
182af3f1c	mov x0,x19
182af3f20	bl 0x1828fea2c
182af3f24	ldr x8,[x19]
182af3f28	strb w21,[x8, x20]
182af3f2c	ldp q0,q1,[x23, #0x170]
182af3f30	stp q0,q1,[sp, #0x70]
182af3f34	add x1,sp,#0x70
182af3f38	mov x0,x19
182af3f3c	bl 0x1828fe9a4
182af3f40	add x0,sp,#0xb8
182af3f44	bl 0x182920ee4
182af3f48	ldur x8,[x29, #-0x70]
182af3f4c	adrp x9,0x1e01cb000
182af3f50	ldr x9,[x9, #0xd68]
182af3f54	ldr x9,[x9]
182af3f58	cmp x9,x8
182af3f5c	b.ne 0x182af3f84
182af3f60	ldp x29,x30,[sp, #0x1c0]
182af3f64	ldp x20,x19,[sp, #0x1b0]
182af3f68	ldp x22,x21,[sp, #0x1a0]
182af3f6c	ldp x24,x23,[sp, #0x190]
182af3f70	ldp x26,x25,[sp, #0x180]
182af3f74	ldp x28,x27,[sp, #0x170]
182af3f78	ldp d9,d8,[sp, #0x160]
182af3f7c	add sp,sp,#0x1d0
182af3f80	retab
182af3f84	bl 0x18806c140
182af3f88	b 0x182af3fa8
182af3f8c	b 0x182af3fa8
182af3f90	b 0x182af3fa8
182af3f94	b 0x182af3fa8
182af3f98	b 0x182af3fa8
182af3f9c	b 0x182af3fa8
182af3fa0	b 0x182af3fa8
182af3fa4	b 0x182af3fa8
182af3fa8	mov x19,x0
182af3fac	b 0x182af3fdc
182af3fb0	mov x19,x0
182af3fb4	b 0x182af3fe4
182af3fb8	mov x19,x0
182af3fbc	b 0x182af3fd0
182af3fc0	mov x19,x0
182af3fc4	cbz x20,0x182af3fd0
182af3fc8	mov x0,x20
182af3fcc	bl 0x188080890
182af3fd0	tbz w21,#0x1f,0x182af3fdc
182af3fd4	mov x0,x22
182af3fd8	bl 0x188080890
182af3fdc	add x0,sp,#0xb8
182af3fe0	bl 0x182920ee4
182af3fe4	mov x0,x19
182af3fe8	bl 0x18806c090
