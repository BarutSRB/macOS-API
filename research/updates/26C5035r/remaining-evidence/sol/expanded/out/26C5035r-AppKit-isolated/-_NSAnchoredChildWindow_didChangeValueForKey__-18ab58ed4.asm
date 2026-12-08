18ab58ed4	pacibsp
18ab58ed8	sub sp,sp,#0x30
18ab58edc	stp x20,x19,[sp, #0x10]
18ab58ee0	stp x29,x30,[sp, #0x20]
18ab58ee4	add x29,sp,#0x20
18ab58ee8	mov x20,x0
18ab58eec	mov x0,x2
18ab58ef0	bl 0x190108f20
18ab58ef4	mov x19,x0
18ab58ef8	adrp x2,0x1e2846000
18ab58efc	add x2,x2,#0x360
18ab58f00	bl 0x19005ece0
18ab58f04	cbz w0,0x18ab58f1c
18ab58f08	mov x0,x20
18ab58f0c	bl 0x1900605a0
18ab58f10	tbnz w0,#0x0,0x18ab58f1c
18ab58f14	mov x0,x20
18ab58f18	bl 0x19000f990
18ab58f1c	adrp x8,0x1e0767000
18ab58f20	ldr x8,[x8, #0x348]
18ab58f24	stp x20,x8,[sp]
18ab58f28	adrp x8,0x1f4a1f000
18ab58f2c	add x1,x8,#0xcb0
18ab58f30	mov x0,sp
18ab58f34	mov x2,x19
18ab58f38	bl 0x190108ea0
18ab58f3c	mov x0,x19
18ab58f40	bl 0x190108f10
18ab58f44	ldp x29,x30,[sp, #0x20]
18ab58f48	ldp x20,x19,[sp, #0x10]
18ab58f4c	add sp,sp,#0x30
18ab58f50	retab
18ab58f54	b 0x18ab58f58
18ab58f58	mov x20,x0
18ab58f5c	mov x0,x19
18ab58f60	bl 0x190108f10
18ab58f64	mov x0,x20
18ab58f68	bl 0x1900f44e0
