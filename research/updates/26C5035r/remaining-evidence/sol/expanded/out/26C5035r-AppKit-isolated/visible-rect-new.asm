18b0f3670	cbz x0,0x18b0f3768
18b0f3674	pacibsp
18b0f3678	sub sp,sp,#0x80
18b0f367c	stp d15,d14,[sp, #0x20]
18b0f3680	stp d13,d12,[sp, #0x30]
18b0f3684	stp d11,d10,[sp, #0x40]
18b0f3688	stp d9,d8,[sp, #0x50]
18b0f368c	stp x20,x19,[sp, #0x60]
18b0f3690	stp x29,x30,[sp, #0x70]
18b0f3694	add x29,sp,#0x70
18b0f3698	mov x19,x0
18b0f369c	bl 0x190019b90
18b0f36a0	mov v8.16B,v0.16B
18b0f36a4	mov v9.16B,v1.16B
18b0f36a8	mov v10.16B,v2.16B
18b0f36ac	mov v11.16B,v3.16B
18b0f36b0	adrp x8,0x1e0171000
18b0f36b4	ldr x8,[x8, #0x970]
18b0f36b8	ldp d4,d5,[x8]
18b0f36bc	ldp d6,d7,[x8, #0x10]
18b0f36c0	stp d5,d4,[sp, #0x10]
18b0f36c4	stp d7,d6,[sp]
18b0f36c8	bl 0x190104e10
18b0f36cc	cbz w0,0x18b0f36e8
18b0f36d0	mov x0,x19
18b0f36d4	bl 0x19008ddc0
18b0f36d8	mov v8.16B,v0.16B
18b0f36dc	mov v9.16B,v1.16B
18b0f36e0	mov v10.16B,v2.16B
18b0f36e4	mov v11.16B,v3.16B
18b0f36e8	mov x0,x19
18b0f36ec	bl 0x1900457e0
18b0f36f0	mov v4.16B,v0.16B
18b0f36f4	mov v5.16B,v1.16B
18b0f36f8	mov v6.16B,v2.16B
18b0f36fc	mov v7.16B,v3.16B
18b0f3700	mov v0.16B,v8.16B
18b0f3704	mov v1.16B,v9.16B
18b0f3708	mov v2.16B,v10.16B
18b0f370c	mov v3.16B,v11.16B
18b0f3710	bl 0x190104f70
18b0f3714	mov v12.16B,v0.16B
18b0f3718	mov v13.16B,v1.16B
18b0f371c	mov v14.16B,v2.16B
18b0f3720	mov v15.16B,v3.16B
18b0f3724	ldp d5,d4,[sp, #0x10]
18b0f3728	ldp d7,d6,[sp]
18b0f372c	bl 0x190104e10
18b0f3730	cmp w0,#0x0
18b0f3734	fcsel d1,d9,d13,ne
18b0f3738	fcsel d2,d10,d14,ne
18b0f373c	fcsel d3,d11,d15,ne
18b0f3740	fcsel d0,d8,d12,ne
18b0f3744	ldp x29,x30,[sp, #0x70]
18b0f3748	ldp x20,x19,[sp, #0x60]
18b0f374c	ldp d9,d8,[sp, #0x50]
18b0f3750	ldp d11,d10,[sp, #0x40]
18b0f3754	ldp d13,d12,[sp, #0x30]
18b0f3758	ldp d15,d14,[sp, #0x20]
18b0f375c	add sp,sp,#0x80
18b0f3760	autibsp
18b0f3764	ret
18b0f3768	movi v1.2D,#0x0
18b0f376c	movi v2.2D,#0x0
18b0f3770	movi v3.2D,#0x0
18b0f3774	movi v0.2D,#0x0
18b0f3778	ret
