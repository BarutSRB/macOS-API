18afe773c	pacibsp
18afe7740	stp x20,x19,[sp, #-0x20]!
18afe7744	stp x29,x30,[sp, #0x10]
18afe7748	add x29,sp,#0x10
18afe774c	mov x19,x0
18afe7750	ldp x2,x8,[x0, #0x40]
18afe7754	cmp x2,x8
18afe7758	b.eq 0x18afe7764
18afe775c	ldr x0,[x19, #0x20]
18afe7760	bl 0x1900732f0
18afe7764	ldr x0,[x19, #0x20]
18afe7768	bl 0x190038320
18afe776c	ldp x8,x9,[x19, #0x28]
18afe7770	cmp x8,x9
18afe7774	b.eq 0x18afe77d0
18afe7778	adrp x8,0x1eb442000
18afe777c	add x8,x8,#0x4e3
18afe7780	ldarb w8,[x8]
18afe7784	cmp w8,#0x2
18afe7788	b.eq 0x18afe77a4
18afe778c	cbz w8,0x18afe77f8
18afe7790	ldp x0,x20,[x19, #0x20]
18afe7794	bl 0x19004a1c0
18afe7798	bl 0x19008d340
18afe779c	cmp x20,x0
18afe77a0	b.eq 0x18afe77dc
18afe77a4	ldr x0,[x19, #0x38]
18afe77a8	ldr x2,[x19, #0x28]
18afe77ac	bl 0x190075590
18afe77b0	ldr x0,[x19, #0x38]
18afe77b4	ldp x29,x30,[sp, #0x10]
18afe77b8	ldp x20,x19,[sp], #0x20
18afe77bc	autibsp
18afe77c0	eor x16,x30,x30, LSL #0x1
18afe77c4	tbz x16,#0x3e,0x18afe77cc
18afe77c8	brk #0xc471
18afe77cc	b 0x1900302a0
18afe77d0	ldp x29,x30,[sp, #0x10]
18afe77d4	ldp x20,x19,[sp], #0x20
18afe77d8	retab
18afe77dc	ldr x20,[x19, #0x38]
18afe77e0	ldr x0,[x19, #0x20]
18afe77e4	bl 0x19004a1c0
18afe77e8	mov x2,x0
18afe77ec	mov x0,x20
18afe77f0	bl 0x1900755a0
18afe77f4	b 0x18afe77b0
18afe77f8	adrp x0,0x1e28f1000
18afe77fc	add x0,x0,#0x3a0
18afe7800	adrp x2,0x1eb442000
18afe7804	add x2,x2,#0x4e3
18afe7808	adrp x16,0x18a49b000
18afe780c	add x16,x16,#0x6e4
18afe7810	paciza x16
18afe7814	mov x3,x16
18afe7818	mov w1,#0x1
18afe781c	bl 0x18a3c7bd8
18afe7820	cbnz w0,0x18afe7790
18afe7824	b 0x18afe77a4
