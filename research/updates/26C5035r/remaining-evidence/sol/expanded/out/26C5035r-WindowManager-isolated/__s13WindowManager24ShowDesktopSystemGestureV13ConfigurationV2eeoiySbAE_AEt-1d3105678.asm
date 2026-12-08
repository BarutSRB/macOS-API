1d3105678	ldrb w8,[x0, #0x1]
1d310567c	ldrb w9,[x1, #0x1]
1d3105680	ldrb w10,[x0]
1d3105684	ldrb w11,[x1]
1d3105688	cmp w10,w11
1d310568c	ccmp w8,w9,#0x0,eq
1d3105690	b.ne 0x1d31056cc
1d3105694	ldrb w8,[x1, #0x18]
1d3105698	ldrb w9,[x0, #0x18]
1d310569c	cmp w9,#0x1
1d31056a0	b.ne 0x1d31056b4
1d31056a4	cmp w8,#0x1
1d31056a8	b.ne 0x1d31056cc
1d31056ac	mov w0,#0x1
1d31056b0	ret
1d31056b4	ldp d0,d1,[x0, #0x8]
1d31056b8	ldp d2,d3,[x1, #0x8]
1d31056bc	cmp w8,#0x1
1d31056c0	fccmp d0,d2,#0x0,ne
1d31056c4	fccmp d1,d3,#0x0,eq
1d31056c8	b.eq 0x1d31056ac
1d31056cc	mov w0,#0x0
1d31056d0	ret
