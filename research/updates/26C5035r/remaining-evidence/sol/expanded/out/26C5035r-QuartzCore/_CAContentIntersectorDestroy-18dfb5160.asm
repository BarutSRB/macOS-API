18dfb5160	cbz x0,0x18dfb51b8
18dfb5164	pacibsp
18dfb5168	stp x20,x19,[sp, #-0x20]!
18dfb516c	stp x29,x30,[sp, #0x10]
18dfb5170	add x29,sp,#0x10
18dfb5174	mov x19,x0
18dfb5178	ldr x0,[x0]
18dfb517c	cbz x0,0x18dfb5188
18dfb5180	str x0,[x19, #0x8]
18dfb5184	bl 0x19011a810
18dfb5188	mov x1,#0x23a9
18dfb518c	movk x1,#0x9600, LSL #16
18dfb5190	movk x1,#0xc40, LSL #32
18dfb5194	movk x1,#0x2, LSL #48
18dfb5198	mov x0,x19
18dfb519c	ldp x29,x30,[sp, #0x10]
18dfb51a0	ldp x20,x19,[sp], #0x20
18dfb51a4	autibsp
18dfb51a8	eor x16,x30,x30, LSL #0x1
18dfb51ac	tbz x16,#0x3e,0x18dfb51b4
18dfb51b0	brk #0xc471
18dfb51b4	b 0x19011a820
18dfb51b8	ret
