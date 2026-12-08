1d30f7dc0	pacibsp
1d30f7dc4	sub sp,sp,#0xb0
1d30f7dc8	stp x26,x25,[sp, #0x60]
1d30f7dcc	stp x24,x23,[sp, #0x70]
1d30f7dd0	stp x22,x21,[sp, #0x80]
1d30f7dd4	stp x20,x19,[sp, #0x90]
1d30f7dd8	stp x29,x30,[sp, #0xa0]
1d30f7ddc	add x29,sp,#0xa0
1d30f7de0	ldr w8,[x0, #0x10]
1d30f7de4	ldr q0,[x20]
1d30f7de8	str q0,[sp, #0x20]
1d30f7dec	ldrb w9,[x20, #0x10]
1d30f7df0	strb w9,[sp, #0x30]
1d30f7df4	ldur q0,[x20, #0x12]
1d30f7df8	stur q0,[sp, #0x32]
1d30f7dfc	ldur q0,[x20, #0x22]
1d30f7e00	stur q0,[sp, #0x42]
1d30f7e04	ldur x9,[x20, #0x31]
1d30f7e08	stur x9,[sp, #0x51]
1d30f7e0c	ldrb w21,[x20, #0x11]
1d30f7e10	strb w21,[sp, #0x31]
1d30f7e14	ldr q0,[x0]
1d30f7e18	str q0,[sp]
1d30f7e1c	str w8,[sp, #0x10]
1d30f7e20	mov x0,sp
1d30f7e24	add x20,sp,#0x20
1d30f7e28	bl 0x1d30f805c
1d30f7e2c	mov x19,x0
1d30f7e30	adrp x8,0x1d3218000
1d30f7e34	add x8,x8,#0xbf0
1d30f7e38	sub x8,x8,#0x20
1d30f7e3c	orr x1,x8,#-0x8000000000000000
1d30f7e40	mov x0,#0x2b
1d30f7e44	movk x0,#0xd000, LSL #48
1d30f7e48	bl 0x1d81004a0
1d30f7e4c	mov x22,x0
1d30f7e50	mov x23,x1
1d30f7e54	mov x8,#-0x2000000000000000
1d30f7e58	stp xzr,x8,[sp, #0x20]
1d30f7e5c	add x20,sp,#0x20
1d30f7e60	mov x0,x21
1d30f7e64	bl 0x1d30f709c
1d30f7e68	ldp x21,x24,[sp, #0x20]
1d30f7e6c	stp x22,x23,[sp, #0x20]
1d30f7e70	mov x0,x23
1d30f7e74	bl 0x1d80ea230
1d30f7e78	add x20,sp,#0x20
1d30f7e7c	mov w0,#0x2e
1d30f7e80	mov x1,#-0x1f00000000000000
1d30f7e84	bl 0x1d80eb580
1d30f7e88	add x20,sp,#0x20
1d30f7e8c	mov x0,x21
1d30f7e90	mov x1,x24
1d30f7e94	bl 0x1d80eb580
1d30f7e98	ldp x0,x1,[sp, #0x20]
1d30f7e9c	bl 0x1d81004a0
1d30f7ea0	mov x20,x0
1d30f7ea4	mov x21,x1
1d30f7ea8	mov x0,x23
1d30f7eac	bl 0x1d80ea220
1d30f7eb0	mov x0,x24
1d30f7eb4	bl 0x1d80ea220
1d30f7eb8	mov x0,x20
1d30f7ebc	bl 0x1d30fb080
1d30f7ec0	bl 0x1d81009c0
1d30f7ec4	bl 0x1d8100cb0
1d30f7ec8	mov x21,x0
1d30f7ecc	bl 0x1d81009a0
1d30f7ed0	mov x0,x21
1d30f7ed4	bl 0x1d80ea220
1d30f7ed8	adrp x0,0x1ed255000
1d30f7edc	add x0,x0,#0xbd0
1d30f7ee0	adrp x1,0x1d3202000
1d30f7ee4	add x1,x1,#0x200
1d30f7ee8	bl 0x1d30ebb40
1d30f7eec	mov x21,x0
1d30f7ef0	mov x0,#0x0
1d30f7ef4	bl 0x1d81004e0
1d30f7ef8	mov x20,x0
1d30f7efc	bl 0x1d30eca84
1d30f7f00	movk x17,#0x2e3f, LSL #48
1d30f7f04	autda x16,x17
1d30f7f08	mov x17,x16
1d30f7f0c	xpacd x17
1d30f7f10	cmp x16,x17
1d30f7f14	b.eq 0x1d30f7f1c
1d30f7f18	brk #0xc472
1d30f7f1c	mov x23,x16
1d30f7f20	mov x16,x8
1d30f7f24	mov x17,x9
1d30f7f28	movk x17,#0x2e3f, LSL #48
1d30f7f2c	autda x16,x17
1d30f7f30	ldr x24,[x16, #0x48]
1d30f7f34	add x8,x24,x24, LSL #0x1
1d30f7f38	ldrb w9,[x23, #0x50]
1d30f7f3c	add x10,x9,#0x20
1d30f7f40	bic x25,x10,x9
1d30f7f44	add x1,x25,x8
1d30f7f48	orr x2,x9,#0x7
1d30f7f4c	mov x0,x21
1d30f7f50	bl 0x1d80ea210
1d30f7f54	mov x21,x0
1d30f7f58	adrp x8,0x1d3201000
1d30f7f5c	ldr q0,[x8, #0x970]
1d30f7f60	str q0,[x0, #0x10]
1d30f7f64	add x22,x0,x25
1d30f7f68	adrp x8,0x1ed256000
1d30f7f6c	ldr x8,[x8, #0xc70]
1d30f7f70	cmn x8,#0x1
1d30f7f74	b.eq 0x1d30f7f94
1d30f7f78	adrp x0,0x1ed256000
1d30f7f7c	add x0,x0,#0xc70
1d30f7f80	adrp x16,0x1d314d000
1d30f7f84	add x16,x16,#0xc60
1d30f7f88	paciza x16
1d30f7f8c	mov x1,x16
1d30f7f90	bl 0x1d80ea300
1d30f7f94	adrp x1,0x1ed256000
1d30f7f98	add x1,x1,#0xc78
1d30f7f9c	mov x0,x20
1d30f7fa0	bl 0x1d30ebc20
1d30f7fa4	mov x1,x0
1d30f7fa8	ldr x25,[x23, #0x10]!
1d30f7fac	mov x26,x23
1d30f7fb0	movk x26,#0xe3ba, LSL #48
1d30f7fb4	mov x0,x22
1d30f7fb8	mov x2,x20
1d30f7fbc	mov x17,x23
1d30f7fc0	movk x17,#0xe3ba, LSL #48
1d30f7fc4	blraa x25,x17
1d30f7fc8	adrp x8,0x1ed256000
1d30f7fcc	ldr x8,[x8, #0xc50]
1d30f7fd0	cmn x8,#0x1
1d30f7fd4	b.eq 0x1d30f7ff4
1d30f7fd8	adrp x0,0x1ed256000
1d30f7fdc	add x0,x0,#0xc50
1d30f7fe0	adrp x16,0x1d314d000
1d30f7fe4	add x16,x16,#0xbac
1d30f7fe8	paciza x16
1d30f7fec	mov x1,x16
1d30f7ff0	bl 0x1d80ea300
1d30f7ff4	add x23,x22,x24
1d30f7ff8	adrp x1,0x1ed256000
1d30f7ffc	add x1,x1,#0xc58
1d30f8000	mov x0,x20
1d30f8004	bl 0x1d30ebc20
1d30f8008	mov x1,x0
1d30f800c	mov x0,x23
1d30f8010	mov x2,x20
1d30f8014	blraa x25,x26
1d30f8018	add x8,x22,x24, LSL #0x1
1d30f801c	bl 0x1d81004b0
1d30f8020	mov x0,x21
1d30f8024	mov x20,x19
1d30f8028	bl 0x1d31ead78
1d30f802c	mov x0,x21
1d30f8030	bl 0x1d80ec2d0
1d30f8034	mov x20,x21
1d30f8038	bl 0x1d30efdb8
1d30f803c	mov x0,x19
1d30f8040	ldp x29,x30,[sp, #0xa0]
1d30f8044	ldp x20,x19,[sp, #0x90]
1d30f8048	ldp x22,x21,[sp, #0x80]
1d30f804c	ldp x24,x23,[sp, #0x70]
1d30f8050	ldp x26,x25,[sp, #0x60]
1d30f8054	add sp,sp,#0xb0
1d30f8058	retab
