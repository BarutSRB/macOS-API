18ab58a48	pacibsp
18ab58a4c	stp x22,x21,[sp, #-0x30]!
18ab58a50	stp x20,x19,[sp, #0x10]
18ab58a54	stp x29,x30,[sp, #0x20]
18ab58a58	add x29,sp,#0x20
18ab58a5c	mov x20,x0
18ab58a60	mov x0,x2
18ab58a64	bl 0x190108f20
18ab58a68	mov x19,x0
18ab58a6c	adrp x8,0x1ed98b000
18ab58a70	ldrsw x21,[x8, #0x32c]
18ab58a74	add x8,x20,x21
18ab58a78	ldr x0,[x8]
18ab58a7c	cbz x0,0x18ab58ab4
18ab58a80	bl 0x19005f120
18ab58a84	tbnz w0,#0x0,0x18ab58aac
18ab58a88	ldr x0,[x20, x21#0x0]
18ab58a8c	bl 0x19008eb40
18ab58a90	bl 0x190108d50
18ab58a94	mov x21,x0
18ab58a98	bl 0x190108f10
18ab58a9c	cbz x21,0x18ab58aac
18ab58aa0	mov x0,x20
18ab58aa4	bl 0x190023cc0
18ab58aa8	b 0x18ab58ab4
18ab58aac	mov x0,x20
18ab58ab0	bl 0x19000f990
18ab58ab4	mov x0,x19
18ab58ab8	ldp x29,x30,[sp, #0x20]
18ab58abc	ldp x20,x19,[sp, #0x10]
18ab58ac0	ldp x22,x21,[sp], #0x30
18ab58ac4	autibsp
18ab58ac8	eor x16,x30,x30, LSL #0x1
18ab58acc	tbz x16,#0x3e,0x18ab58ad4
18ab58ad0	brk #0xc471
18ab58ad4	b 0x190108f10
18ab58ad8	mov x20,x0
18ab58adc	mov x0,x19
18ab58ae0	bl 0x190108f10
18ab58ae4	mov x0,x20
18ab58ae8	bl 0x1900f44e0
