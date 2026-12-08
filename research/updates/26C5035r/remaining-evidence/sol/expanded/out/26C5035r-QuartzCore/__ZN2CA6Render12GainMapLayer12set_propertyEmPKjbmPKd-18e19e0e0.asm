18e19e0e0	cmp x1,#0x1
18e19e0e4	b.ne 0x18e19e128
18e19e0e8	cbz x4,0x18e19e128
18e19e0ec	ldr w8,[x2]
18e19e0f0	cmp w8,#0x285
18e19e0f4	b.eq 0x18e19e11c
18e19e0f8	cmp w8,#0xce
18e19e0fc	b.ne 0x18e19e128
18e19e100	ldr d0,[x5]
18e19e104	ldr w8,[x0, #0xc]
18e19e108	fmov d1,0x3fe0000000000000
18e19e10c	fcmp d0,d1
18e19e110	b.le 0x18e19e12c
18e19e114	orr w8,w8,#0x100
18e19e118	b 0x18e19e130
18e19e11c	ldr d0,[x5]
18e19e120	fcvt s0,d0
18e19e124	str s0,[x0, #0x14]
18e19e128	ret
18e19e12c	and w8,w8,#0xfffffeff
18e19e130	str w8,[x0, #0xc]
18e19e134	ret
