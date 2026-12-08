182b57d0c	pacibsp
182b57d10	sub sp,sp,#0x60
182b57d14	stp d9,d8,[sp, #0x10]
182b57d18	stp x24,x23,[sp, #0x20]
182b57d1c	stp x22,x21,[sp, #0x30]
182b57d20	stp x20,x19,[sp, #0x40]
182b57d24	stp x29,x30,[sp, #0x50]
182b57d28	add x29,sp,#0x50
182b57d2c	mov x19,x1
182b57d30	adrp x8,0x1e01cb000
182b57d34	ldr x8,[x8, #0xd68]
182b57d38	ldr x8,[x8]
182b57d3c	str x8,[sp, #0x8]
182b57d40	ldr w8,[x0]
182b57d44	tbnz w8,#0x1f,0x182b57d88
182b57d48	mov x21,x0
182b57d4c	ldr w8,[x0, #0x4]
182b57d50	mov w9,#0xffffefd3
182b57d54	mov w10,#0xffffefff
182b57d58	add w9,w8,w9
182b57d5c	cmp w9,w10
182b57d60	b.cc 0x182b57d88
182b57d64	ldr w9,[x21, #0x28]
182b57d68	cmp w9,#0x400
182b57d6c	b.hi 0x182b57d88
182b57d70	sub w10,w8,#0x2c
182b57d74	cmp w9,w10, LSR #0x2
182b57d78	lsl w9,w9,#0x2
182b57d7c	add w9,w9,#0x2c
182b57d80	ccmp w8,w9,#0x0,ls
182b57d84	b.eq 0x182b57dd4
182b57d88	mov w8,#0xfffffed0
182b57d8c	str w8,[x19, #0x20]
182b57d90	adrp x8,0x1e01cb000
182b57d94	ldr x8,[x8, #0xf70]
182b57d98	ldr x8,[x8]
182b57d9c	str x8,[x19, #0x18]
182b57da0	ldr x8,[sp, #0x8]
182b57da4	adrp x9,0x1e01cb000
182b57da8	ldr x9,[x9, #0xd68]
182b57dac	ldr x9,[x9]
182b57db0	cmp x9,x8
182b57db4	b.ne 0x182b57e98
182b57db8	ldp x29,x30,[sp, #0x50]
182b57dbc	ldp x20,x19,[sp, #0x40]
182b57dc0	ldp x22,x21,[sp, #0x30]
182b57dc4	ldp x24,x23,[sp, #0x20]
182b57dc8	ldp d9,d8,[sp, #0x10]
182b57dcc	add sp,sp,#0x60
182b57dd0	retab
182b57dd4	ldr w0,[x21, #0xc]
182b57dd8	bl 0x1828f1a04
182b57ddc	ldr w22,[x21, #0x28]
182b57de0	cbz w22,0x182b57e8c
182b57de4	mov x20,x0
182b57de8	mov x23,#0x0
182b57dec	add x24,x21,#0x2c
182b57df0	ldp s0,s1,[x21, #0x20]
182b57df4	scvtf s8,s0
182b57df8	scvtf s9,s1
182b57dfc	ldr w0,[x24, x23, LSL #0x2]
182b57e00	bl 0x182a12634
182b57e04	mov x21,x0
182b57e08	mov x0,x20
182b57e0c	mov w1,#0x1
182b57e10	mov x2,x21
182b57e14	mov w3,#0x1
182b57e18	mov w4,#0x1
182b57e1c	bl 0x18288558c
182b57e20	cbz w0,0x182b57e34
182b57e24	mov x0,x21
182b57e28	bl 0x182a14c0c
182b57e2c	str w0,[sp, #0x4]
182b57e30	b 0x182b57e5c
182b57e34	cbz x21,0x182b57e78
182b57e38	mov x0,x20
182b57e3c	mov w1,#0x4
182b57e40	mov x2,x21
182b57e44	mov w3,#0x1
182b57e48	mov w4,#0x1
182b57e4c	bl 0x18288558c
182b57e50	cbz w0,0x182b57e78
182b57e54	ldr w8,[x21]
182b57e58	str w8,[sp, #0x4]
182b57e5c	add x1,sp,#0x4
182b57e60	mov x0,x20
182b57e64	mov v0.16B,v8.16B
182b57e68	mov v1.16B,v9.16B
182b57e6c	mov w2,#0x1
182b57e70	mov x3,#0x0
182b57e74	bl 0x182a21cd4
182b57e78	add x23,x23,#0x1
182b57e7c	subs x22,x22,#0x1
182b57e80	b.ne 0x182b57dfc
182b57e84	mov w8,#0x0
182b57e88	b 0x182b57e90
182b57e8c	mov w8,#0x3e8
182b57e90	str w8,[x19, #0x20]
182b57e94	b 0x182b57da0
182b57e98	bl 0x18806c140
