18b273374	pacibsp
18b273378	stp x20,x19,[sp, #-0x20]!
18b27337c	stp x29,x30,[sp, #0x10]
18b273380	add x29,sp,#0x10
18b273384	mov x19,x1
18b273388	mov x20,x0
18b27338c	mov x0,#0x0
18b273390	bl 0x18b5a9f80
18b273394	mov x2,x0
18b273398	mov x8,x0
18b27339c	ldr x16,[x8, #-0x8]!
18b2733a0	mov x17,x8
18b2733a4	movk x17,#0x2e3f, LSL #48
18b2733a8	autda x16,x17
18b2733ac	ldr x8,[x16, #0x20]!
18b2733b0	mov x0,x19
18b2733b4	mov x1,x20
18b2733b8	movk x16,#0x48d8, LSL #48
18b2733bc	blraa x8,x16
18b2733c0	mov x0,x19
18b2733c4	ldp x29,x30,[sp, #0x10]
18b2733c8	ldp x20,x19,[sp], #0x20
18b2733cc	retab
