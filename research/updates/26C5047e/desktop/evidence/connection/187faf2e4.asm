187faf2e4	pacibsp
187faf2e8	stp x22,x21,[sp, #-0x30]!
187faf2ec	stp x20,x19,[sp, #0x10]
187faf2f0	stp x29,x30,[sp, #0x20]
187faf2f4	add x29,sp,#0x20
187faf2f8	mov x20,x0
187faf2fc	add x0,x0,#0x20
187faf300	bl 0x18806ea20
187faf304	mov x19,x0
187faf308	add x0,x20,#0x28
187faf30c	bl 0x18806ea20
187faf310	mov x20,x0
187faf314	bl 0x187fb229c
187faf318	bl 0x18806e980
187faf31c	mov x21,x0
187faf320	mov w1,#0x10
187faf324	bl 0x1880770b0
187faf328	cbnz w0,0x187faf360
187faf32c	mov x0,x21
187faf330	bl 0x18806ead0
187faf334	mov x0,x19
187faf338	mov x2,x20
187faf33c	bl 0x1880645c0
187faf340	mov x0,x20
187faf344	bl 0x18806ead0
187faf348	mov x0,x19
187faf34c	bl 0x18806ead0
187faf350	ldp x29,x30,[sp, #0x20]
187faf354	ldp x20,x19,[sp, #0x10]
187faf358	ldp x22,x21,[sp], #0x30
187faf35c	retab
187faf360	mov x0,x20
187faf364	mov x1,x21
187faf368	bl 0x187fbffe4
187faf36c	b 0x187faf32c
