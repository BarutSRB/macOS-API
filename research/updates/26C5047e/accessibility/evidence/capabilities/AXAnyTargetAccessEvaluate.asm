192a0fe3c	pacibsp
192a0fe40	sub sp,sp,#0x80
192a0fe44	stp x26,x25,[sp, #0x30]
192a0fe48	stp x24,x23,[sp, #0x40]
192a0fe4c	stp x22,x21,[sp, #0x50]
192a0fe50	stp x20,x19,[sp, #0x60]
192a0fe54	stp x29,x30,[sp, #0x70]
192a0fe58	add x29,sp,#0x70
192a0fe5c	mov x20,x0
192a0fe60	mov x19,x8
192a0fe64	adrp x8,0x192a43000
192a0fe68	add x8,x8,#0xaa0
192a0fe6c	ldp q0,q1,[x8]
192a0fe70	stp q0,q1,[x19]
192a0fe74	movi v0.2D,#0x0
192a0fe78	stp q0,q0,[sp, #0x10]
192a0fe7c	mov x22,x0
192a0fe80	ldr x8,[x22, #0x10]!
192a0fe84	str xzr,[sp, #0x8]
192a0fe88	add x2,sp,#0x10
192a0fe8c	add x3,sp,#0x8
192a0fe90	mov w1,#0x2
192a0fe94	blraa x8,x22
192a0fe98	mov w21,#0x1
192a0fe9c	cbz w0,0x192a0ff10
192a0fea0	mov x25,#0x0
192a0fea4	adrp x23,0x192a43000
192a0fea8	add x23,x23,#0xa80
192a0feac	mov x24,#-0x2
192a0feb0	adrp x26,0x192a43000
192a0feb4	add x26,x26,#0xa70
192a0feb8	ldrb w8,[sp, #0x11]
192a0febc	ldrb w9,[sp, #0x10]
192a0fec0	tbnz w9,#0x0,0x192a0ff30
192a0fec4	tbz w8,#0x0,0x192a0ff44
192a0fec8	cbz x24,0x192a0ff4c
192a0fecc	add x25,x25,#0x1
192a0fed0	movi v0.2D,#0x0
192a0fed4	stp q0,q0,[sp, #0x10]
192a0fed8	str xzr,[sp, #0x8]
192a0fedc	lsl x8,x25,#0x4
192a0fee0	ldr x1,[x26, x8#0x0]
192a0fee4	ldr x8,[x20, #0x10]
192a0fee8	add x2,sp,#0x10
192a0feec	add x3,sp,#0x8
192a0fef0	mov x0,x20
192a0fef4	blraa x8,x22
192a0fef8	add x23,x23,#0x10
192a0fefc	add x24,x24,#0x1
192a0ff00	cbnz w0,0x192a0feb8
192a0ff04	add w9,w24,#0x3
192a0ff08	mov w8,#0x1
192a0ff0c	b 0x192a0ff18
192a0ff10	mov w8,#0xffffffff
192a0ff14	mov w9,#0x1
192a0ff18	str w9,[x19, #0x4]
192a0ff1c	str w8,[x19, #0x18]
192a0ff20	strb w21,[x19, #0x8]
192a0ff24	ldr x8,[sp, #0x8]
192a0ff28	str x8,[x19, #0x10]
192a0ff2c	b 0x192a0ff58
192a0ff30	add w9,w24,#0x3
192a0ff34	str w8,[x19, #0x18]
192a0ff38	ldur w8,[x23, #-0x8]
192a0ff3c	stp w8,w9,[x19]
192a0ff40	b 0x192a0ff58
192a0ff44	add w9,w24,#0x3
192a0ff48	b 0x192a0ff50
192a0ff4c	mov w9,#0x3
192a0ff50	str w9,[x19, #0x4]
192a0ff54	str w8,[x19, #0x18]
192a0ff58	ldp x29,x30,[sp, #0x70]
192a0ff5c	ldp x20,x19,[sp, #0x60]
192a0ff60	ldp x22,x21,[sp, #0x50]
192a0ff64	ldp x24,x23,[sp, #0x40]
192a0ff68	ldp x26,x25,[sp, #0x30]
192a0ff6c	add sp,sp,#0x80
192a0ff70	retab
