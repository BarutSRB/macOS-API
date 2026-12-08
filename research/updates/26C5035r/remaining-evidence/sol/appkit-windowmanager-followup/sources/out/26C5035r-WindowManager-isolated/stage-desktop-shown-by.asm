1d31585c8	mov w9,#0x8
1d31585cc	ldr x10,[x0]
1d31585d0	and x11,x10,#0xff
1d31585d4	cmp x11,#0x2
1d31585d8	cset w11,eq
1d31585dc	orr w10,w11,w10
1d31585e0	tst w10,#0x1
1d31585e4	csinc w9,w9,wzr,eq
1d31585e8	strb w9,[x8]
1d31585ec	ret
