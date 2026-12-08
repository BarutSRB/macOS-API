187faf538	pacibsp
187faf53c	stp x22,x21,[sp, #-0x30]!
187faf540	stp x20,x19,[sp, #0x10]
187faf544	stp x29,x30,[sp, #0x20]
187faf548	add x29,sp,#0x20
187faf54c	mov x20,x0
187faf550	add x0,x0,#0x20
187faf554	bl 0x18806ea20
187faf558	mov x19,x0
187faf55c	add x0,x20,#0x28
187faf560	bl 0x18806ea20
187faf564	mov x20,x0
187faf568	bl 0x187fb229c
187faf56c	bl 0x18806e980
187faf570	mov x21,x0
187faf574	mov w1,#0x10
187faf578	bl 0x1880770b0
187faf57c	cbnz w0,0x187faf5b4
187faf580	mov x0,x21
187faf584	bl 0x18806ead0
187faf588	mov x0,x19
187faf58c	mov x2,x20
187faf590	bl 0x1880645d0
187faf594	mov x0,x20
187faf598	bl 0x18806ead0
187faf59c	mov x0,x19
187faf5a0	bl 0x18806ead0
187faf5a4	ldp x29,x30,[sp, #0x20]
187faf5a8	ldp x20,x19,[sp, #0x10]
187faf5ac	ldp x22,x21,[sp], #0x30
187faf5b0	retab
187faf5b4	mov x0,x20
187faf5b8	mov x1,x21
187faf5bc	bl 0x187fc0018
187faf5c0	b 0x187faf580
