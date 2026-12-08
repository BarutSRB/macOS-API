1829f5b28	cbz x0,0x1829f5b38
1829f5b2c	ldrb w8,[x0, #0x967]
1829f5b30	ubfx w0,w8,#0x4,#0x1
1829f5b34	ret
1829f5b38	pacibsp
1829f5b3c	sub sp,sp,#0x30
1829f5b40	stp x20,x19,[sp, #0x10]
1829f5b44	stp x29,x30,[sp, #0x20]
1829f5b48	add x29,sp,#0x20
1829f5b4c	adrp x8,0x1ed87c000
1829f5b50	ldr x19,[x8, #0x10]
1829f5b54	mov x0,x19
1829f5b58	mov w1,#0x0
1829f5b5c	bl 0x1880770a0
1829f5b60	cbz w0,0x1829f5ba0
1829f5b64	adrp x8,0x182c2b000
1829f5b68	ldr d0,[x8, #0x138]
1829f5b6c	str s0,[sp]
1829f5b70	adrp x8,0x182c7c000
1829f5b74	add x8,x8,#0x46b
1829f5b78	stur x8,[sp, #0x4]
1829f5b7c	adrp x0,0x182693000
1829f5b80	add x0,x0,#0x0
1829f5b84	adrp x3,0x182ccf000
1829f5b88	add x3,x3,#0x7a7
1829f5b8c	mov x4,sp
1829f5b90	mov x1,x19
1829f5b94	mov w2,#0x0
1829f5b98	mov w5,#0xc
1829f5b9c	bl 0x188075f70
1829f5ba0	adrp x8,0x1eb129000
1829f5ba4	ldr x8,[x8, #0xf0]
1829f5ba8	cmn x8,#0x1
1829f5bac	b.ne 0x1829f5bc8
1829f5bb0	mov w0,#0x0
1829f5bb4	ldp x29,x30,[sp, #0x20]
1829f5bb8	ldp x20,x19,[sp, #0x10]
1829f5bbc	add sp,sp,#0x30
1829f5bc0	autibsp
1829f5bc4	ret
1829f5bc8	adrp x0,0x1eb129000
1829f5bcc	add x0,x0,#0xf0
1829f5bd0	adrp x1,0x1e2245000
1829f5bd4	add x1,x1,#0x9a0
1829f5bd8	bl 0x188076550
1829f5bdc	mov w0,#0x0
1829f5be0	b 0x1829f5bb4
