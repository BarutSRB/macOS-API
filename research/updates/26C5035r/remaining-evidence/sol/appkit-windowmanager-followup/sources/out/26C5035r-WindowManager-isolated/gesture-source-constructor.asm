1d313bffc	tst w1,#0x1
1d313c000	mov w9,#0x2
1d313c004	csel w9,w9,wzr,ne
1d313c008	mov w10,#0x3
1d313c00c	csinc w10,w10,wzr,eq
1d313c010	tst w0,#0x1
1d313c014	csel w9,w9,w10,ne
1d313c018	strb w9,[x8]
1d313c01c	ret
