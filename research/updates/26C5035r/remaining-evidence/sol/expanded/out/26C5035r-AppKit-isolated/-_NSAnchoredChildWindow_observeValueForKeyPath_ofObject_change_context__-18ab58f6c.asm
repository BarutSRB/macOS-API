18ab58f6c	pacibsp
18ab58f70	sub sp,sp,#0x50
18ab58f74	stp x24,x23,[sp, #0x10]
18ab58f78	stp x22,x21,[sp, #0x20]
18ab58f7c	stp x20,x19,[sp, #0x30]
18ab58f80	stp x29,x30,[sp, #0x40]
18ab58f84	add x29,sp,#0x40
18ab58f88	mov x22,x5
18ab58f8c	mov x21,x4
18ab58f90	mov x20,x3
18ab58f94	mov x23,x0
18ab58f98	mov x0,x2
18ab58f9c	bl 0x190108f20
18ab58fa0	mov x19,x0
18ab58fa4	mov x0,x20
18ab58fa8	bl 0x190108f20
18ab58fac	mov x20,x0
18ab58fb0	mov x0,x21
18ab58fb4	bl 0x190108f20
18ab58fb8	mov x21,x0
18ab58fbc	adrp x2,0x1e2846000
18ab58fc0	add x2,x2,#0x360
18ab58fc4	mov x0,x19
18ab58fc8	bl 0x19005ece0
18ab58fcc	cbz w0,0x18ab58fdc
18ab58fd0	mov x0,x23
18ab58fd4	bl 0x19000f990
18ab58fd8	b 0x18ab59008
18ab58fdc	adrp x8,0x1e0767000
18ab58fe0	ldr x8,[x8, #0x348]
18ab58fe4	stp x23,x8,[sp]
18ab58fe8	adrp x8,0x1f5512000
18ab58fec	add x1,x8,#0x4b0
18ab58ff0	mov x0,sp
18ab58ff4	mov x2,x19
18ab58ff8	mov x3,x20
18ab58ffc	mov x4,x21
18ab59000	mov x5,x22
18ab59004	bl 0x190108ea0
18ab59008	mov x0,x21
18ab5900c	bl 0x190108f10
18ab59010	mov x0,x20
18ab59014	bl 0x190108f10
18ab59018	mov x0,x19
18ab5901c	bl 0x190108f10
18ab59020	ldp x29,x30,[sp, #0x40]
18ab59024	ldp x20,x19,[sp, #0x30]
18ab59028	ldp x22,x21,[sp, #0x20]
18ab5902c	ldp x24,x23,[sp, #0x10]
18ab59030	add sp,sp,#0x50
18ab59034	retab
18ab59038	b 0x18ab5903c
18ab5903c	mov x22,x0
18ab59040	mov x0,x21
18ab59044	bl 0x190108f10
18ab59048	mov x0,x20
18ab5904c	bl 0x190108f10
18ab59050	mov x0,x19
18ab59054	bl 0x190108f10
18ab59058	mov x0,x22
18ab5905c	bl 0x1900f44e0
