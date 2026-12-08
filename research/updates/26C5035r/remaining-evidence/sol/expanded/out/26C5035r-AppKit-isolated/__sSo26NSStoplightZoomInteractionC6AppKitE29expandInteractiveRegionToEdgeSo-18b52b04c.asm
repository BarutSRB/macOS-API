18b52b04c	pacibsp
18b52b050	sub sp,sp,#0x40
18b52b054	stp x20,x19,[sp, #0x20]
18b52b058	stp x29,x30,[sp, #0x30]
18b52b05c	add x29,sp,#0x30
18b52b060	adrp x8,0x1eb4c9000
18b52b064	ldr x8,[x8, #0x7a8]
18b52b068	add x19,x20,x8
18b52b06c	add x1,sp,#0x8
18b52b070	mov x0,x19
18b52b074	mov x2,#0x0
18b52b078	mov x3,#0x0
18b52b07c	bl 0x1901095e0
18b52b080	ldr x0,[x19]
18b52b084	ldp x29,x30,[sp, #0x30]
18b52b088	ldp x20,x19,[sp, #0x20]
18b52b08c	add sp,sp,#0x40
18b52b090	retab
