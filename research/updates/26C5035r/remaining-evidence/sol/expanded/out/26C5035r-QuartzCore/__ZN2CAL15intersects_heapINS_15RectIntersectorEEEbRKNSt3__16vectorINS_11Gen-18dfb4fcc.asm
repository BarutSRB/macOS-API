18dfb4fcc	pacibsp
18dfb4fd0	sub sp,sp,#0x70
18dfb4fd4	stp x24,x23,[sp, #0x30]
18dfb4fd8	stp x22,x21,[sp, #0x40]
18dfb4fdc	stp x20,x19,[sp, #0x50]
18dfb4fe0	stp x29,x30,[sp, #0x60]
18dfb4fe4	add x29,sp,#0x60
18dfb4fe8	mov x19,x3
18dfb4fec	mov x20,x2
18dfb4ff0	mov x23,x1
18dfb4ff4	mov x21,x0
18dfb4ff8	adrp x8,0x1e01cb000
18dfb4ffc	ldr x8,[x8, #0xd68]
18dfb5000	ldr x8,[x8]
18dfb5004	str x8,[sp, #0x28]
18dfb5008	ldp x8,x9,[x21]
18dfb500c	sub x9,x9,x8
18dfb5010	asr x24,x9,#0x3
18dfb5014	cmp x24,w23, UXTW 
18dfb5018	b.ls 0x18dfb50f4
18dfb501c	mov w23,w23
18dfb5020	ldr x1,[x20]
18dfb5024	ldr d0,[x8,x23, lsl #3]
18dfb5028	uxtl v1.4S,v0.4H
18dfb502c	uxtl v0.2D,v1.2S
18dfb5030	ucvtf v0.2D,v0.2D
18dfb5034	uxtl2 v1.2D,v1.4S
18dfb5038	ucvtf v1.2D,v1.2D
18dfb503c	stp q0,q1,[sp]
18dfb5040	fcmle v2.2D,v1.2D,#0.0
18dfb5044	dup v3.2D,v2.D[0x1]
18dfb5048	orr v2.16B,v3.16B,v2.16B
18dfb504c	fmov x8,d2
18dfb5050	tbnz x8,#0x3f,0x18dfb50f4
18dfb5054	ldr q2,[x1, #0x10]
18dfb5058	fcmle v3.2D,v2.2D,#0.0
18dfb505c	dup v4.2D,v3.D[0x1]
18dfb5060	orr v3.16B,v4.16B,v3.16B
18dfb5064	fmov x8,d3
18dfb5068	tbnz x8,#0x3f,0x18dfb50f4
18dfb506c	mov w22,#0x1
18dfb5070	bfm w22,w23,#0x1f,#0x1e
18dfb5074	ldr q3,[x1]
18dfb5078	fadd v1.2D,v0.2D,v1.2D
18dfb507c	fadd v2.2D,v3.2D,v2.2D
18dfb5080	fmaxnm v0.2D,v0.2D,v3.2D
18dfb5084	fminnm v1.2D,v1.2D,v2.2D
18dfb5088	fsub v0.2D,v1.2D,v0.2D
18dfb508c	fcmle v0.2D,v0.2D,#0.0
18dfb5090	dup v1.2D,v0.D[0x1]
18dfb5094	orr v0.16B,v1.16B,v0.16B
18dfb5098	fmov x8,d0
18dfb509c	lsr x9,x8,#0x3f
18dfb50a0	eor w0,w9,#0x1
18dfb50a4	cmp x24,x22
18dfb50a8	b.hi 0x18dfb50c0
18dfb50ac	tbnz x8,#0x3f,0x18dfb50c0
18dfb50b0	mov x0,sp
18dfb50b4	bl 0x18dfb5ebc
18dfb50b8	mov w0,#0x1
18dfb50bc	stp s0,s1,[x19]
18dfb50c0	cmp x24,x22
18dfb50c4	b.ls 0x18dfb50f8
18dfb50c8	cbz w0,0x18dfb50f8
18dfb50cc	lsl w8,w23,#0x1
18dfb50d0	add w23,w8,#0x2
18dfb50d4	mov x0,x21
18dfb50d8	mov x1,x22
18dfb50dc	mov x2,x20
18dfb50e0	mov x3,x19
18dfb50e4	bl 0x18dfb4fcc
18dfb50e8	cbz w0,0x18dfb5008
18dfb50ec	mov w0,#0x1
18dfb50f0	b 0x18dfb50f8
18dfb50f4	mov w0,#0x0
18dfb50f8	ldr x8,[sp, #0x28]
18dfb50fc	adrp x9,0x1e01cb000
18dfb5100	ldr x9,[x9, #0xd68]
18dfb5104	ldr x9,[x9]
18dfb5108	cmp x9,x8
18dfb510c	b.ne 0x18dfb5128
18dfb5110	ldp x29,x30,[sp, #0x60]
18dfb5114	ldp x20,x19,[sp, #0x50]
18dfb5118	ldp x22,x21,[sp, #0x40]
18dfb511c	ldp x24,x23,[sp, #0x30]
18dfb5120	add sp,sp,#0x70
18dfb5124	retab
18dfb5128	bl 0x1900f5ac0
