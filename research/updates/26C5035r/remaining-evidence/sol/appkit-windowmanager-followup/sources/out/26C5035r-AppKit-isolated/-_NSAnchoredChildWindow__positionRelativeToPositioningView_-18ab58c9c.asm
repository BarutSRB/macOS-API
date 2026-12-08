18ab58c9c	pacibsp
18ab58ca0	stp x20,x19,[sp, #-0x20]!
18ab58ca4	stp x29,x30,[sp, #0x10]
18ab58ca8	add x29,sp,#0x10
18ab58cac	mov x19,x0
18ab58cb0	bl 0x190054710
18ab58cb4	mov v0.16B,v2.16B
18ab58cb8	mov v1.16B,v3.16B
18ab58cbc	mov x0,x19
18ab58cc0	bl 0x190004610
18ab58cc4	mov x0,x19
18ab58cc8	mov w2,#0x1
18ab58ccc	ldp x29,x30,[sp, #0x10]
18ab58cd0	ldp x20,x19,[sp], #0x20
18ab58cd4	autibsp
18ab58cd8	eor x16,x30,x30, LSL #0x1
18ab58cdc	tbz x16,#0x3e,0x18ab58ce4
18ab58ce0	brk #0xc471
18ab58ce4	b 0x190077ef0
