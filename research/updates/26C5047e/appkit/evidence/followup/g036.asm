18b2749e0	pacibsp
18b2749e4	stp x20,x19,[sp, #-0x20]!
18b2749e8	stp x29,x30,[sp, #0x10]
18b2749ec	add x29,sp,#0x10
18b2749f0	mov x19,x1
18b2749f4	mov x20,x0
18b2749f8	adrp x0,0x1ed9c4000
18b2749fc	add x0,x0,#0x660
18b274a00	adrp x1,0x18b7f4000
18b274a04	add x1,x1,#0x470
18b274a08	bl 0x18b229eac
18b274a0c	mov x2,x0
18b274a10	mov x8,x0
18b274a14	ldr x16,[x8, #-0x8]!
18b274a18	mov x17,x8
18b274a1c	movk x17,#0x2e3f, LSL #48
18b274a20	autda x16,x17
18b274a24	ldr x8,[x16, #0x28]!
18b274a28	mov x0,x19
18b274a2c	mov x1,x20
18b274a30	movk x16,#0xefda, LSL #48
18b274a34	blraa x8,x16
18b274a38	mov x0,x19
18b274a3c	ldp x29,x30,[sp, #0x10]
18b274a40	ldp x20,x19,[sp], #0x20
18b274a44	retab
