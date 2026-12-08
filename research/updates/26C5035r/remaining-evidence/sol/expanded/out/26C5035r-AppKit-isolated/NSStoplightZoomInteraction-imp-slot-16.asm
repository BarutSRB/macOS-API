18b52b530	pacibsp
18b52b534	stp x20,x19,[sp, #-0x20]!
18b52b538	stp x29,x30,[sp, #0x10]
18b52b53c	add x29,sp,#0x10
18b52b540	adrp x8,0x1eb4c9000
18b52b544	ldr x8,[x8, #0x7c0]
18b52b548	ldr x19,[x0, x8#0x0]
18b52b54c	str x2,[x0, x8#0x0]
18b52b550	mov x0,x2
18b52b554	bl 0x190108f20
18b52b558	mov x0,x19
18b52b55c	ldp x29,x30,[sp, #0x10]
18b52b560	ldp x20,x19,[sp], #0x20
18b52b564	autibsp
18b52b568	eor x16,x30,x30, LSL #0x1
18b52b56c	tbz x16,#0x3e,0x18b52b574
18b52b570	brk #0xc471
18b52b574	b 0x190108f10
