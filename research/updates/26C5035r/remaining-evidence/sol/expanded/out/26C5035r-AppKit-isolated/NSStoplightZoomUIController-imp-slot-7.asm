18b4e9dec	pacibsp
18b4e9df0	stp x22,x21,[sp, #-0x30]!
18b4e9df4	stp x20,x19,[sp, #0x10]
18b4e9df8	stp x29,x30,[sp, #0x20]
18b4e9dfc	add x29,sp,#0x20
18b4e9e00	mov x19,x0
18b4e9e04	mov x0,x2
18b4e9e08	bl 0x190108f20
18b4e9e0c	mov x21,x0
18b4e9e10	mov x0,x19
18b4e9e14	bl 0x190108f20
18b4e9e18	mov x20,x0
18b4e9e1c	mov x0,x21
18b4e9e20	mov x1,#0x0
18b4e9e24	bl 0x18b4e9e54
18b4e9e28	mov x0,x21
18b4e9e2c	bl 0x190108f10
18b4e9e30	mov x0,x20
18b4e9e34	ldp x29,x30,[sp, #0x20]
18b4e9e38	ldp x20,x19,[sp, #0x10]
18b4e9e3c	ldp x22,x21,[sp], #0x30
18b4e9e40	autibsp
18b4e9e44	eor x16,x30,x30, LSL #0x1
18b4e9e48	tbz x16,#0x3e,0x18b4e9e50
18b4e9e4c	brk #0xc471
18b4e9e50	b 0x190108f10
