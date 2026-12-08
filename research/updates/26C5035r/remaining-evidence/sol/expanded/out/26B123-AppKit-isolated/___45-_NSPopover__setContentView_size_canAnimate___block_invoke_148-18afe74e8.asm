18afe74e8	pacibsp
18afe74ec	stp x22,x21,[sp, #-0x30]!
18afe74f0	stp x20,x19,[sp, #0x10]
18afe74f4	stp x29,x30,[sp, #0x20]
18afe74f8	add x29,sp,#0x20
18afe74fc	mov x19,x0
18afe7500	ldr x20,[x0, #0x20]
18afe7504	mov x0,x20
18afe7508	bl 0x1900455b0
18afe750c	mov x0,x20
18afe7510	mov w1,#0x0
18afe7514	bl 0x18afe75cc
18afe7518	mov x20,x0
18afe751c	ldr x0,[x19, #0x28]
18afe7520	mov x2,#0x0
18afe7524	bl 0x190075590
18afe7528	ldr x0,[x19, #0x28]
18afe752c	ldp d0,d1,[x19, #0x38]
18afe7530	ldp d2,d3,[x19, #0x48]
18afe7534	mov w2,#0x0
18afe7538	bl 0x190077bb0
18afe753c	ldp x0,x2,[x19, #0x28]
18afe7540	bl 0x190075590
18afe7544	ldr x21,[x19, #0x30]
18afe7548	mov x0,x21
18afe754c	bl 0x1900455b0
18afe7550	mov x0,x21
18afe7554	mov w1,#0x0
18afe7558	bl 0x18afe75cc
18afe755c	mov x21,x0
18afe7560	ldr x0,[x19, #0x28]
18afe7564	mov x2,#0x0
18afe7568	bl 0x190075590
18afe756c	ldr x0,[x19, #0x28]
18afe7570	ldp d0,d1,[x19, #0x58]
18afe7574	ldp d2,d3,[x19, #0x68]
18afe7578	mov w2,#0x0
18afe757c	bl 0x190077bb0
18afe7580	adrp x8,0x1eeb48000
18afe7584	add x0,x8,#0x460
18afe7588	bl 0x19010cc80
18afe758c	mov x2,x20
18afe7590	mov x3,x21
18afe7594	bl 0x19005ad20
18afe7598	mov x20,x0
18afe759c	ldr x0,[x19, #0x28]
18afe75a0	mov x2,x20
18afe75a4	bl 0x190075590
18afe75a8	mov x0,x20
18afe75ac	ldp x29,x30,[sp, #0x20]
18afe75b0	ldp x20,x19,[sp, #0x10]
18afe75b4	ldp x22,x21,[sp], #0x30
18afe75b8	autibsp
18afe75bc	eor x16,x30,x30, LSL #0x1
18afe75c0	tbz x16,#0x3e,0x18afe75c8
18afe75c4	brk #0xc471
18afe75c8	b 0x19010ced0
