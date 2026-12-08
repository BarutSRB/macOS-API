18ab58bac	pacibsp
18ab58bb0	stp d11,d10,[sp, #-0x50]!
18ab58bb4	stp d9,d8,[sp, #0x10]
18ab58bb8	stp x22,x21,[sp, #0x20]
18ab58bbc	stp x20,x19,[sp, #0x30]
18ab58bc0	stp x29,x30,[sp, #0x40]
18ab58bc4	add x29,sp,#0x40
18ab58bc8	mov v8.16B,v1.16B
18ab58bcc	mov v9.16B,v0.16B
18ab58bd0	mov x20,x0
18ab58bd4	bl 0x190068430
18ab58bd8	bl 0x190108d50
18ab58bdc	mov x19,x0
18ab58be0	adrp x8,0x1ed98b000
18ab58be4	ldrsw x8,[x8, #0x32c]
18ab58be8	add x8,x20,x8
18ab58bec	ldr x21,[x8]
18ab58bf0	mov x0,x21
18ab58bf4	bl 0x1900457e0
18ab58bf8	mov x0,x21
18ab58bfc	mov x2,#0x0
18ab58c00	bl 0x19004afc0
18ab58c04	mov x0,x19
18ab58c08	bl 0x19004b060
18ab58c0c	adrp x8,0x1ed98b000
18ab58c10	add x8,x8,#0x330
18ab58c14	ldpsw x10,x9,[x8]
18ab58c18	add x9,x20,x9
18ab58c1c	ldp d4,d5,[x9]
18ab58c20	fmadd d0,d4,d2,d0
18ab58c24	ldrsw x8,[x8, #0x8]
18ab58c28	add x8,x20,x8
18ab58c2c	ldr x8,[x8]
18ab58c30	tst x8,#0x2
18ab58c34	fcsel d9,d9,d2,eq
18ab58c38	tst x8,#0x10
18ab58c3c	fcsel d8,d8,d3,eq
18ab58c40	fmadd d1,d5,d3,d1
18ab58c44	add x8,x20,x10
18ab58c48	ldp d2,d3,[x8]
18ab58c4c	fmsub d10,d2,d9,d0
18ab58c50	fmsub d11,d3,d8,d1
18ab58c54	mov x0,x19
18ab58c58	bl 0x190108f10
18ab58c5c	mov v0.16B,v10.16B
18ab58c60	mov v1.16B,v11.16B
18ab58c64	mov v2.16B,v9.16B
18ab58c68	mov v3.16B,v8.16B
18ab58c6c	ldp x29,x30,[sp, #0x40]
18ab58c70	ldp x20,x19,[sp, #0x30]
18ab58c74	ldp x22,x21,[sp, #0x20]
18ab58c78	ldp d9,d8,[sp, #0x10]
18ab58c7c	ldp d11,d10,[sp], #0x50
18ab58c80	retab
18ab58c84	b 0x18ab58c88
18ab58c88	mov x20,x0
18ab58c8c	mov x0,x19
18ab58c90	bl 0x190108f10
18ab58c94	mov x0,x20
18ab58c98	bl 0x1900f44e0
