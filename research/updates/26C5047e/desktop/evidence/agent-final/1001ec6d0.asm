1001ec6d0	pacibsp
1001ec6d4	stp d9,d8,[sp, #-0x60]!
1001ec6d8	stp x26,x25,[sp, #0x10]
1001ec6dc	stp x24,x23,[sp, #0x20]
1001ec6e0	stp x22,x21,[sp, #0x30]
1001ec6e4	stp x20,x19,[sp, #0x40]
1001ec6e8	stp x29,x30,[sp, #0x50]
1001ec6ec	add x29,sp,#0x50
1001ec6f0	sub sp,sp,#0x10
1001ec6f4	mov x19,x20
1001ec6f8	mov x24,x0
1001ec6fc	stur q0,[x29, #-0x60]
1001ec700	mov x0,#0x0
1001ec704	bl 0x10049b32c
1001ec708	mov x21,x0
1001ec70c	mov x9,x0
1001ec710	ldr x8,[x9, #-0x8]!
1001ec714	mov x16,x8
1001ec718	mov x17,x9
1001ec71c	movk x17,#0x2e3f, LSL #48
1001ec720	autda x16,x17
1001ec724	mov x17,x16
1001ec728	xpacd x17
1001ec72c	cmp x16,x17
1001ec730	b.eq 0x1001ec738
1001ec734	brk #0xc472
1001ec738	mov x23,x16
1001ec73c	mov x16,x8
1001ec740	mov x17,x9
1001ec744	movk x17,#0x2e3f, LSL #48
1001ec748	autda x16,x17
1001ec74c	ldr x8,[x16, #0x40]
1001ec750	mov x9,x8
1001ec754	adrp x17,0x1005df000
1001ec758	add x17,x17,#0x28
1001ec75c	ldr x16,[x17]
1001ec760	blraa x16,x17
1001ec764	mov x9,sp
1001ec768	add x8,x8,#0xf
1001ec76c	and x8,x8,#-0x10
1001ec770	sub x20,x9,x8
1001ec774	mov sp,x20
1001ec778	adrp x8,0x100610000
1001ec77c	ldr x8,[x8, #0x6c0]
1001ec780	add x25,x19,x8
1001ec784	mov x0,#0x0
1001ec788	bl 0x1001ecc50
1001ec78c	mov x22,x0
1001ec790	mov x0,x25
1001ec794	mov w1,#0x1
1001ec798	mov x2,x22
1001ec79c	bl 0x100013cb0
1001ec7a0	cmp w0,#0x1
1001ec7a4	b.eq 0x1001ec888
1001ec7a8	ldrsw x8,[x22, #0x1c]
1001ec7ac	add x8,x25,x8
1001ec7b0	ldrb w8,[x8, #0x9]
1001ec7b4	sub w8,w8,#0x1
1001ec7b8	cmp w8,#0x1
1001ec7bc	b.hi 0x1001ec888
1001ec7c0	ldrsw x8,[x22, #0x24]
1001ec7c4	add x8,x25,x8
1001ec7c8	ldr x22,[x8]
1001ec7cc	cbz x22,0x1001ec888
1001ec7d0	and w8,w24,#0xff
1001ec7d4	cmp w8,#0x1
1001ec7d8	b.ne 0x1001ec828
1001ec7dc	mov x8,x23
1001ec7e0	ldr x9,[x8, #0x10]!
1001ec7e4	mov x0,x20
1001ec7e8	mov x1,x25
1001ec7ec	mov x2,x21
1001ec7f0	mov x17,x8
1001ec7f4	movk x17,#0xe3ba, LSL #48
1001ec7f8	blraa x9,x17
1001ec7fc	mov x0,x22
1001ec800	bl 0x1004a16ac
1001ec804	bl 0x10049b21c
1001ec808	mov v8.16B,v0.16B
1001ec80c	ldr x8,[x23, #0x8]!
1001ec810	mov x0,x20
1001ec814	mov x1,x21
1001ec818	mov x17,x23
1001ec81c	movk x17,#0x4f8, LSL #48
1001ec820	blraa x8,x17
1001ec824	b 0x1001ec834
1001ec828	mov x0,x22
1001ec82c	bl 0x1004a16ac
1001ec830	movi v8.2D,#0x0
1001ec834	mov v0.16B,v8.16B
1001ec838	mov x20,x22
1001ec83c	bl 0x10010ee68
1001ec840	mov v0.D[0x1],v1.D[0x0]
1001ec844	mov v2.D[0x1],v3.D[0x0]
1001ec848	mov v1.16B,v2.16B
1001ec84c	bl 0x10049a46c
1001ec850	mov v2.16B,v0.16B
1001ec854	mov v3.16B,v1.16B
1001ec858	ldur q0,[x29, #-0x60]
1001ec85c	mov v1.16B,v2.16B
1001ec860	mov v2.16B,v3.16B
1001ec864	bl 0x10049a44c
1001ec868	mov x20,x0
1001ec86c	mov x0,x22
1001ec870	bl 0x1004a168c
1001ec874	tbz w20,#0x0,0x1001ec888
1001ec878	mov x20,x19
1001ec87c	bl 0x1001ec8b0
1001ec880	eor w8,w0,#0x1
1001ec884	b 0x1001ec88c
1001ec888	mov w8,#0x0
1001ec88c	and w0,w8,#0x1
1001ec890	sub sp,x29,#0x50
1001ec894	ldp x29,x30,[sp, #0x50]
1001ec898	ldp x20,x19,[sp, #0x40]
1001ec89c	ldp x22,x21,[sp, #0x30]
1001ec8a0	ldp x24,x23,[sp, #0x20]
1001ec8a4	ldp x26,x25,[sp, #0x10]
1001ec8a8	ldp d9,d8,[sp], #0x60
1001ec8ac	retab
