192a029e4	pacibsp
192a029e8	stp x24,x23,[sp, #-0x40]!
192a029ec	stp x22,x21,[sp, #0x10]
192a029f0	stp x20,x19,[sp, #0x20]
192a029f4	stp x29,x30,[sp, #0x30]
192a029f8	add x29,sp,#0x30
192a029fc	sub sp,sp,#0x840
192a02a00	mov x19,x3
192a02a04	mov x20,x2
192a02a08	mov x21,x1
192a02a0c	mov x22,x0
192a02a10	adrp x8,0x1e01eb000
192a02a14	ldr x8,[x8, #0x5c8]
192a02a18	ldr x8,[x8]
192a02a1c	stur x8,[x29, #-0x38]
192a02a20	strb wzr,[x3]
192a02a24	bl 0x192a1029c
192a02a28	cbz w0,0x192a02b18
192a02a2c	add x23,sp,#0x420
192a02a30	add x0,sp,#0x420
192a02a34	mov w1,#0x418
192a02a38	bl 0x1981043f0
192a02a3c	ldp q0,q1,[x22]
192a02a40	stp q0,q1,[sp]
192a02a44	mov x0,sp
192a02a48	bl 0x198106680
192a02a4c	str w0,[sp, #0x420]
192a02a50	ldp q0,q1,[x22]
192a02a54	stp q0,q1,[sp]
192a02a58	mov x0,sp
192a02a5c	bl 0x19810dca0
192a02a60	sxtw x8,w0
192a02a64	str x8,[sp, #0x428]
192a02a68	ldp q0,q1,[x22]
192a02a6c	stp q0,q1,[sp]
192a02a70	mov x0,sp
192a02a74	bl 0x19810dca0
192a02a78	str w0,[sp, #0x430]
192a02a7c	add x0,x23,#0x14
192a02a80	mov x1,x21
192a02a84	mov w2,#0x400
192a02a88	mov w3,#0x400
192a02a8c	bl 0x1981065c0
192a02a90	movi v0.2D,#0x0
192a02a94	stp q0,q0,[sp, #0x1e0]
192a02a98	stp q0,q0,[sp, #0x1c0]
192a02a9c	stp q0,q0,[sp, #0x1a0]
192a02aa0	stp q0,q0,[sp, #0x180]
192a02aa4	stp q0,q0,[sp, #0x160]
192a02aa8	stp q0,q0,[sp, #0x140]
192a02aac	stp q0,q0,[sp, #0x120]
192a02ab0	stp q0,q0,[sp, #0x100]
192a02ab4	stp q0,q0,[sp, #0xe0]
192a02ab8	stp q0,q0,[sp, #0xc0]
192a02abc	stp q0,q0,[sp, #0xa0]
192a02ac0	stp q0,q0,[sp, #0x80]
192a02ac4	stp q0,q0,[sp, #0x60]
192a02ac8	stp q0,q0,[sp, #0x40]
192a02acc	stp q0,q0,[sp, #0x20]
192a02ad0	stp q0,q0,[sp]
192a02ad4	bl 0x198104560
192a02ad8	mov x1,sp
192a02adc	bl 0x192a02b4c
192a02ae0	cbz w0,0x192a02b0c
192a02ae4	add x0,sp,#0x420
192a02ae8	mov x1,sp
192a02aec	mov x2,x20
192a02af0	mov w3,#0x1
192a02af4	mov x4,#0x0
192a02af8	mov x5,#0x0
192a02afc	mov x6,#0x0
192a02b00	mov x7,x19
192a02b04	bl 0x192a02bd8
192a02b08	b 0x192a02b18
192a02b0c	ldr w0,[sp, #0x420]
192a02b10	ldr w1,[sp, #0x430]
192a02b14	bl 0x192a02fb0
192a02b18	ldur x8,[x29, #-0x38]
192a02b1c	adrp x9,0x1e01eb000
192a02b20	ldr x9,[x9, #0x5c8]
192a02b24	ldr x9,[x9]
192a02b28	cmp x9,x8
192a02b2c	b.ne 0x192a02b48
192a02b30	add sp,sp,#0x840
192a02b34	ldp x29,x30,[sp, #0x30]
192a02b38	ldp x20,x19,[sp, #0x20]
192a02b3c	ldp x22,x21,[sp, #0x10]
192a02b40	ldp x24,x23,[sp], #0x40
192a02b44	retab
192a02b48	bl 0x198104320
