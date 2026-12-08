18b52ba78	pacibsp
18b52ba7c	stp x22,x21,[sp, #-0x30]!
18b52ba80	stp x20,x19,[sp, #0x10]
18b52ba84	stp x29,x30,[sp, #0x20]
18b52ba88	add x29,sp,#0x20
18b52ba8c	mov x19,x0
18b52ba90	mov x0,x2
18b52ba94	bl 0x190108f20
18b52ba98	mov x21,x0
18b52ba9c	mov x0,x19
18b52baa0	bl 0x190108f20
18b52baa4	mov x20,x0
18b52baa8	mov x0,x21
18b52baac	bl 0x18b52b978
18b52bab0	mov x0,x21
18b52bab4	bl 0x190108f10
18b52bab8	mov x0,x20
18b52babc	ldp x29,x30,[sp, #0x20]
18b52bac0	ldp x20,x19,[sp, #0x10]
18b52bac4	ldp x22,x21,[sp], #0x30
18b52bac8	autibsp
18b52bacc	eor x16,x30,x30, LSL #0x1
18b52bad0	tbz x16,#0x3e,0x18b52bad8
18b52bad4	brk #0xc471
18b52bad8	b 0x190108f10
