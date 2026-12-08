192a0fde4	mov w8,#0x2
192a0fde8	cmp w1,#0x0
192a0fdec	cset w9,ne
192a0fdf0	cmp w2,#0x0
192a0fdf4	ccmp w1,#0x0,#0x4,ne
192a0fdf8	csel w10,w8,wzr,ne
192a0fdfc	cmp w0,#0x2
192a0fe00	csel w10,wzr,w10,ne
192a0fe04	cmp w0,#0x3
192a0fe08	csel w9,w9,w10,eq
192a0fe0c	cmp w0,#0x1
192a0fe10	csel w0,w8,w9,eq
192a0fe14	ret
