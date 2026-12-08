18a8a788c	pacibsp
18a8a7890	sub sp,sp,#0x30
18a8a7894	stp x20,x19,[sp, #0x10]
18a8a7898	stp x29,x30,[sp, #0x20]
18a8a789c	add x29,sp,#0x20
18a8a78a0	adrp x8,0x1f5a2d000
18a8a78a4	add x3,x8,#0xa5
18a8a78a8	adrp x8,0x1e0766000
18a8a78ac	ldr x8,[x8, #0x338]
18a8a78b0	stp x0,x8,[sp]
18a8a78b4	adrp x8,0x1f58bd000
18a8a78b8	add x1,x8,#0x338
18a8a78bc	mov x19,#0x0
18a8a78c0	adrp x2,0x1e2862000
18a8a78c4	add x2,x2,#0x20
18a8a78c8	adrp x4,0x1e2842000
18a8a78cc	add x4,x4,#0x7e0
18a8a78d0	mov x0,sp
18a8a78d4	bl 0x190108ea0
18a8a78d8	mov x20,x0
18a8a78dc	cbz x0,0x18a8a78f0
18a8a78e0	mov x19,x20
18a8a78e4	mov x0,x20
18a8a78e8	mov x2,x20
18a8a78ec	bl 0x19007fb00
18a8a78f0	mov x0,x20
18a8a78f4	ldp x29,x30,[sp, #0x20]
18a8a78f8	ldp x20,x19,[sp, #0x10]
18a8a78fc	add sp,sp,#0x30
18a8a7900	retab
18a8a7904	mov x20,x0
18a8a7908	mov x0,x19
18a8a790c	bl 0x190108f10
18a8a7910	mov x0,x20
18a8a7914	bl 0x1900f44e0
