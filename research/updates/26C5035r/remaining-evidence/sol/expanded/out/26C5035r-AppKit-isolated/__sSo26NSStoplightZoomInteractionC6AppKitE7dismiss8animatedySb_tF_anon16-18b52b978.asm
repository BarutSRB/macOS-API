18b52b978	pacibsp
18b52b97c	sub sp,sp,#0x70
18b52b980	stp x22,x21,[sp, #0x40]
18b52b984	stp x20,x19,[sp, #0x50]
18b52b988	stp x29,x30,[sp, #0x60]
18b52b98c	add x29,sp,#0x60
18b52b990	mov x19,x0
18b52b994	bl 0x190085b30
18b52b998	cbz x0,0x18b52ba64
18b52b99c	bl 0x18b52afd8
18b52b9a0	str x0,[sp, #0x38]
18b52b9a4	str x20,[sp, #0x20]
18b52b9a8	adrp x21,0x1eb4ca000
18b52b9ac	add x21,x21,#0x3e9
18b52b9b0	add x1,sp,#0x8
18b52b9b4	mov x0,x21
18b52b9b8	mov w2,#0x20
18b52b9bc	mov x3,#0x0
18b52b9c0	bl 0x1901095e0
18b52b9c4	mov x0,x20
18b52b9c8	bl 0x190108f20
18b52b9cc	mov x20,x0
18b52b9d0	adrp x2,0x1eb4c9000
18b52b9d4	add x2,x2,#0x8c0
18b52b9d8	adrp x3,0x18b7fd000
18b52b9dc	add x3,x3,#0x660
18b52b9e0	adrp x4,0x1eb4ca000
18b52b9e4	add x4,x4,#0x3f0
18b52b9e8	adrp x5,0x18b7f5000
18b52b9ec	add x5,x5,#0xd90
18b52b9f0	add x0,sp,#0x20
18b52b9f4	mov x1,x21
18b52b9f8	bl 0x18b52a8e4
18b52b9fc	mov x22,x0
18b52ba00	add x0,sp,#0x8
18b52ba04	bl 0x190109830
18b52ba08	add x0,sp,#0x20
18b52ba0c	bl 0x18b224828
18b52ba10	cbz x22,0x18b52ba64
18b52ba14	mov x0,x22
18b52ba18	bl 0x19008eb40
18b52ba1c	mov x29,x29
18b52ba20	bl 0x190108f50
18b52ba24	mov x21,x0
18b52ba28	mov x0,x22
18b52ba2c	bl 0x190108f10
18b52ba30	cbz x21,0x18b52ba64
18b52ba34	mov x0,x20
18b52ba38	bl 0x190085f40
18b52ba3c	mov x29,x29
18b52ba40	bl 0x190108f50
18b52ba44	mov x20,x0
18b52ba48	mov x0,x19
18b52ba4c	mov x1,x21
18b52ba50	bl 0x18b4ea4dc
18b52ba54	mov x0,x21
18b52ba58	bl 0x190108f10
18b52ba5c	mov x0,x20
18b52ba60	bl 0x190108f10
18b52ba64	ldp x29,x30,[sp, #0x60]
18b52ba68	ldp x20,x19,[sp, #0x50]
18b52ba6c	ldp x22,x21,[sp, #0x40]
18b52ba70	add sp,sp,#0x70
18b52ba74	retab
