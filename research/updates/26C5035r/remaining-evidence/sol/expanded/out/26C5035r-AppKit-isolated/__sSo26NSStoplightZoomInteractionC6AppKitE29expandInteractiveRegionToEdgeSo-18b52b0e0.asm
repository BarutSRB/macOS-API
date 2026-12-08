18b52b0e0	pacibsp
18b52b0e4	sub sp,sp,#0x50
18b52b0e8	stp x22,x21,[sp, #0x20]
18b52b0ec	stp x20,x19,[sp, #0x30]
18b52b0f0	stp x29,x30,[sp, #0x40]
18b52b0f4	add x29,sp,#0x40
18b52b0f8	mov x19,x0
18b52b0fc	adrp x8,0x1eb4c9000
18b52b100	ldr x8,[x8, #0x7a8]
18b52b104	add x21,x20,x8
18b52b108	add x1,sp,#0x8
18b52b10c	mov x0,x21
18b52b110	mov w2,#0x1
18b52b114	mov x3,#0x0
18b52b118	bl 0x1901095e0
18b52b11c	str x19,[x21]
18b52b120	ldp x29,x30,[sp, #0x40]
18b52b124	ldp x20,x19,[sp, #0x30]
18b52b128	ldp x22,x21,[sp, #0x20]
18b52b12c	add sp,sp,#0x50
18b52b130	retab
