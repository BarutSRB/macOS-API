18b4f0f5c	pacibsp
18b4f0f60	stp x24,x23,[sp, #-0x40]!
18b4f0f64	stp x22,x21,[sp, #0x10]
18b4f0f68	stp x20,x19,[sp, #0x20]
18b4f0f6c	stp x29,x30,[sp, #0x30]
18b4f0f70	add x29,sp,#0x30
18b4f0f74	adrp x8,0x1eb4c8000
18b4f0f78	ldr x23,[x8, #0x470]
18b4f0f7c	ldr x0,[x20, x23#0x0]
18b4f0f80	cbz x0,0x18b4f1000
18b4f0f84	bl 0x190108f20
18b4f0f88	mov x19,x0
18b4f0f8c	bl 0x190068430
18b4f0f90	mov x29,x29
18b4f0f94	bl 0x190108f50
18b4f0f98	cbz x0,0x18b4f1014
18b4f0f9c	mov x21,x0
18b4f0fa0	mov x2,#0x0
18b4f0fa4	bl 0x1900855a0
18b4f0fa8	mov x29,x29
18b4f0fac	bl 0x190108f50
18b4f0fb0	cbz x0,0x18b4f101c
18b4f0fb4	mov x22,x0
18b4f0fb8	ldr x0,[x20, x23#0x0]
18b4f0fbc	cbz x0,0x18b4f0fc8
18b4f0fc0	mov w2,#0x2
18b4f0fc4	bl 0x19002ea30
18b4f0fc8	bl 0x18b4f09b8
18b4f0fcc	mov x0,x21
18b4f0fd0	mov w2,#0x1
18b4f0fd4	bl 0x190030990
18b4f0fd8	mov x0,x22
18b4f0fdc	mov x2,x20
18b4f0fe0	bl 0x190068bf0
18b4f0fe4	mov x0,x21
18b4f0fe8	mov w2,#0x0
18b4f0fec	bl 0x190030990
18b4f0ff0	mov x0,x19
18b4f0ff4	bl 0x190108f10
18b4f0ff8	mov x0,x21
18b4f0ffc	b 0x18b4f1024
18b4f1000	ldp x29,x30,[sp, #0x30]
18b4f1004	ldp x20,x19,[sp, #0x20]
18b4f1008	ldp x22,x21,[sp, #0x10]
18b4f100c	ldp x24,x23,[sp], #0x40
18b4f1010	retab
18b4f1014	mov x0,x19
18b4f1018	b 0x18b4f102c
18b4f101c	mov x22,x21
18b4f1020	mov x0,x19
18b4f1024	bl 0x190108f10
18b4f1028	mov x0,x22
18b4f102c	ldp x29,x30,[sp, #0x30]
18b4f1030	ldp x20,x19,[sp, #0x20]
18b4f1034	ldp x22,x21,[sp, #0x10]
18b4f1038	ldp x24,x23,[sp], #0x40
18b4f103c	autibsp
18b4f1040	eor x16,x30,x30, LSL #0x1
18b4f1044	tbz x16,#0x3e,0x18b4f104c
18b4f1048	brk #0xc471
18b4f104c	b 0x190108f10
