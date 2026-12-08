18df59b34	pacibsp
18df59b38	sub sp,sp,#0x40
18df59b3c	stp x20,x19,[sp, #0x20]
18df59b40	stp x29,x30,[sp, #0x30]
18df59b44	add x29,sp,#0x30
18df59b48	mov x19,x2
18df59b4c	mov x20,x0
18df59b50	adrp x8,0x1e01cb000
18df59b54	ldr x8,[x8, #0xd68]
18df59b58	ldr x8,[x8]
18df59b5c	str x8,[sp, #0x18]
18df59b60	adrp x2,0x1e2d08000
18df59b64	add x2,x2,#0x8a0
18df59b68	mov x0,x19
18df59b6c	bl 0x19005ece0
18df59b70	tbz w0,#0x0,0x18df59b80
18df59b74	adrp x0,0x1e2d08000
18df59b78	add x0,x0,#0x840
18df59b7c	b 0x18df59bc0
18df59b80	adrp x2,0x1e2d08000
18df59b84	add x2,x2,#0x8c0
18df59b88	mov x0,x19
18df59b8c	bl 0x19005ece0
18df59b90	tbz w0,#0x0,0x18df59ba0
18df59b94	adrp x0,0x1e2d2b000
18df59b98	add x0,x0,#0xeb8
18df59b9c	b 0x18df59bc0
18df59ba0	adrp x8,0x1e0824000
18df59ba4	ldr x8,[x8, #0x148]
18df59ba8	stp x20,x8,[sp, #0x8]
18df59bac	adrp x8,0x1f4973000
18df59bb0	add x1,x8,#0x630
18df59bb4	add x0,sp,#0x8
18df59bb8	mov x2,x19
18df59bbc	bl 0x190108ea0
18df59bc0	ldr x8,[sp, #0x18]
18df59bc4	adrp x9,0x1e01cb000
18df59bc8	ldr x9,[x9, #0xd68]
18df59bcc	ldr x9,[x9]
18df59bd0	cmp x9,x8
18df59bd4	b.ne 0x18df59be8
18df59bd8	ldp x29,x30,[sp, #0x30]
18df59bdc	ldp x20,x19,[sp, #0x20]
18df59be0	add sp,sp,#0x40
18df59be4	retab
18df59be8	bl 0x1900f5ac0
