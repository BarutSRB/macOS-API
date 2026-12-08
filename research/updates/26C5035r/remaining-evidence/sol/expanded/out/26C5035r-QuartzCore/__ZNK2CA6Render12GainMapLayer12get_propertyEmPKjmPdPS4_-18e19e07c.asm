18e19e07c	mov x8,#0x0
18e19e080	cmp x1,#0x1
18e19e084	b.ne 0x18e19e0d8
18e19e088	cbz x3,0x18e19e0d8
18e19e08c	cbz x5,0x18e19e094
18e19e090	str x4,[x5]
18e19e094	ldr w8,[x2]
18e19e098	cmp w8,#0x285
18e19e09c	b.eq 0x18e19e0c0
18e19e0a0	cmp w8,#0xce
18e19e0a4	b.ne 0x18e19e0d4
18e19e0a8	ldrb w8,[x0, #0xd]
18e19e0ac	tst w8,#0x1
18e19e0b0	movi v0.2D,#0x0
18e19e0b4	fmov d1,0x3ff0000000000000
18e19e0b8	fcsel d0,d1,d0,ne
18e19e0bc	b 0x18e19e0c8
18e19e0c0	ldr s0,[x0, #0x14]
18e19e0c4	fcvt d0,s0
18e19e0c8	str d0,[x4]
18e19e0cc	mov w8,#0x1
18e19e0d0	b 0x18e19e0d8
18e19e0d4	mov x8,#0x0
18e19e0d8	mov x0,x8
18e19e0dc	ret
