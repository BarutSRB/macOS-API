187fc004c	pacibsp
187fc0050	sub sp,sp,#0x20
187fc0054	stp x29,x30,[sp, #0x10]
187fc0058	add x29,sp,#0x10
187fc005c	mov x1,x0
187fc0060	strh wzr,[sp]
187fc0064	adrp x0,0x187faa000
187fc0068	add x0,x0,#0x0
187fc006c	adrp x3,0x187fc4000
187fc0070	add x3,x3,#0x6bb
187fc0074	mov x4,sp
187fc0078	mov w2,#0x10
187fc007c	mov w5,#0x2
187fc0080	bl 0x188075f50
187fc0084	ldp x29,x30,[sp, #0x10]
187fc0088	add sp,sp,#0x20
187fc008c	retab
