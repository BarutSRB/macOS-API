18dfb5a94	mov x8,x0
18dfb5a98	mov w0,#0x0
18dfb5a9c	cbz x8,0x18dfb5afc
18dfb5aa0	cmp w1,#0x1f
18dfb5aa4	b.hi 0x18dfb5afc
18dfb5aa8	ldp x8,x9,[x8]
18dfb5aac	subs x8,x9,x8
18dfb5ab0	b.eq 0x18dfb5b00
18dfb5ab4	mov w9,#0xffffffff
18dfb5ab8	lsl w9,w9,w1
18dfb5abc	mvn w10,w9
18dfb5ac0	lsr x11,x8,#0x3
18dfb5ac4	sub w11,w11,#0x1
18dfb5ac8	add w12,w1,#0x1
18dfb5acc	mov w13,#0x1
18dfb5ad0	lsl w12,w13,w12
18dfb5ad4	sub w12,w12,#0x2
18dfb5ad8	mov w13,w11
18dfb5adc	cmp w1,#0x1f
18dfb5ae0	csel w11,w11,w12,eq
18dfb5ae4	cmp w13,w11
18dfb5ae8	csel w11,w13,w11,cc
18dfb5aec	add w9,w9,w11
18dfb5af0	add w9,w9,#0x2
18dfb5af4	cmp x10,x8, ASR #0x3
18dfb5af8	csel w0,wzr,w9,cs
18dfb5afc	ret
18dfb5b00	mov w0,#0x0
18dfb5b04	ret
