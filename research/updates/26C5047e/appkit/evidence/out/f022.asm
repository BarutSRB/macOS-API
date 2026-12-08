18b273ec4	pacibsp
18b273ec8	sub sp,sp,#0x90
18b273ecc	stp x22,x21,[sp, #0x60]
18b273ed0	stp x20,x19,[sp, #0x70]
18b273ed4	stp x29,x30,[sp, #0x80]
18b273ed8	add x29,sp,#0x80
18b273edc	adrp x8,0x1eb4fa000
18b273ee0	ldr x19,[x8, #0xc78]
18b273ee4	ldr x0,[x20, x19#0x0]
18b273ee8	cbz x0,0x18b273ef4
18b273eec	bl 0x19005dc90
18b273ef0	ldr x0,[x20, x19#0x0]
18b273ef4	str xzr,[x20, x19#0x0]
18b273ef8	bl 0x190108fb0
18b273efc	adrp x8,0x1eb4fa000
18b273f00	ldr x8,[x8, #0xc80]
18b273f04	add x19,x20,x8
18b273f08	add x1,sp,#0x8
18b273f0c	mov x0,x19
18b273f10	mov w2,#0x1
18b273f14	mov x3,#0x0
18b273f18	bl 0x190109680
18b273f1c	ldp q1,q0,[x19]
18b273f20	stp q1,q0,[sp, #0x20]
18b273f24	movi v0.2D,#0x0
18b273f28	stp q0,q0,[x19]
18b273f2c	ldr x8,[sp, #0x38]
18b273f30	cbz x8,0x18b273f8c
18b273f34	add x0,sp,#0x20
18b273f38	add x1,sp,#0x40
18b273f3c	bl 0x18b235058
18b273f40	adrp x8,0x1e078f000
18b273f44	ldr x0,[x8, #0x7b0]
18b273f48	bl 0x190108f90
18b273f4c	mov x19,x0
18b273f50	ldr x21,[sp, #0x58]
18b273f54	add x0,sp,#0x40
18b273f58	mov x1,x21
18b273f5c	bl 0x18b242820
18b273f60	mov x1,x21
18b273f64	bl 0x1900fdfd0
18b273f68	mov x21,x0
18b273f6c	mov x0,x19
18b273f70	mov x2,x21
18b273f74	bl 0x19006de50
18b273f78	mov x0,x21
18b273f7c	bl 0x190109cd0
18b273f80	add x0,sp,#0x40
18b273f84	bl 0x18b2350bc
18b273f88	b 0x18b273f94
18b273f8c	add x0,sp,#0x20
18b273f90	bl 0x18b247140
18b273f94	adrp x8,0x1eb4fa000
18b273f98	ldr x8,[x8, #0xc88]
18b273f9c	ldr x19,[x20, x8#0x0]
18b273fa0	str xzr,[x20, x8#0x0]
18b273fa4	cbz x19,0x18b273fb8
18b273fa8	mov x20,x19
18b273fac	bl 0x18b2750c0
18b273fb0	mov x0,x19
18b273fb4	bl 0x190109ba0
18b273fb8	ldp x29,x30,[sp, #0x80]
18b273fbc	ldp x20,x19,[sp, #0x70]
18b273fc0	ldp x22,x21,[sp, #0x60]
18b273fc4	add sp,sp,#0x90
18b273fc8	retab
