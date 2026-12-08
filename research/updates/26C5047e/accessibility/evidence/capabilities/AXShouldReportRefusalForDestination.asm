192a0fe18	cmp w0,#0x0
192a0fe1c	ccmp w1,w2,#0x4,ne
192a0fe20	ccmp w1,#0x0,#0x4,ne
192a0fe24	cset w0,gt
192a0fe28	ret
