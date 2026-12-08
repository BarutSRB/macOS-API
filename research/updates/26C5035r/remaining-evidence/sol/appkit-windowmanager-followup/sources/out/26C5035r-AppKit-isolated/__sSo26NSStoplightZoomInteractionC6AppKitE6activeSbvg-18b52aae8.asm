18b52aae8	pacibsp
18b52aaec	stp x22,x21,[sp, #-0x30]!
18b52aaf0	stp x20,x19,[sp, #0x10]
18b52aaf4	stp x29,x30,[sp, #0x20]
18b52aaf8	add x29,sp,#0x20
18b52aafc	mov x0,x20
18b52ab00	bl 0x1900347f0
18b52ab04	mov x29,x29
18b52ab08	bl 0x190108f50
18b52ab0c	cbz x0,0x18b52ab48
18b52ab10	adrp x8,0x1eb4c8000
18b52ab14	ldr x8,[x8, #0x470]
18b52ab18	ldr x8,[x0, x8#0x0]
18b52ab1c	cbz x8,0x18b52ab50
18b52ab20	mov x21,x0
18b52ab24	mov x0,x8
18b52ab28	bl 0x190108f20
18b52ab2c	mov x20,x0
18b52ab30	bl 0x1900605a0
18b52ab34	mov x19,x0
18b52ab38	mov x0,x20
18b52ab3c	bl 0x190108f10
18b52ab40	mov x0,x21
18b52ab44	b 0x18b52ab54
18b52ab48	mov w19,#0x0
18b52ab4c	b 0x18b52ab58
18b52ab50	mov w19,#0x0
18b52ab54	bl 0x190108f10
18b52ab58	mov x0,x19
18b52ab5c	ldp x29,x30,[sp, #0x20]
18b52ab60	ldp x20,x19,[sp, #0x10]
18b52ab64	ldp x22,x21,[sp], #0x30
18b52ab68	retab
