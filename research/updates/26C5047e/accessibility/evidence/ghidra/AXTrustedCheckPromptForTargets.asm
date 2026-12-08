192a10280	cmp x1,#0x0
192a10284	mov w8,#0x1
192a10288	cinc w8,w8,gt
192a1028c	cmp w2,#0x0
192a10290	ccmp w0,#0x0,#0x4,eq
192a10294	csel w0,wzr,w8,eq
192a10298	ret
