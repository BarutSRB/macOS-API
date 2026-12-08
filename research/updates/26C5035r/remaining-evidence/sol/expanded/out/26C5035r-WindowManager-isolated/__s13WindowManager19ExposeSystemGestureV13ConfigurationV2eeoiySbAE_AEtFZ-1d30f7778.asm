1d30f7778	ldrb w8,[x0, #0x1]
1d30f777c	ldrb w9,[x1, #0x1]
1d30f7780	ldrb w10,[x0]
1d30f7784	ldrb w11,[x1]
1d30f7788	cmp w10,w11
1d30f778c	ccmp w8,w9,#0x0,eq
1d30f7790	b.eq 0x1d30f779c
1d30f7794	mov w0,#0x0
1d30f7798	ret
1d30f779c	ldp d0,d1,[x0, #0x18]
1d30f77a0	ldrb w9,[x0, #0x28]
1d30f77a4	ldrb w10,[x1, #0x10]
1d30f77a8	ldp d2,d3,[x1, #0x18]
1d30f77ac	ldrb w8,[x1, #0x28]
1d30f77b0	ldrb w11,[x0, #0x10]
1d30f77b4	cmp w11,#0x1
1d30f77b8	b.ne 0x1d30f77c8
1d30f77bc	cmp w10,#0x1
1d30f77c0	b.ne 0x1d30f7794
1d30f77c4	b 0x1d30f77dc
1d30f77c8	ldr x11,[x0, #0x8]
1d30f77cc	ldr x12,[x1, #0x8]
1d30f77d0	cmp w10,#0x1
1d30f77d4	ccmp x11,x12,#0x0,ne
1d30f77d8	b.ne 0x1d30f7794
1d30f77dc	cmp w9,#0x1
1d30f77e0	b.ne 0x1d30f77f0
1d30f77e4	cmp w8,#0x1
1d30f77e8	b.ne 0x1d30f7794
1d30f77ec	b 0x1d30f7800
1d30f77f0	cmp w8,#0x1
1d30f77f4	fccmp d0,d2,#0x0,ne
1d30f77f8	fccmp d1,d3,#0x0,eq
1d30f77fc	b.ne 0x1d30f7794
1d30f7800	mov w0,#0x1
1d30f7804	ret
