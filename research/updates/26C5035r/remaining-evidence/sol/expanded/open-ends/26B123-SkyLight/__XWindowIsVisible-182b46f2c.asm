182b46f2c	pacibsp
182b46f30	stp x22,x21,[sp, #-0x30]!
182b46f34	stp x20,x19,[sp, #0x10]
182b46f38	stp x29,x30,[sp, #0x20]
182b46f3c	add x29,sp,#0x20
182b46f40	mov x19,x1
182b46f44	ldr w8,[x0]
182b46f48	tbnz w8,#0x1f,0x182b46fac
182b46f4c	ldr w8,[x0, #0x4]
182b46f50	cmp w8,#0x24
182b46f54	b.ne 0x182b46fac
182b46f58	ldr w21,[x0, #0xc]
182b46f5c	ldr w0,[x0, #0x20]
182b46f60	bl 0x1829ef0e4
182b46f64	cbz x0,0x182b46fa4
182b46f68	mov x20,x0
182b46f6c	mov x0,x21
182b46f70	bl 0x1828d09d4
182b46f74	ldr w8,[x20, #0x8dc]
182b46f78	sub w8,w8,#0x1
182b46f7c	cmp w8,#0x2
182b46f80	b.cc 0x182b46fc8
182b46f84	adrp x3,0x182c7f000
182b46f88	add x3,x3,#0x46d
182b46f8c	mov x1,x20
182b46f90	mov w2,#0x10000
182b46f94	mov w4,#0x1
182b46f98	mov w5,#0x1
182b46f9c	bl 0x182864938
182b46fa0	cbz w0,0x182b46fc8
182b46fa4	mov w8,#0x0
182b46fa8	b 0x182b46fd0
182b46fac	mov w8,#0xfffffed0
182b46fb0	str w8,[x19, #0x20]
182b46fb4	adrp x8,0x1e01cc000
182b46fb8	ldr x8,[x8, #0x9f8]
182b46fbc	ldr x8,[x8]
182b46fc0	str x8,[x19, #0x18]
182b46fc4	b 0x182b46ff0
182b46fc8	ldrb w8,[x20, #0x967]
182b46fcc	ubfx w8,w8,#0x4,#0x1
182b46fd0	strb w8,[x19, #0x24]
182b46fd4	str wzr,[x19, #0x20]
182b46fd8	adrp x8,0x1e01cc000
182b46fdc	ldr x8,[x8, #0x9f8]
182b46fe0	ldr x8,[x8]
182b46fe4	str x8,[x19, #0x18]
182b46fe8	mov w8,#0x28
182b46fec	str w8,[x19, #0x4]
182b46ff0	ldp x29,x30,[sp, #0x20]
182b46ff4	ldp x20,x19,[sp, #0x10]
182b46ff8	ldp x22,x21,[sp], #0x30
182b46ffc	retab
