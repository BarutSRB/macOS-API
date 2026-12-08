18b607488	pacibsp
18b60748c	stp x29,x30,[sp, #-0x10]!
18b607490	mov x29,sp
18b607494	ldr x0,[x20, #0x10]
18b607498	mov x8,x0
18b60749c	ldr x9,[x8, #0x10]!
18b6074a0	blraa x9,x8
18b6074a4	mov x29,x29
18b6074a8	ldp x29,x30,[sp], #0x10
18b6074ac	autibsp
18b6074b0	eor x16,x30,x30, LSL #0x1
18b6074b4	tbz x16,#0x3e,0x18b6074bc
18b6074b8	brk #0xc471
18b6074bc	b 0x190108ff0
