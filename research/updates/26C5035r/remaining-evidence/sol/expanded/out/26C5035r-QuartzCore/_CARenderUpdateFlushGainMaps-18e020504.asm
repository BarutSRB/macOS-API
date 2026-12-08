18e020504	mov w8,#0x2
18e020508	cmp w1,#0x0
18e02050c	csel w8,w8,wzr,ne
18e020510	ldrb w9,[x0, #0x540]
18e020514	and w9,w9,#0xfffffffd
18e020518	orr w8,w9,w8
18e02051c	strb w8,[x0, #0x540]
18e020520	ret
