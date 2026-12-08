1d2a11a78	ldrb w8,[x0]
1d2a11a7c	ldrb w9,[x1]
1d2a11a80	cmp w8,w9
1d2a11a84	b.ne 0x1d2a11ac0
1d2a11a88	ldrb w8,[x1, #0x18]
1d2a11a8c	ldrb w9,[x0, #0x18]
1d2a11a90	cmp w9,#0x1
1d2a11a94	b.ne 0x1d2a11aa8
1d2a11a98	cmp w8,#0x1
1d2a11a9c	b.ne 0x1d2a11ac0
1d2a11aa0	mov w0,#0x1
1d2a11aa4	ret
1d2a11aa8	ldp d0,d1,[x0, #0x8]
1d2a11aac	ldp d2,d3,[x1, #0x8]
1d2a11ab0	cmp w8,#0x1
1d2a11ab4	fccmp d0,d2,#0x0,ne
1d2a11ab8	fccmp d1,d3,#0x0,eq
1d2a11abc	b.eq 0x1d2a11aa0
1d2a11ac0	mov w0,#0x0
1d2a11ac4	ret
