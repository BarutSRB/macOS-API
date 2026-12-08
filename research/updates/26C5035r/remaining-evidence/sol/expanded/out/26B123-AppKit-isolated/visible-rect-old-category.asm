18affb4dc	pacibsp
18affb4e0	sub sp,sp,#0x80
18affb4e4	stp d15,d14,[sp, #0x20]
18affb4e8	stp d13,d12,[sp, #0x30]
18affb4ec	stp d11,d10,[sp, #0x40]
18affb4f0	stp d9,d8,[sp, #0x50]
18affb4f4	stp x20,x19,[sp, #0x60]
18affb4f8	stp x29,x30,[sp, #0x70]
18affb4fc	add x29,sp,#0x70
18affb500	mov x19,x0
18affb504	bl 0x190019ad0
18affb508	mov v8.16B,v0.16B
18affb50c	mov v9.16B,v1.16B
18affb510	mov v10.16B,v2.16B
18affb514	mov v11.16B,v3.16B
18affb518	adrp x8,0x1e0171000
18affb51c	ldr x8,[x8, #0x970]
18affb520	ldp d4,d5,[x8]
18affb524	ldp d6,d7,[x8, #0x10]
18affb528	stp d5,d4,[sp, #0x10]
18affb52c	stp d7,d6,[sp]
18affb530	bl 0x190108de0
18affb534	cbz w0,0x18affb550
18affb538	mov x0,x19
18affb53c	bl 0x19008d9b0
18affb540	mov v8.16B,v0.16B
18affb544	mov v9.16B,v1.16B
18affb548	mov v10.16B,v2.16B
18affb54c	mov v11.16B,v3.16B
18affb550	mov x0,x19
18affb554	bl 0x1900455b0
18affb558	mov v4.16B,v0.16B
18affb55c	mov v5.16B,v1.16B
18affb560	mov v6.16B,v2.16B
18affb564	mov v7.16B,v3.16B
18affb568	mov v0.16B,v8.16B
18affb56c	mov v1.16B,v9.16B
18affb570	mov v2.16B,v10.16B
18affb574	mov v3.16B,v11.16B
18affb578	bl 0x190108f40
18affb57c	mov v12.16B,v0.16B
18affb580	mov v13.16B,v1.16B
18affb584	mov v14.16B,v2.16B
18affb588	mov v15.16B,v3.16B
18affb58c	ldp d5,d4,[sp, #0x10]
18affb590	ldp d7,d6,[sp]
18affb594	bl 0x190108de0
18affb598	cmp w0,#0x0
18affb59c	fcsel d2,d10,d14,ne
18affb5a0	fcsel d3,d11,d15,ne
18affb5a4	fcsel d1,d9,d13,ne
18affb5a8	fcsel d0,d8,d12,ne
18affb5ac	ldp x29,x30,[sp, #0x70]
18affb5b0	ldp x20,x19,[sp, #0x60]
18affb5b4	ldp d9,d8,[sp, #0x50]
18affb5b8	ldp d11,d10,[sp, #0x40]
18affb5bc	ldp d13,d12,[sp, #0x30]
18affb5c0	ldp d15,d14,[sp, #0x20]
18affb5c4	add sp,sp,#0x80
18affb5c8	retab
