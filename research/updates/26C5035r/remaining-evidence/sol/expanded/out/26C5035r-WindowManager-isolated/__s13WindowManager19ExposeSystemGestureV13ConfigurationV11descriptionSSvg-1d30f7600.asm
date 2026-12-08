1d30f7600	pacibsp
1d30f7604	sub sp,sp,#0x40
1d30f7608	stp x22,x21,[sp, #0x10]
1d30f760c	stp x20,x19,[sp, #0x20]
1d30f7610	stp x29,x30,[sp, #0x30]
1d30f7614	add x29,sp,#0x30
1d30f7618	mov x19,x20
1d30f761c	mov x22,#0x10
1d30f7620	movk x22,#0xd000, LSL #48
1d30f7624	bl 0x1d30fb058
1d30f7628	mov w0,#0x4f
1d30f762c	bl 0x1d80eb8b0
1d30f7630	ldp x8,x9,[sp]
1d30f7634	stp x8,x9,[sp]
1d30f7638	mov x0,#0x7665
1d30f763c	movk x0,#0x6e65, LSL #16
1d30f7640	movk x0,#0x5374, LSL #32
1d30f7644	movk x0,#0x756f, LSL #48
1d30f7648	mov x1,#0x6372
1d30f764c	movk x1,#0x3a65, LSL #16
1d30f7650	movk x1,#0x20, LSL #32
1d30f7654	movk x1,#0xed00, LSL #48
1d30f7658	mov x20,sp
1d30f765c	bl 0x1d80eb580
1d30f7660	ldrb w8,[x19]
1d30f7664	bl 0x1d30fb068
1d30f7668	mov x12,#0x7274
1d30f766c	movk x12,#0x6361, LSL #16
1d30f7670	movk x12,#0x706b, LSL #32
1d30f7674	movk x12,#0x6461, LSL #48
1d30f7678	adrp x13,0x1d3218000
1d30f767c	add x13,x13,#0xa10
1d30f7680	sub x13,x13,#0x20
1d30f7684	orr x13,x13,#-0x8000000000000000
1d30f7688	cmp w8,#0x1
1d30f768c	csel x12,x12,x22,eq
1d30f7690	csel x11,x11,x13,eq
1d30f7694	cmp w8,#0x0
1d30f7698	csel x0,x10,x12,eq
1d30f769c	csel x21,x9,x11,eq
1d30f76a0	mov x20,sp
1d30f76a4	mov x1,x21
1d30f76a8	bl 0x1d80eb580
1d30f76ac	mov x0,x21
1d30f76b0	bl 0x1d80ea220
1d30f76b4	mov x0,#0x202c
1d30f76b8	movk x0,#0x6964, LSL #16
1d30f76bc	movk x0,#0x6572, LSL #32
1d30f76c0	movk x0,#0x7463, LSL #48
1d30f76c4	mov x1,#0x6f69
1d30f76c8	movk x1,#0x3a6e, LSL #16
1d30f76cc	movk x1,#0x20, LSL #32
1d30f76d0	movk x1,#0xed00, LSL #48
1d30f76d4	mov x20,sp
1d30f76d8	bl 0x1d80eb580
1d30f76dc	ldrb w0,[x19, #0x1]
1d30f76e0	mov x20,sp
1d30f76e4	bl 0x1d30f709c
1d30f76e8	adrp x8,0x1d3218000
1d30f76ec	add x8,x8,#0xa30
1d30f76f0	sub x8,x8,#0x20
1d30f76f4	add x0,x22,#0x5
1d30f76f8	orr x1,x8,#-0x8000000000000000
1d30f76fc	mov x20,sp
1d30f7700	bl 0x1d80eb580
1d30f7704	ldr x0,[x19, #0x8]
1d30f7708	ldrb w1,[x19, #0x10]
1d30f770c	bl 0x1d30e89c0
1d30f7710	mov x21,x1
1d30f7714	mov x20,sp
1d30f7718	bl 0x1d80eb580
1d30f771c	mov x0,x21
1d30f7720	bl 0x1d80ea220
1d30f7724	adrp x8,0x1d3218000
1d30f7728	add x8,x8,#0xa50
1d30f772c	sub x8,x8,#0x20
1d30f7730	add x0,x22,#0x8
1d30f7734	orr x1,x8,#-0x8000000000000000
1d30f7738	mov x20,sp
1d30f773c	bl 0x1d80eb580
1d30f7740	ldp x0,x1,[x19, #0x18]
1d30f7744	ldrb w2,[x19, #0x28]
1d30f7748	bl 0x1d30e8964
1d30f774c	mov x19,x1
1d30f7750	mov x20,sp
1d30f7754	bl 0x1d80eb580
1d30f7758	mov x0,x19
1d30f775c	bl 0x1d80ea220
1d30f7760	ldp x0,x1,[sp]
1d30f7764	ldp x29,x30,[sp, #0x30]
1d30f7768	ldp x20,x19,[sp, #0x20]
1d30f776c	ldp x22,x21,[sp, #0x10]
1d30f7770	add sp,sp,#0x40
1d30f7774	retab
