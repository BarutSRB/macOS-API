18b606c04	pacibsp
18b606c08	stp d11,d10,[sp, #-0x60]!
18b606c0c	stp d9,d8,[sp, #0x10]
18b606c10	stp x24,x23,[sp, #0x20]
18b606c14	stp x22,x21,[sp, #0x30]
18b606c18	stp x20,x19,[sp, #0x40]
18b606c1c	stp x29,x30,[sp, #0x50]
18b606c20	add x29,sp,#0x50
18b606c24	mov x19,x5
18b606c28	mov x20,x4
18b606c2c	mov x21,x3
18b606c30	mov v8.16B,v3.16B
18b606c34	mov v9.16B,v2.16B
18b606c38	mov v10.16B,v1.16B
18b606c3c	mov v11.16B,v0.16B
18b606c40	mov x22,x0
18b606c44	mov x0,x2
18b606c48	bl 0x190108fc0
18b606c4c	mov x23,x0
18b606c50	mov x0,x21
18b606c54	bl 0x190108fc0
18b606c58	mov x21,x0
18b606c5c	mov x0,x22
18b606c60	bl 0x190108fc0
18b606c64	mov x22,x0
18b606c68	mov x0,x23
18b606c6c	mov v0.16B,v11.16B
18b606c70	mov v1.16B,v10.16B
18b606c74	mov v2.16B,v9.16B
18b606c78	mov v3.16B,v8.16B
18b606c7c	mov x1,x21
18b606c80	mov x2,x20
18b606c84	mov x3,x19
18b606c88	mov x20,x22
18b606c8c	bl 0x18b60651c
18b606c90	mov x0,x21
18b606c94	bl 0x190108fb0
18b606c98	mov x0,x22
18b606c9c	bl 0x190108fb0
18b606ca0	mov x0,x23
18b606ca4	ldp x29,x30,[sp, #0x50]
18b606ca8	ldp x20,x19,[sp, #0x40]
18b606cac	ldp x22,x21,[sp, #0x30]
18b606cb0	ldp x24,x23,[sp, #0x20]
18b606cb4	ldp d9,d8,[sp, #0x10]
18b606cb8	ldp d11,d10,[sp], #0x60
18b606cbc	autibsp
18b606cc0	eor x16,x30,x30, LSL #0x1
18b606cc4	tbz x16,#0x3e,0x18b606ccc
18b606cc8	brk #0xc471
18b606ccc	b 0x190108fb0
