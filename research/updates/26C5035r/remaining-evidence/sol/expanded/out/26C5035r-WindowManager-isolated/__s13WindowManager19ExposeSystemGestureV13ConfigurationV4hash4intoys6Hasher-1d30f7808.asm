1d30f7808	pacibsp
1d30f780c	stp d9,d8,[sp, #-0x40]!
1d30f7810	stp x22,x21,[sp, #0x10]
1d30f7814	stp x20,x19,[sp, #0x20]
1d30f7818	stp x29,x30,[sp, #0x30]
1d30f781c	add x29,sp,#0x30
1d30f7820	mov x19,x20
1d30f7824	mov x20,x0
1d30f7828	ldrb w0,[x19]
1d30f782c	bl 0x1d80ebc40
1d30f7830	ldrb w0,[x19, #0x1]
1d30f7834	bl 0x1d80ebc40
1d30f7838	ldrb w8,[x19, #0x10]
1d30f783c	cmp w8,#0x1
1d30f7840	b.ne 0x1d30f7850
1d30f7844	mov w0,#0x0
1d30f7848	bl 0x1d80ebc50
1d30f784c	b 0x1d30f7864
1d30f7850	ldr x21,[x19, #0x8]
1d30f7854	mov w0,#0x1
1d30f7858	bl 0x1d80ebc50
1d30f785c	mov x0,x21
1d30f7860	bl 0x1d80ebc40
1d30f7864	ldrb w8,[x19, #0x28]
1d30f7868	cmp w8,#0x1
1d30f786c	b.ne 0x1d30f788c
1d30f7870	mov w0,#0x0
1d30f7874	bl 0x1d80ebc50
1d30f7878	ldp x29,x30,[sp, #0x30]
1d30f787c	ldp x20,x19,[sp, #0x20]
1d30f7880	ldp x22,x21,[sp, #0x10]
1d30f7884	ldp d9,d8,[sp], #0x40
1d30f7888	retab
1d30f788c	ldp d9,d8,[x19, #0x18]
1d30f7890	mov w0,#0x1
1d30f7894	bl 0x1d80ebc50
1d30f7898	mov x0,x20
1d30f789c	mov v0.16B,v9.16B
1d30f78a0	bl 0x1d80f6a40
1d30f78a4	mov x0,x20
1d30f78a8	mov v0.16B,v8.16B
1d30f78ac	ldp x29,x30,[sp, #0x30]
1d30f78b0	ldp x20,x19,[sp, #0x20]
1d30f78b4	ldp x22,x21,[sp, #0x10]
1d30f78b8	ldp d9,d8,[sp], #0x40
1d30f78bc	autibsp
1d30f78c0	eor x16,x30,x30, LSL #0x1
1d30f78c4	tbz x16,#0x3e,0x1d30f78cc
1d30f78c8	brk #0xc471
1d30f78cc	b 0x1d80f6a40
