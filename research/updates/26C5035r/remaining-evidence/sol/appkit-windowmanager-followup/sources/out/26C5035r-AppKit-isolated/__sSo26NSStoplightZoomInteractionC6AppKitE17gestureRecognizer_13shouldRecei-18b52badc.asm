18b52badc	pacibsp
18b52bae0	sub sp,sp,#0xa0
18b52bae4	stp d13,d12,[sp, #0x40]
18b52bae8	stp d11,d10,[sp, #0x50]
18b52baec	stp d9,d8,[sp, #0x60]
18b52baf0	stp x22,x21,[sp, #0x70]
18b52baf4	stp x20,x19,[sp, #0x80]
18b52baf8	stp x29,x30,[sp, #0x90]
18b52bafc	add x29,sp,#0x90
18b52bb00	mov x21,x20
18b52bb04	mov x19,x1
18b52bb08	mov x20,x0
18b52bb0c	mov x0,x21
18b52bb10	bl 0x19001e500
18b52bb14	mov x29,x29
18b52bb18	bl 0x190108f50
18b52bb1c	cbz x0,0x18b52bc20
18b52bb20	mov x22,x0
18b52bb24	adrp x1,0x1eb4c9000
18b52bb28	add x1,x1,#0x7b0
18b52bb2c	adrp x2,0x1e076f000
18b52bb30	add x2,x2,#0x708
18b52bb34	mov x0,#0x0
18b52bb38	bl 0x18b223a9c
18b52bb3c	mov x2,x0
18b52bb40	mov x0,x20
18b52bb44	mov x1,x22
18b52bb48	mov x20,x2
18b52bb4c	bl 0x1900fd350
18b52bb50	mov x20,x0
18b52bb54	mov x0,x22
18b52bb58	bl 0x190108f10
18b52bb5c	tbz w20,#0x0,0x18b52bc20
18b52bb60	bl 0x18b52afd8
18b52bb64	mov x20,x0
18b52bb68	str x0,[sp, #0x38]
18b52bb6c	str x21,[sp, #0x20]
18b52bb70	adrp x22,0x1eb4ca000
18b52bb74	add x22,x22,#0x3e9
18b52bb78	add x1,sp,#0x8
18b52bb7c	mov x0,x22
18b52bb80	mov w2,#0x20
18b52bb84	mov x3,#0x0
18b52bb88	bl 0x1901095e0
18b52bb8c	mov x0,x21
18b52bb90	bl 0x190108f20
18b52bb94	mov x21,x0
18b52bb98	adrp x2,0x1eb4c9000
18b52bb9c	add x2,x2,#0x8c0
18b52bba0	adrp x3,0x18b7fd000
18b52bba4	add x3,x3,#0x660
18b52bba8	adrp x4,0x1eb4ca000
18b52bbac	add x4,x4,#0x3f0
18b52bbb0	adrp x5,0x18b7f5000
18b52bbb4	add x5,x5,#0xd90
18b52bbb8	add x0,sp,#0x20
18b52bbbc	mov x1,x22
18b52bbc0	bl 0x18b52a8e4
18b52bbc4	mov x22,x0
18b52bbc8	add x0,sp,#0x8
18b52bbcc	bl 0x190109830
18b52bbd0	add x0,sp,#0x20
18b52bbd4	bl 0x18b224828
18b52bbd8	cbz x22,0x18b52bcf0
18b52bbdc	mov x0,x21
18b52bbe0	mov x2,x22
18b52bbe4	bl 0x19005d720
18b52bbe8	mov v8.16B,v0.16B
18b52bbec	mov v9.16B,v1.16B
18b52bbf0	mov v10.16B,v2.16B
18b52bbf4	mov v11.16B,v3.16B
18b52bbf8	mov x0,x22
18b52bbfc	bl 0x190108f10
18b52bc00	mov v0.16B,v8.16B
18b52bc04	mov v1.16B,v9.16B
18b52bc08	mov v2.16B,v10.16B
18b52bc0c	mov v3.16B,v11.16B
18b52bc10	bl 0x190101c80
18b52bc14	tbz w0,#0x0,0x18b52bc44
18b52bc18	mov w0,#0x0
18b52bc1c	b 0x18b52bc24
18b52bc20	mov w0,#0x1
18b52bc24	ldp x29,x30,[sp, #0x90]
18b52bc28	ldp x20,x19,[sp, #0x80]
18b52bc2c	ldp x22,x21,[sp, #0x70]
18b52bc30	ldp d9,d8,[sp, #0x60]
18b52bc34	ldp d11,d10,[sp, #0x50]
18b52bc38	ldp d13,d12,[sp, #0x40]
18b52bc3c	add sp,sp,#0xa0
18b52bc40	retab
18b52bc44	str x20,[sp, #0x38]
18b52bc48	str x21,[sp, #0x20]
18b52bc4c	adrp x20,0x1eb4ca000
18b52bc50	add x20,x20,#0x3e9
18b52bc54	add x1,sp,#0x8
18b52bc58	mov x0,x20
18b52bc5c	mov w2,#0x20
18b52bc60	mov x3,#0x0
18b52bc64	bl 0x1901095e0
18b52bc68	mov x0,x21
18b52bc6c	bl 0x190108f20
18b52bc70	adrp x2,0x1eb4c9000
18b52bc74	add x2,x2,#0x8c0
18b52bc78	adrp x3,0x18b7fd000
18b52bc7c	add x3,x3,#0x660
18b52bc80	adrp x4,0x1eb4ca000
18b52bc84	add x4,x4,#0x3f0
18b52bc88	adrp x5,0x18b7f5000
18b52bc8c	add x5,x5,#0xd90
18b52bc90	add x0,sp,#0x20
18b52bc94	mov x1,x20
18b52bc98	bl 0x18b52a8e4
18b52bc9c	mov x20,x0
18b52bca0	add x0,sp,#0x8
18b52bca4	bl 0x190109830
18b52bca8	add x0,sp,#0x20
18b52bcac	bl 0x18b224828
18b52bcb0	cbz x20,0x18b52bcf4
18b52bcb4	mov x0,x19
18b52bcb8	mov x2,x20
18b52bcbc	bl 0x190062aa0
18b52bcc0	mov v12.16B,v0.16B
18b52bcc4	mov v13.16B,v1.16B
18b52bcc8	mov x0,x20
18b52bccc	bl 0x190108f10
18b52bcd0	mov v0.16B,v12.16B
18b52bcd4	mov v1.16B,v13.16B
18b52bcd8	mov v2.16B,v8.16B
18b52bcdc	mov v3.16B,v9.16B
18b52bce0	mov v4.16B,v10.16B
18b52bce4	mov v5.16B,v11.16B
18b52bce8	bl 0x190105110
18b52bcec	b 0x18b52bc24
18b52bcf0	brk #0x1
18b52bcf4	brk #0x1
