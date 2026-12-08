18b52b094	pacibsp
18b52b098	sub sp,sp,#0x40
18b52b09c	stp x20,x19,[sp, #0x20]
18b52b0a0	stp x29,x30,[sp, #0x30]
18b52b0a4	add x29,sp,#0x30
18b52b0a8	mov x19,x2
18b52b0ac	adrp x8,0x1eb4c9000
18b52b0b0	ldr x8,[x8, #0x7a8]
18b52b0b4	add x20,x0,x8
18b52b0b8	add x1,sp,#0x8
18b52b0bc	mov x0,x20
18b52b0c0	mov w2,#0x1
18b52b0c4	mov x3,#0x0
18b52b0c8	bl 0x1901095e0
18b52b0cc	str x19,[x20]
18b52b0d0	ldp x29,x30,[sp, #0x30]
18b52b0d4	ldp x20,x19,[sp, #0x20]
18b52b0d8	add sp,sp,#0x40
18b52b0dc	retab
