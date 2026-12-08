182b46e4c	pacibsp
182b46e50	stp x22,x21,[sp, #-0x30]!
182b46e54	stp x20,x19,[sp, #0x10]
182b46e58	stp x29,x30,[sp, #0x20]
182b46e5c	add x29,sp,#0x20
182b46e60	mov x19,x1
182b46e64	ldr w8,[x0]
182b46e68	tbnz w8,#0x1f,0x182b46ed8
182b46e6c	ldr w8,[x0, #0x4]
182b46e70	cmp w8,#0x24
182b46e74	b.ne 0x182b46ed8
182b46e78	ldr w8,[x0, #0xc]
182b46e7c	ldr w20,[x0, #0x20]
182b46e80	mov x0,x8
182b46e84	bl 0x1828d09d4
182b46e88	mov x21,x0
182b46e8c	mov x0,x20
182b46e90	bl 0x1829ef0e4
182b46e94	cbz x0,0x182b46ed0
182b46e98	mov x20,x0
182b46e9c	ldr w8,[x0, #0x8dc]
182b46ea0	sub w8,w8,#0x1
182b46ea4	cmp w8,#0x2
182b46ea8	b.cc 0x182b46ef4
182b46eac	adrp x3,0x182c7f000
182b46eb0	add x3,x3,#0x457
182b46eb4	mov x0,x21
182b46eb8	mov x1,x20
182b46ebc	mov w2,#0x10000
182b46ec0	mov w4,#0x1
182b46ec4	mov w5,#0x11
182b46ec8	bl 0x182864938
182b46ecc	cbz w0,0x182b46ef4
182b46ed0	mov w8,#0x0
182b46ed4	b 0x182b46efc
182b46ed8	mov w8,#0xfffffed0
182b46edc	str w8,[x19, #0x20]
182b46ee0	adrp x8,0x1e01cc000
182b46ee4	ldr x8,[x8, #0x9f8]
182b46ee8	ldr x8,[x8]
182b46eec	str x8,[x19, #0x18]
182b46ef0	b 0x182b46f1c
182b46ef4	ldrb w8,[x20, #0x966]
182b46ef8	and w8,w8,#0x1
182b46efc	strb w8,[x19, #0x24]
182b46f00	str wzr,[x19, #0x20]
182b46f04	adrp x8,0x1e01cc000
182b46f08	ldr x8,[x8, #0x9f8]
182b46f0c	ldr x8,[x8]
182b46f10	str x8,[x19, #0x18]
182b46f14	mov w8,#0x28
182b46f18	str w8,[x19, #0x4]
182b46f1c	ldp x29,x30,[sp, #0x20]
182b46f20	ldp x20,x19,[sp, #0x10]
182b46f24	ldp x22,x21,[sp], #0x30
182b46f28	retab
