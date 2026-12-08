1929fbb10	pacibsp
1929fbb14	sub sp,sp,#0x90
1929fbb18	stp x24,x23,[sp, #0x50]
1929fbb1c	stp x22,x21,[sp, #0x60]
1929fbb20	stp x20,x19,[sp, #0x70]
1929fbb24	stp x29,x30,[sp, #0x80]
1929fbb28	add x29,sp,#0x80
1929fbb2c	bl 0x192a1029c
1929fbb30	cbz w0,0x1929fbb9c
1929fbb34	bl 0x192a0663c
1929fbb38	cbz w0,0x1929fbb9c
1929fbb3c	adrp x8,0x192a43000
1929fbb40	add x8,x8,#0x9f0
1929fbb44	ldp q0,q1,[x8]
1929fbb48	stp q0,q1,[sp, #0x30]
1929fbb4c	bl 0x192a03988
1929fbb50	mov x1,#0x0
1929fbb54	mov w2,#0x0
1929fbb58	bl 0x192a03558
1929fbb5c	cbz w0,0x1929fbbd0
1929fbb60	bl 0x192a0fb68
1929fbb64	mov x3,x0
1929fbb68	adrp x1,0x192a43000
1929fbb6c	add x1,x1,#0x9f0
1929fbb70	mov w0,#0x4
1929fbb74	mov w2,#0xffffffff
1929fbb78	bl 0x192a03c38
1929fbb7c	mov w19,#0x1
1929fbb80	mov x0,x19
1929fbb84	ldp x29,x30,[sp, #0x80]
1929fbb88	ldp x20,x19,[sp, #0x70]
1929fbb8c	ldp x22,x21,[sp, #0x60]
1929fbb90	ldp x24,x23,[sp, #0x50]
1929fbb94	add sp,sp,#0x90
1929fbb98	retab
1929fbb9c	bl 0x192a03988
1929fbba0	mov x1,#0x0
1929fbba4	mov w2,#0x1
1929fbba8	ldp x29,x30,[sp, #0x80]
1929fbbac	ldp x20,x19,[sp, #0x70]
1929fbbb0	ldp x22,x21,[sp, #0x60]
1929fbbb4	ldp x24,x23,[sp, #0x50]
1929fbbb8	add sp,sp,#0x90
1929fbbbc	autibsp
1929fbbc0	eor x16,x30,x30, LSL #0x1
1929fbbc4	tbz x16,#0x3e,0x1929fbbcc
1929fbbc8	brk #0xc471
1929fbbcc	b 0x192a03558
1929fbbd0	bl 0x192a0f604
1929fbbd4	mov w0,#0x1
1929fbbd8	bl 0x192a0628c
1929fbbdc	bl 0x192a0fb68
1929fbbe0	mov x19,x0
1929fbbe4	mov w0,#0x8
1929fbbe8	bl 0x19810a450
1929fbbec	mov x20,x0
1929fbbf0	adrp x0,0x1edae0000
1929fbbf4	add x0,x0,#0x860
1929fbbf8	bl 0x19810dc70
1929fbbfc	adrp x23,0x1eb95b000
1929fbc00	add x23,x23,#0x118
1929fbc04	ldrb w8,[x23]
1929fbc08	cbz w8,0x1929fbc44
1929fbc0c	ldr x8,[x23, #0x8]
1929fbc10	cmp x8,x19
1929fbc14	b.ne 0x1929fbc44
1929fbc18	ldr x8,[x23, #0x10]
1929fbc1c	cmp x20,x8
1929fbc20	b.cs 0x1929fbc44
1929fbc24	adrp x8,0x1eb95b000
1929fbc28	ldr w20,[x8, #0x11c]
1929fbc2c	str w20,[sp, #0x30]
1929fbc30	adrp x0,0x1edae0000
1929fbc34	add x0,x0,#0x860
1929fbc38	bl 0x19810dc80
1929fbc3c	mov w21,#0x1
1929fbc40	b 0x1929fbcc4
1929fbc44	adrp x0,0x1edae0000
1929fbc48	add x0,x0,#0x860
1929fbc4c	bl 0x19810dc80
1929fbc50	add x8,sp,#0x30
1929fbc54	bl 0x192a066cc
1929fbc58	ldr w20,[sp, #0x30]
1929fbc5c	bl 0x192a0fb74
1929fbc60	mov x1,x0
1929fbc64	ldp q0,q1,[sp, #0x30]
1929fbc68	stp q0,q1,[sp]
1929fbc6c	mov x0,sp
1929fbc70	bl 0x192a0ff74
1929fbc74	mov x21,x0
1929fbc78	cmn x0,#0x1
1929fbc7c	b.eq 0x1929fbc90
1929fbc80	cbz x21,0x1929fbcc4
1929fbc84	mov w0,#0x8
1929fbc88	bl 0x19810a450
1929fbc8c	add x21,x0,x21
1929fbc90	adrp x22,0x1edae0000
1929fbc94	add x22,x22,#0x860
1929fbc98	mov x0,x22
1929fbc9c	bl 0x19810dc70
1929fbca0	mov w8,#0x1
1929fbca4	strb w8,[x23]
1929fbca8	sturh wzr,[x23, #0x1]
1929fbcac	strb wzr,[x23, #0x3]
1929fbcb0	str w20,[x23, #0x4]
1929fbcb4	stp x19,x21,[x23, #0x8]
1929fbcb8	mov x0,x22
1929fbcbc	bl 0x19810dc80
1929fbcc0	mov w21,#0x0
1929fbcc4	mov x0,x20
1929fbcc8	bl 0x192a10a34
1929fbccc	add x1,sp,#0x30
1929fbcd0	mov x2,x21
1929fbcd4	mov x3,x19
1929fbcd8	bl 0x192a03c38
1929fbcdc	cmp w20,#0x0
1929fbce0	cset w19,ne
1929fbce4	mov x0,x19
1929fbce8	mov x1,x21
1929fbcec	bl 0x192a0ffa4
1929fbcf0	cbz w0,0x1929fbb80
1929fbcf4	adrp x2,0x192a44000
1929fbcf8	add x2,x2,#0xe15
1929fbcfc	mov x0,#0x0
1929fbd00	mov w1,#0x2
1929fbd04	mov x3,#0x0
1929fbd08	bl 0x192a04590
1929fbd0c	adrp x0,0x1e32c2000
1929fbd10	add x0,x0,#0x8c0
1929fbd14	adrp x1,0x1e32c2000
1929fbd18	add x1,x1,#0x8e0
1929fbd1c	mov x2,#0x0
1929fbd20	bl 0x198107bb0
1929fbd24	cbz w0,0x1929fbb80
1929fbd28	adrp x8,0x1eb95b000
1929fbd2c	ldr x8,[x8, #0x108]
1929fbd30	cmn x8,#0x1
1929fbd34	b.ne 0x1929fbdf0
1929fbd38	adrp x8,0x1eb95b000
1929fbd3c	ldr x20,[x8, #0x100]
1929fbd40	mov x0,x20
1929fbd44	mov w1,#0x0
1929fbd48	bl 0x1981048b0
1929fbd4c	cbz w0,0x1929fbdd0
1929fbd50	bl 0x198104560
1929fbd54	mov x21,x0
1929fbd58	bl 0x198104560
1929fbd5c	bl 0x19810de90
1929fbd60	adrp x8,0x192a43000
1929fbd64	ldr d0,[x8, #0x9a0]
1929fbd68	str s0,[sp]
1929fbd6c	str w21,[sp, #0x4]
1929fbd70	mov w8,#0x400
1929fbd74	strh w8,[sp, #0x8]
1929fbd78	stur w0,[sp, #0xa]
1929fbd7c	mov w9,#0x820
1929fbd80	strh w9,[sp, #0xe]
1929fbd84	adrp x10,0x192a44000
1929fbd88	add x10,x10,#0xe55
1929fbd8c	str x10,[sp, #0x10]
1929fbd90	strh w8,[sp, #0x18]
1929fbd94	mov w8,#0xe43
1929fbd98	stur w8,[sp, #0x1a]
1929fbd9c	strh w9,[sp, #0x1e]
1929fbda0	adrp x8,0x192a45000
1929fbda4	add x8,x8,#0x68e
1929fbda8	str x8,[sp, #0x20]
1929fbdac	adrp x0,0x1929df000
1929fbdb0	add x0,x0,#0x0
1929fbdb4	adrp x3,0x192a4b000
1929fbdb8	add x3,x3,#0xb9f
1929fbdbc	mov x4,sp
1929fbdc0	mov x1,x20
1929fbdc4	mov w2,#0x0
1929fbdc8	mov w5,#0x28
1929fbdcc	bl 0x198104360
1929fbdd0	adrp x0,0x1e32c2000
1929fbdd4	add x0,x0,#0x900
1929fbdd8	adrp x1,0x1e32c2000
1929fbddc	add x1,x1,#0x8e0
1929fbde0	mov x2,#0x0
1929fbde4	bl 0x198107bb0
1929fbde8	cbz w0,0x1929fbb80
1929fbdec	bl 0x1981043c0
1929fbdf0	bl 0x192a36c10
1929fbdf4	b 0x1929fbd38
