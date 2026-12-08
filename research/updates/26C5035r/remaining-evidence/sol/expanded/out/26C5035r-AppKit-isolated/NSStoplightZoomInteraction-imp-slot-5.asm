18b52bcf8	pacibsp
18b52bcfc	stp x22,x21,[sp, #-0x30]!
18b52bd00	stp x20,x19,[sp, #0x10]
18b52bd04	stp x29,x30,[sp, #0x20]
18b52bd08	add x29,sp,#0x20
18b52bd0c	mov x19,x3
18b52bd10	mov x20,x0
18b52bd14	mov x0,x2
18b52bd18	bl 0x190108f20
18b52bd1c	mov x21,x0
18b52bd20	mov x0,x19
18b52bd24	bl 0x190108f20
18b52bd28	mov x19,x0
18b52bd2c	mov x0,x20
18b52bd30	bl 0x190108f20
18b52bd34	mov x20,x0
18b52bd38	mov x0,x21
18b52bd3c	mov x1,x19
18b52bd40	bl 0x18b52badc
18b52bd44	mov x22,x0
18b52bd48	mov x0,x21
18b52bd4c	bl 0x190108f10
18b52bd50	mov x0,x19
18b52bd54	bl 0x190108f10
18b52bd58	mov x0,x20
18b52bd5c	bl 0x190108f10
18b52bd60	and w0,w22,#0x1
18b52bd64	ldp x29,x30,[sp, #0x20]
18b52bd68	ldp x20,x19,[sp, #0x10]
18b52bd6c	ldp x22,x21,[sp], #0x30
18b52bd70	retab
