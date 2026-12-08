1d3105bb0	pacibsp
1d3105bb4	sub sp,sp,#0xa0
1d3105bb8	stp x26,x25,[sp, #0x50]
1d3105bbc	stp x24,x23,[sp, #0x60]
1d3105bc0	stp x22,x21,[sp, #0x70]
1d3105bc4	stp x20,x19,[sp, #0x80]
1d3105bc8	stp x29,x30,[sp, #0x90]
1d3105bcc	add x29,sp,#0x90
1d3105bd0	ldr w8,[x0, #0x10]
1d3105bd4	ldrb w9,[x20, #0x10]
1d3105bd8	ldrb w23,[x20, #0x11]
1d3105bdc	ldrb w10,[x20, #0x28]
1d3105be0	ldr q0,[x20]
1d3105be4	str q0,[sp, #0x20]
1d3105be8	strb w9,[sp, #0x30]
1d3105bec	strb w23,[sp, #0x31]
1d3105bf0	ldur q0,[x20, #0x18]
1d3105bf4	stur q0,[sp, #0x38]
1d3105bf8	strb w10,[sp, #0x48]
1d3105bfc	ldr q0,[x0]
1d3105c00	str q0,[sp]
1d3105c04	str w8,[sp, #0x10]
1d3105c08	mov x0,sp
1d3105c0c	add x20,sp,#0x20
1d3105c10	bl 0x1d3105e78
1d3105c14	mov x19,x0
1d3105c18	adrp x8,0x1d3218000
1d3105c1c	add x8,x8,#0xde0
1d3105c20	sub x8,x8,#0x20
1d3105c24	orr x1,x8,#-0x8000000000000000
1d3105c28	mov x0,#0x30
1d3105c2c	movk x0,#0xd000, LSL #48
1d3105c30	bl 0x1d81004a0
1d3105c34	mov x22,x0
1d3105c38	mov x21,x1
1d3105c3c	mov x8,#-0x2000000000000000
1d3105c40	stp xzr,x8,[sp, #0x20]
1d3105c44	cmp w23,#0x1
1d3105c48	mov w8,#0x7865
1d3105c4c	movk w8,#0x7469, LSL #16
1d3105c50	mov x9,#0x6e65
1d3105c54	movk x9,#0x6574, LSL #16
1d3105c58	movk x9,#0x72, LSL #32
1d3105c5c	csel x0,x8,x9,eq
1d3105c60	mov x8,#-0x1b00000000000000
1d3105c64	mov x9,#-0x1c00000000000000
1d3105c68	csel x23,x9,x8,eq
1d3105c6c	add x20,sp,#0x20
1d3105c70	mov x1,x23
1d3105c74	bl 0x1d80eb580
1d3105c78	mov x0,x23
1d3105c7c	bl 0x1d80ea220
1d3105c80	ldp x23,x24,[sp, #0x20]
1d3105c84	stp x22,x21,[sp, #0x20]
1d3105c88	mov x0,x21
1d3105c8c	bl 0x1d80ea230
1d3105c90	add x20,sp,#0x20
1d3105c94	mov w0,#0x2e
1d3105c98	mov x1,#-0x1f00000000000000
1d3105c9c	bl 0x1d80eb580
1d3105ca0	add x20,sp,#0x20
1d3105ca4	mov x0,x23
1d3105ca8	mov x1,x24
1d3105cac	bl 0x1d80eb580
1d3105cb0	ldp x0,x1,[sp, #0x20]
1d3105cb4	bl 0x1d81004a0
1d3105cb8	mov x20,x0
1d3105cbc	mov x22,x1
1d3105cc0	mov x0,x21
1d3105cc4	bl 0x1d80ea220
1d3105cc8	mov x0,x24
1d3105ccc	bl 0x1d80ea220
1d3105cd0	mov x0,x20
1d3105cd4	mov x1,x22
1d3105cd8	mov x20,x19
1d3105cdc	bl 0x1d81009c0
1d3105ce0	bl 0x1d8100cb0
1d3105ce4	mov x21,x0
1d3105ce8	bl 0x1d81009a0
1d3105cec	mov x0,x21
1d3105cf0	bl 0x1d80ea220
1d3105cf4	adrp x0,0x1ed255000
1d3105cf8	add x0,x0,#0xbd0
1d3105cfc	adrp x1,0x1d3202000
1d3105d00	add x1,x1,#0x200
1d3105d04	bl 0x1d30ebb40
1d3105d08	mov x21,x0
1d3105d0c	mov x0,#0x0
1d3105d10	bl 0x1d81004e0
1d3105d14	mov x20,x0
1d3105d18	bl 0x1d30eca84
1d3105d1c	movk x17,#0x2e3f, LSL #48
1d3105d20	autda x16,x17
1d3105d24	mov x17,x16
1d3105d28	xpacd x17
1d3105d2c	cmp x16,x17
1d3105d30	b.eq 0x1d3105d38
1d3105d34	brk #0xc472
1d3105d38	mov x23,x16
1d3105d3c	mov x16,x8
1d3105d40	mov x17,x9
1d3105d44	movk x17,#0x2e3f, LSL #48
1d3105d48	autda x16,x17
1d3105d4c	ldr x24,[x16, #0x48]
1d3105d50	add x8,x24,x24, LSL #0x1
1d3105d54	ldrb w9,[x23, #0x50]
1d3105d58	add x10,x9,#0x20
1d3105d5c	bic x25,x10,x9
1d3105d60	add x1,x25,x8
1d3105d64	orr x2,x9,#0x7
1d3105d68	mov x0,x21
1d3105d6c	bl 0x1d80ea210
1d3105d70	mov x21,x0
1d3105d74	adrp x8,0x1d3201000
1d3105d78	ldr q0,[x8, #0x970]
1d3105d7c	str q0,[x0, #0x10]
1d3105d80	add x22,x0,x25
1d3105d84	adrp x8,0x1ed256000
1d3105d88	ldr x8,[x8, #0xc70]
1d3105d8c	cmn x8,#0x1
1d3105d90	b.eq 0x1d3105db0
1d3105d94	adrp x0,0x1ed256000
1d3105d98	add x0,x0,#0xc70
1d3105d9c	adrp x16,0x1d314d000
1d3105da0	add x16,x16,#0xc60
1d3105da4	paciza x16
1d3105da8	mov x1,x16
1d3105dac	bl 0x1d80ea300
1d3105db0	adrp x1,0x1ed256000
1d3105db4	add x1,x1,#0xc78
1d3105db8	mov x0,x20
1d3105dbc	bl 0x1d30ebc20
1d3105dc0	mov x1,x0
1d3105dc4	ldr x25,[x23, #0x10]!
1d3105dc8	mov x26,x23
1d3105dcc	movk x26,#0xe3ba, LSL #48
1d3105dd0	mov x0,x22
1d3105dd4	mov x2,x20
1d3105dd8	mov x17,x23
1d3105ddc	movk x17,#0xe3ba, LSL #48
1d3105de0	blraa x25,x17
1d3105de4	adrp x8,0x1ed256000
1d3105de8	ldr x8,[x8, #0xc50]
1d3105dec	cmn x8,#0x1
1d3105df0	b.eq 0x1d3105e10
1d3105df4	adrp x0,0x1ed256000
1d3105df8	add x0,x0,#0xc50
1d3105dfc	adrp x16,0x1d314d000
1d3105e00	add x16,x16,#0xbac
1d3105e04	paciza x16
1d3105e08	mov x1,x16
1d3105e0c	bl 0x1d80ea300
1d3105e10	add x23,x22,x24
1d3105e14	adrp x1,0x1ed256000
1d3105e18	add x1,x1,#0xc58
1d3105e1c	mov x0,x20
1d3105e20	bl 0x1d30ebc20
1d3105e24	mov x1,x0
1d3105e28	mov x0,x23
1d3105e2c	mov x2,x20
1d3105e30	blraa x25,x26
1d3105e34	add x8,x22,x24, LSL #0x1
1d3105e38	bl 0x1d81004b0
1d3105e3c	mov x0,x21
1d3105e40	mov x20,x19
1d3105e44	bl 0x1d31ead78
1d3105e48	mov x0,x21
1d3105e4c	bl 0x1d80ec2d0
1d3105e50	mov x20,x21
1d3105e54	bl 0x1d30efdb8
1d3105e58	mov x0,x19
1d3105e5c	ldp x29,x30,[sp, #0x90]
1d3105e60	ldp x20,x19,[sp, #0x80]
1d3105e64	ldp x22,x21,[sp, #0x70]
1d3105e68	ldp x24,x23,[sp, #0x60]
1d3105e6c	ldp x26,x25,[sp, #0x50]
1d3105e70	add sp,sp,#0xa0
1d3105e74	retab
