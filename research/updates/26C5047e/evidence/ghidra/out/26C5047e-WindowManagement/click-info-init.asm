187fb2048	pacibsp
187fb204c	sub sp,sp,#0x50
187fb2050	stp d9,d8,[sp, #0x10]
187fb2054	stp x22,x21,[sp, #0x20]
187fb2058	stp x20,x19,[sp, #0x30]
187fb205c	stp x29,x30,[sp, #0x40]
187fb2060	add x29,sp,#0x40
187fb2064	mov x19,x3
187fb2068	mov v8.16B,v1.16B
187fb206c	mov v9.16B,v0.16B
187fb2070	mov x21,x0
187fb2074	mov x0,x2
187fb2078	bl 0x18806eae0
187fb207c	mov x20,x0
187fb2080	adrp x8,0x1e0715000
187fb2084	ldr x8,[x8, #0xfc8]
187fb2088	stp x21,x8,[sp]
187fb208c	adrp x8,0x1f48fe000
187fb2090	add x1,x8,#0x6f0
187fb2094	mov x0,sp
187fb2098	bl 0x18806ea60
187fb209c	mov x21,x0
187fb20a0	cbz x0,0x187fb20c4
187fb20a4	mov x0,x20
187fb20a8	bl 0x188009480
187fb20ac	ldr x8,[x21, #0x10]
187fb20b0	str x0,[x21, #0x10]
187fb20b4	mov x0,x8
187fb20b8	bl 0x18806ead0
187fb20bc	stp d9,d8,[x21, #0x18]
187fb20c0	strb w19,[x21, #0x8]
187fb20c4	mov x0,x20
187fb20c8	bl 0x18806ead0
187fb20cc	mov x0,x21
187fb20d0	ldp x29,x30,[sp, #0x40]
187fb20d4	ldp x20,x19,[sp, #0x30]
187fb20d8	ldp x22,x21,[sp, #0x20]
187fb20dc	ldp d9,d8,[sp, #0x10]
187fb20e0	add sp,sp,#0x50
187fb20e4	retab
