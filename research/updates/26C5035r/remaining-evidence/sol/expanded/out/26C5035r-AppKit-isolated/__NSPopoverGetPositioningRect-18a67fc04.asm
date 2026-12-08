18a67fc04	pacibsp
18a67fc08	sub sp,sp,#0x90
18a67fc0c	stp d15,d14,[sp, #0x20]
18a67fc10	stp d13,d12,[sp, #0x30]
18a67fc14	stp d11,d10,[sp, #0x40]
18a67fc18	stp d9,d8,[sp, #0x50]
18a67fc1c	stp x22,x21,[sp, #0x60]
18a67fc20	stp x20,x19,[sp, #0x70]
18a67fc24	stp x29,x30,[sp, #0x80]
18a67fc28	add x29,sp,#0x80
18a67fc2c	mov x19,x1
18a67fc30	mov x21,x0
18a67fc34	adrp x8,0x1eb4ae000
18a67fc38	ldrsw x8,[x8, #0x690]
18a67fc3c	add x8,x0,x8
18a67fc40	adrp x9,0x1e0171000
18a67fc44	ldr x9,[x9, #0x970]
18a67fc48	ldp d8,d9,[x9]
18a67fc4c	ldp d10,d11,[x9, #0x10]
18a67fc50	ldr x20,[x8]
18a67fc54	adrp x22,0x1eb4ae000
18a67fc58	ldrsw x8,[x22, #0x69c]
18a67fc5c	add x8,x0,x8
18a67fc60	ldr x0,[x8]
18a67fc64	bl 0x19008eb40
18a67fc68	cmp x0,x20
18a67fc6c	b.eq 0x18a67fc84
18a67fc70	mov v12.16B,v11.16B
18a67fc74	mov v13.16B,v10.16B
18a67fc78	mov v14.16B,v9.16B
18a67fc7c	mov v15.16B,v8.16B
18a67fc80	b 0x18a67fdb8
18a67fc84	adrp x8,0x1eb4ae000
18a67fc88	ldrsw x8,[x8, #0x6a0]
18a67fc8c	add x8,x21,x8
18a67fc90	ldp d15,d14,[x8]
18a67fc94	ldp d13,d12,[x8, #0x10]
18a67fc98	ldrsw x8,[x22, #0x69c]
18a67fc9c	add x8,x21,x8
18a67fca0	ldr x0,[x8]
18a67fca4	bl 0x1900457e0
18a67fca8	mov v4.16B,v15.16B
18a67fcac	mov v5.16B,v14.16B
18a67fcb0	mov v6.16B,v13.16B
18a67fcb4	mov v7.16B,v12.16B
18a67fcb8	bl 0x190104e10
18a67fcbc	ldr w8,[x22, #0x69c]
18a67fcc0	cbz w0,0x18a67fce4
18a67fcc4	ldr x0,[x21, w8, SXTW #0x0]
18a67fcc8	cbz x0,0x18a67fdf8
18a67fccc	bl 0x190003e00
18a67fcd0	mov v15.16B,v0.16B
18a67fcd4	mov v14.16B,v1.16B
18a67fcd8	mov v13.16B,v2.16B
18a67fcdc	mov v12.16B,v3.16B
18a67fce0	ldr w8,[x22, #0x69c]
18a67fce4	ldr x0,[x21, w8, SXTW #0x0]
18a67fce8	bl 0x18b0f3670
18a67fcec	mov v4.16B,v15.16B
18a67fcf0	mov v5.16B,v14.16B
18a67fcf4	mov v6.16B,v13.16B
18a67fcf8	mov v7.16B,v12.16B
18a67fcfc	bl 0x190104f70
18a67fd00	mov v15.16B,v0.16B
18a67fd04	mov v14.16B,v1.16B
18a67fd08	mov v13.16B,v2.16B
18a67fd0c	mov v12.16B,v3.16B
18a67fd10	bl 0x190104fa0
18a67fd14	tbnz w0,#0x0,0x18a67fdb8
18a67fd18	str d8,[sp, #0x18]
18a67fd1c	ldrsw x8,[x22, #0x69c]
18a67fd20	add x8,x21,x8
18a67fd24	ldr x0,[x8]
18a67fd28	mov v0.16B,v15.16B
18a67fd2c	mov v1.16B,v14.16B
18a67fd30	mov v2.16B,v13.16B
18a67fd34	mov v3.16B,v12.16B
18a67fd38	mov x2,#0x0
18a67fd3c	bl 0x19004afc0
18a67fd40	mov v14.16B,v0.16B
18a67fd44	mov v8.16B,v1.16B
18a67fd48	mov v13.16B,v2.16B
18a67fd4c	mov v12.16B,v3.16B
18a67fd50	mov x0,x20
18a67fd54	bl 0x190054710
18a67fd58	fadd d15,d14,d0
18a67fd5c	fadd d14,d8,d1
18a67fd60	cbz w19,0x18a67fdb8
18a67fd64	mov x0,x20
18a67fd68	bl 0x190070990
18a67fd6c	bl 0x190054710
18a67fd70	mov v4.16B,v0.16B
18a67fd74	mov v5.16B,v1.16B
18a67fd78	mov v6.16B,v2.16B
18a67fd7c	mov v7.16B,v3.16B
18a67fd80	mov v0.16B,v15.16B
18a67fd84	mov v1.16B,v14.16B
18a67fd88	mov v2.16B,v13.16B
18a67fd8c	mov v3.16B,v12.16B
18a67fd90	bl 0x190104f70
18a67fd94	mov v8.16B,v0.16B
18a67fd98	stp d2,d1,[sp, #0x8]
18a67fd9c	str d3,[sp]
18a67fda0	ldr d4,[sp, #0x18]
18a67fda4	mov v5.16B,v9.16B
18a67fda8	mov v6.16B,v10.16B
18a67fdac	mov v7.16B,v11.16B
18a67fdb0	bl 0x190104e10
18a67fdb4	tbz w0,#0x0,0x18a67fdec
18a67fdb8	mov v0.16B,v15.16B
18a67fdbc	mov v1.16B,v14.16B
18a67fdc0	mov v2.16B,v13.16B
18a67fdc4	mov v3.16B,v12.16B
18a67fdc8	ldp x29,x30,[sp, #0x80]
18a67fdcc	ldp x20,x19,[sp, #0x70]
18a67fdd0	ldp x22,x21,[sp, #0x60]
18a67fdd4	ldp d9,d8,[sp, #0x50]
18a67fdd8	ldp d11,d10,[sp, #0x40]
18a67fddc	ldp d13,d12,[sp, #0x30]
18a67fde0	ldp d15,d14,[sp, #0x20]
18a67fde4	add sp,sp,#0x90
18a67fde8	retab
18a67fdec	ldp d12,d13,[sp]
18a67fdf0	ldr d14,[sp, #0x10]
18a67fdf4	b 0x18a67fc7c
18a67fdf8	movi v12.2D,#0x0
18a67fdfc	movi v13.2D,#0x0
18a67fe00	movi v14.2D,#0x0
18a67fe04	movi v15.2D,#0x0
18a67fe08	b 0x18a67fce4
