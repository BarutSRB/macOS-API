1826e19f4	pacibsp
1826e19f8	sub sp,sp,#0x80
1826e19fc	stp x28,x27,[sp, #0x20]
1826e1a00	stp x26,x25,[sp, #0x30]
1826e1a04	stp x24,x23,[sp, #0x40]
1826e1a08	stp x22,x21,[sp, #0x50]
1826e1a0c	stp x20,x19,[sp, #0x60]
1826e1a10	stp x29,x30,[sp, #0x70]
1826e1a14	add x29,sp,#0x70
1826e1a18	adrp x8,0x1e01cb000
1826e1a1c	ldr x8,[x8, #0xd68]
1826e1a20	ldr x8,[x8]
1826e1a24	str x8,[sp, #0x18]
1826e1a28	adrp x19,0x1eb1ae000
1826e1a2c	add x19,x19,#0xcb8
1826e1a30	tbz w0,#0x0,0x1826e1d8c
1826e1a34	mov x20,x19
1826e1a38	ldr x0,[x20, #0x8]!
1826e1a3c	bl 0x1826e8bec
1826e1a40	str x20,[x19]
1826e1a44	str xzr,[x19, #0x10]
1826e1a48	str xzr,[x20]
1826e1a4c	bl 0x188076e70
1826e1a50	str x0,[sp]
1826e1a54	bl 0x182ad92ec
1826e1a58	cbz x0,0x1826e1e00
1826e1a5c	ldr x16,[x0]
1826e1a60	mov x17,x0
1826e1a64	movk x17,#0x80ec, LSL #48
1826e1a68	autda x16,x17
1826e1a6c	ldr x8,[x16, #0x60]!
1826e1a70	movk x16,#0xaed3, LSL #48
1826e1a74	blraa x8,x16
1826e1a78	ldp x25,x22,[x0]
1826e1a7c	cmp x25,x22
1826e1a80	b.eq 0x1826e1e00
1826e1a84	adrp x20,0x1eb1ae000
1826e1a88	add x20,x20,#0xcc0
1826e1a8c	adrp x19,0x1eb1ae000
1826e1a90	adrp x21,0x1eb1ae000
1826e1a94	add x21,x21,#0xcd0
1826e1a98	mov w0,#0x18
1826e1a9c	mov x1,#0x5850
1826e1aa0	movk x1,#0xfc6c, LSL #16
1826e1aa4	movk x1,#0xc40, LSL #32
1826e1aa8	movk x1,#0x10a, LSL #48
1826e1aac	bl 0x1880808c0
1826e1ab0	mov x26,x0
1826e1ab4	stp xzr,xzr,[x0]
1826e1ab8	str xzr,[x0, #0x10]
1826e1abc	ldr x28,[x25]
1826e1ac0	cbz x28,0x1826e1c90
1826e1ac4	ldp d0,d1,[x21]
1826e1ac8	ldp d2,d3,[x21, #0x10]
1826e1acc	bl 0x18807eec0
1826e1ad0	tbnz w0,#0x0,0x1826e1c90
1826e1ad4	bl 0x188076e70
1826e1ad8	mov x27,x0
1826e1adc	str x28,[x26, #0x8]
1826e1ae0	ldr x16,[x28]
1826e1ae4	mov x17,x28
1826e1ae8	movk x17,#0xc333, LSL #48
1826e1aec	autda x16,x17
1826e1af0	ldr x8,[x16, #0xa8]!
1826e1af4	mov x0,x28
1826e1af8	movk x16,#0x79ac, LSL #48
1826e1afc	blraa x8,x16
1826e1b00	bl 0x18807f020
1826e1b04	mov x24,x0
1826e1b08	mov x0,#0x0
1826e1b0c	mov w1,#0x5
1826e1b10	mov x2,x24
1826e1b14	mov w3,#0x1000
1826e1b18	bl 0x182a0f324
1826e1b1c	mov x28,x0
1826e1b20	cbz x24,0x1826e1b2c
1826e1b24	mov x0,x24
1826e1b28	bl 0x188073780
1826e1b2c	cbz x28,0x1826e1c84
1826e1b30	ldr w8,[x28]
1826e1b34	str w8,[x26]
1826e1b38	adrp x8,0x1e0179000
1826e1b3c	ldr x24,[x8, #0xd18]
1826e1b40	adrp x8,0x1eb1b7000
1826e1b44	ldr x8,[x8, #0x5c8]
1826e1b48	cmn x8,#0x1
1826e1b4c	b.ne 0x1826e1d74
1826e1b50	adrp x8,0x1eb1b7000
1826e1b54	ldr x2,[x8, #0x5c0]
1826e1b58	mov x0,x24
1826e1b5c	bl 0x18801a2f0
1826e1b60	bl 0x18806eae0
1826e1b64	mov x24,x0
1826e1b68	mov x0,x28
1826e1b6c	mov x1,x24
1826e1b70	mov w2,#0x1
1826e1b74	mov w3,#0x0
1826e1b78	bl 0x182a15724
1826e1b7c	mov x0,x24
1826e1b80	bl 0x18806ead0
1826e1b84	str x24,[x26, #0x10]
1826e1b88	mov x0,x28
1826e1b8c	adrp x1,0x1e225d000
1826e1b90	add x1,x1,#0xdb0
1826e1b94	adrp x2,0x1e224d000
1826e1b98	add x2,x2,#0xd90
1826e1b9c	bl 0x182a18178
1826e1ba0	ldr x8,[x28, #0x970]
1826e1ba4	ldrb w9,[x28, #0x3ec]
1826e1ba8	and w9,w9,#0xfe
1826e1bac	strb w9,[x28, #0x3ec]
1826e1bb0	mov x9,#0x800000000
1826e1bb4	movk x9,#0x1000, LSL #48
1826e1bb8	orr x8,x8,x9
1826e1bbc	str x8,[x28, #0x970]
1826e1bc0	mov x2,x28
1826e1bc4	ldr x8,[x2, #0x80]!
1826e1bc8	str x8,[sp, #0x10]
1826e1bcc	mov w8,#0x208
1826e1bd0	str x8,[x2]
1826e1bd4	add x1,sp,#0x10
1826e1bd8	mov x0,x28
1826e1bdc	bl 0x182a187ac
1826e1be0	ldr w8,[x28, #0x20]
1826e1be4	mov w9,#0xffed
1826e1be8	movk w9,#0x7fff, LSL #16
1826e1bec	cmp w8,w9
1826e1bf0	b.eq 0x1826e1c0c
1826e1bf4	ldrsh w3,[x28, #0x28]
1826e1bf8	mov x0,x28
1826e1bfc	mov x1,#0x0
1826e1c00	mov w2,#0xffed
1826e1c04	movk w2,#0x7fff, LSL #16
1826e1c08	bl 0x182a11884
1826e1c0c	mov x0,x28
1826e1c10	mov w1,#0x4
1826e1c14	bl 0x182a116e0
1826e1c18	mov x0,x28
1826e1c1c	mov w1,#0x1
1826e1c20	bl 0x182a10730
1826e1c24	mov x0,x28
1826e1c28	bl 0x182a23ad0
1826e1c2c	ldr x8,[x28, #0x970]
1826e1c30	orr x8,x8,#0x400000000
1826e1c34	str x8,[x28, #0x970]
1826e1c38	mov x0,x28
1826e1c3c	mov w1,#0x1
1826e1c40	bl 0x182a10bf4
1826e1c44	mov x0,x28
1826e1c48	bl 0x18283c608
1826e1c4c	ldr w9,[x28]
1826e1c50	mov w8,#0x1
1826e1c54	stp w8,w9,[sp, #0xc]
1826e1c58	str wzr,[sp, #0x8]
1826e1c5c	add x1,sp,#0x10
1826e1c60	add x2,sp,#0xc
1826e1c64	add x3,sp,#0x8
1826e1c68	mov x0,#0x0
1826e1c6c	mov w4,#0x1
1826e1c70	mov w5,#0x0
1826e1c74	bl 0x182a1f65c
1826e1c78	mov x0,x26
1826e1c7c	bl 0x1826e16bc
1826e1c80	b 0x1826e1c88
1826e1c84	str xzr,[x26, #0x8]
1826e1c88	mov x0,x27
1826e1c8c	bl 0x188076e60
1826e1c90	ldr x0,[x25]
1826e1c94	ldr x16,[x0]
1826e1c98	mov x17,x0
1826e1c9c	movk x17,#0xc333, LSL #48
1826e1ca0	autda x16,x17
1826e1ca4	ldr x8,[x16, #0x28]!
1826e1ca8	movk x16,#0x1608, LSL #48
1826e1cac	blraa x8,x16
1826e1cb0	mov x27,x0
1826e1cb4	ldr x8,[x20]
1826e1cb8	cbz x8,0x1826e1cf0
1826e1cbc	mov x24,x8
1826e1cc0	ldr w8,[x8, #0x20]
1826e1cc4	cmp w27,w8
1826e1cc8	b.ge 0x1826e1cdc
1826e1ccc	ldr x8,[x24]
1826e1cd0	mov x23,x24
1826e1cd4	cbnz x8,0x1826e1cbc
1826e1cd8	b 0x1826e1cf8
1826e1cdc	b.eq 0x1826e1d54
1826e1ce0	ldr x8,[x24, #0x8]
1826e1ce4	cbnz x8,0x1826e1cbc
1826e1ce8	add x23,x24,#0x8
1826e1cec	b 0x1826e1cf8
1826e1cf0	mov x23,x20
1826e1cf4	mov x24,x20
1826e1cf8	mov w0,#0x30
1826e1cfc	mov x1,#0xdf80
1826e1d00	movk x1,#0x2c67, LSL #16
1826e1d04	movk x1,#0xc00, LSL #32
1826e1d08	movk x1,#0x102, LSL #48
1826e1d0c	bl 0x1880808c0
1826e1d10	mov x28,x0
1826e1d14	str w27,[x0, #0x20]
1826e1d18	str xzr,[x0, #0x28]
1826e1d1c	stp xzr,xzr,[x0]
1826e1d20	str x24,[x0, #0x10]
1826e1d24	str x0,[x23]
1826e1d28	ldr x8,[x19, #0xcb8]
1826e1d2c	ldr x8,[x8]
1826e1d30	cbz x8,0x1826e1d38
1826e1d34	str x8,[x19, #0xcb8]
1826e1d38	ldr x0,[x20]
1826e1d3c	mov x1,x28
1826e1d40	bl 0x1826c828c
1826e1d44	ldr x8,[x20, #0x8]
1826e1d48	add x8,x8,#0x1
1826e1d4c	str x8,[x20, #0x8]
1826e1d50	b 0x1826e1d58
1826e1d54	mov x28,x24
1826e1d58	add x0,x28,#0x28
1826e1d5c	mov x1,x26
1826e1d60	bl 0x1826e8c3c
1826e1d64	add x25,x25,#0x10
1826e1d68	cmp x25,x22
1826e1d6c	b.ne 0x1826e1a98
1826e1d70	b 0x1826e1e00
1826e1d74	adrp x0,0x1eb1b7000
1826e1d78	add x0,x0,#0x5c8
1826e1d7c	adrp x1,0x1e224a000
1826e1d80	add x1,x1,#0x130
1826e1d84	bl 0x188076560
1826e1d88	b 0x1826e1b50
1826e1d8c	mov x8,x19
1826e1d90	ldr x21,[x8], #0x8
1826e1d94	cmp x21,x8
1826e1d98	b.eq 0x1826e1de4
1826e1d9c	adrp x20,0x1eb1ae000
1826e1da0	add x20,x20,#0xcc0
1826e1da4	ldr x0,[x21, #0x28]
1826e1da8	bl 0x1826e1960
1826e1dac	ldr x9,[x21, #0x8]
1826e1db0	cbz x9,0x1826e1dc4
1826e1db4	mov x8,x9
1826e1db8	ldr x9,[x9]
1826e1dbc	cbnz x9,0x1826e1db4
1826e1dc0	b 0x1826e1dd8
1826e1dc4	ldr x8,[x21, #0x10]
1826e1dc8	ldr x9,[x8]
1826e1dcc	cmp x21,x9
1826e1dd0	mov x21,x8
1826e1dd4	b.ne 0x1826e1dc4
1826e1dd8	mov x21,x8
1826e1ddc	cmp x8,x20
1826e1de0	b.ne 0x1826e1da4
1826e1de4	mov x20,x19
1826e1de8	ldr x0,[x20, #0x8]!
1826e1dec	bl 0x1826e8bec
1826e1df0	str x20,[x19]
1826e1df4	str xzr,[x19, #0x10]
1826e1df8	str xzr,[x20]
1826e1dfc	b 0x1826e1e08
1826e1e00	ldr x0,[sp]
1826e1e04	bl 0x188076e60
1826e1e08	ldr x8,[sp, #0x18]
1826e1e0c	adrp x9,0x1e01cb000
1826e1e10	ldr x9,[x9, #0xd68]
1826e1e14	ldr x9,[x9]
1826e1e18	cmp x9,x8
1826e1e1c	b.ne 0x1826e1e40
1826e1e20	ldp x29,x30,[sp, #0x70]
1826e1e24	ldp x20,x19,[sp, #0x60]
1826e1e28	ldp x22,x21,[sp, #0x50]
1826e1e2c	ldp x24,x23,[sp, #0x40]
1826e1e30	ldp x26,x25,[sp, #0x30]
1826e1e34	ldp x28,x27,[sp, #0x20]
1826e1e38	add sp,sp,#0x80
1826e1e3c	retab
1826e1e40	bl 0x18806c140
1826e1e44	mov x19,x0
1826e1e48	b 0x1826e1e64
1826e1e4c	b 0x1826e1e50
1826e1e50	mov x19,x0
1826e1e54	mov x0,x26
1826e1e58	bl 0x1826e1960
1826e1e5c	mov x0,x26
1826e1e60	bl 0x188080890
1826e1e64	mov x0,x19
1826e1e68	bl 0x18806c090
