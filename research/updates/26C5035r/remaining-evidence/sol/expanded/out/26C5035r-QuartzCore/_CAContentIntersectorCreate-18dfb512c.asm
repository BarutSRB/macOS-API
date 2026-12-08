18dfb512c	pacibsp
18dfb5130	stp x29,x30,[sp, #-0x10]!
18dfb5134	mov x29,sp
18dfb5138	mov x1,#0x23a9
18dfb513c	movk x1,#0x9600, LSL #16
18dfb5140	movk x1,#0xc40, LSL #32
18dfb5144	movk x1,#0x2, LSL #48
18dfb5148	mov w0,#0x18
18dfb514c	bl 0x19011a840
18dfb5150	stp xzr,xzr,[x0, #0x8]
18dfb5154	str xzr,[x0]
18dfb5158	ldp x29,x30,[sp], #0x10
18dfb515c	retab
