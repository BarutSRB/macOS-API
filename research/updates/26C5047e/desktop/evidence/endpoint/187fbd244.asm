187fbd244	pacibsp
187fbd248	stp x22,x21,[sp, #-0x30]!
187fbd24c	stp x20,x19,[sp, #0x10]
187fbd250	stp x29,x30,[sp, #0x20]
187fbd254	add x29,sp,#0x20
187fbd258	adrp x8,0x1e01ae000
187fbd25c	ldr x19,[x8, #0xd28]
187fbd260	bl 0x1880646e0
187fbd264	bl 0x18806e980
187fbd268	mov x20,x0
187fbd26c	mov x0,x19
187fbd270	mov x2,x20
187fbd274	bl 0x18801a050
187fbd278	bl 0x18806e980
187fbd27c	mov x19,x0
187fbd280	mov x0,x20
187fbd284	bl 0x18806ead0
187fbd288	adrp x21,0x1e01ad000
187fbd28c	ldr x0,[x21, #0xf68]
187fbd290	adrp x8,0x1e0715000
187fbd294	ldr x2,[x8, #0xf68]
187fbd298	bl 0x18801b210
187fbd29c	bl 0x18806e980
187fbd2a0	mov x20,x0
187fbd2a4	mov x0,x19
187fbd2a8	mov x2,x20
187fbd2ac	bl 0x18801ccc0
187fbd2b0	mov x0,x20
187fbd2b4	bl 0x18806ead0
187fbd2b8	ldr x0,[x21, #0xf68]
187fbd2bc	adrp x8,0x1e0715000
187fbd2c0	ldr x2,[x8, #0xf70]
187fbd2c4	bl 0x18801b210
187fbd2c8	bl 0x18806e980
187fbd2cc	mov x20,x0
187fbd2d0	mov x0,x19
187fbd2d4	mov x2,x20
187fbd2d8	bl 0x18801bdc0
187fbd2dc	mov x0,x20
187fbd2e0	bl 0x18806ead0
187fbd2e4	mov x0,x19
187fbd2e8	bl 0x188009480
187fbd2ec	mov x20,x0
187fbd2f0	mov x0,x19
187fbd2f4	bl 0x18806ead0
187fbd2f8	mov x0,x20
187fbd2fc	ldp x29,x30,[sp, #0x20]
187fbd300	ldp x20,x19,[sp, #0x10]
187fbd304	ldp x22,x21,[sp], #0x30
187fbd308	autibsp
187fbd30c	eor x16,x30,x30, LSL #0x1
187fbd310	tbz x16,#0x3e,0x187fbd318
187fbd314	brk #0xc471
187fbd318	b 0x18806e970
