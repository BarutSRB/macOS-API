18b52b490	pacibsp
18b52b494	stp d11,d10,[sp, #-0x50]!
18b52b498	stp d9,d8,[sp, #0x10]
18b52b49c	stp x22,x21,[sp, #0x20]
18b52b4a0	stp x20,x19,[sp, #0x30]
18b52b4a4	stp x29,x30,[sp, #0x40]
18b52b4a8	add x29,sp,#0x40
18b52b4ac	mov x19,x3
18b52b4b0	mov x20,x0
18b52b4b4	mov x0,x2
18b52b4b8	bl 0x190108f20
18b52b4bc	mov x21,x0
18b52b4c0	mov x0,x20
18b52b4c4	bl 0x190108f20
18b52b4c8	mov x20,x0
18b52b4cc	mov x0,x21
18b52b4d0	mov x17,#0x8254
18b52b4d4	blraa x19,x17
18b52b4d8	mov v8.16B,v0.16B
18b52b4dc	mov v9.16B,v1.16B
18b52b4e0	mov v10.16B,v2.16B
18b52b4e4	mov v11.16B,v3.16B
18b52b4e8	mov x0,x21
18b52b4ec	bl 0x190108f10
18b52b4f0	mov x0,x20
18b52b4f4	bl 0x190108f10
18b52b4f8	mov v0.16B,v8.16B
18b52b4fc	mov v1.16B,v9.16B
18b52b500	mov v2.16B,v10.16B
18b52b504	mov v3.16B,v11.16B
18b52b508	ldp x29,x30,[sp, #0x40]
18b52b50c	ldp x20,x19,[sp, #0x30]
18b52b510	ldp x22,x21,[sp, #0x20]
18b52b514	ldp d9,d8,[sp, #0x10]
18b52b518	ldp d11,d10,[sp], #0x50
18b52b51c	retab
