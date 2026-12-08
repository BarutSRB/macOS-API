18ab58aec	pacibsp
18ab58af0	sub sp,sp,#0x50
18ab58af4	stp d11,d10,[sp, #0x10]
18ab58af8	stp d9,d8,[sp, #0x20]
18ab58afc	stp x20,x19,[sp, #0x30]
18ab58b00	stp x29,x30,[sp, #0x40]
18ab58b04	add x29,sp,#0x40
18ab58b08	mov v8.16B,v3.16B
18ab58b0c	mov v9.16B,v2.16B
18ab58b10	mov x20,x0
18ab58b14	mov x0,x2
18ab58b18	bl 0x190108f20
18ab58b1c	mov x19,x0
18ab58b20	mov x0,x20
18ab58b24	mov v0.16B,v9.16B
18ab58b28	mov v1.16B,v8.16B
18ab58b2c	bl 0x190004610
18ab58b30	adrp x8,0x1e0767000
18ab58b34	ldr x8,[x8, #0x348]
18ab58b38	stp x20,x8,[sp]
18ab58b3c	adrp x8,0x1f58f7000
18ab58b40	add x1,x8,#0x68
18ab58b44	mov x0,sp
18ab58b48	mov x2,x19
18ab58b4c	bl 0x190108ea0
18ab58b50	mov v8.16B,v0.16B
18ab58b54	mov v9.16B,v1.16B
18ab58b58	mov v10.16B,v2.16B
18ab58b5c	mov v11.16B,v3.16B
18ab58b60	mov x0,x19
18ab58b64	bl 0x190108f10
18ab58b68	mov v0.16B,v8.16B
18ab58b6c	mov v1.16B,v9.16B
18ab58b70	mov v2.16B,v10.16B
18ab58b74	mov v3.16B,v11.16B
18ab58b78	ldp x29,x30,[sp, #0x40]
18ab58b7c	ldp x20,x19,[sp, #0x30]
18ab58b80	ldp d9,d8,[sp, #0x20]
18ab58b84	ldp d11,d10,[sp, #0x10]
18ab58b88	add sp,sp,#0x50
18ab58b8c	retab
18ab58b90	b 0x18ab58b94
18ab58b94	mov x20,x0
18ab58b98	mov x0,x19
18ab58b9c	bl 0x190108f10
18ab58ba0	mov x0,x20
18ab58ba4	bl 0x1900f44e0
