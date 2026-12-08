18dfb5b08	cbz x0,0x18dfb5bb8
18dfb5b0c	mov x8,x0
18dfb5b10	mov w0,#0x0
18dfb5b14	cmp w1,#0x1f
18dfb5b18	b.hi 0x18dfb5bb8
18dfb5b1c	cbz x2,0x18dfb5bb8
18dfb5b20	ldp x8,x9,[x8]
18dfb5b24	subs x11,x9,x8
18dfb5b28	b.eq 0x18dfb5bbc
18dfb5b2c	mov w9,#0xffffffff
18dfb5b30	lsl w10,w9,w1
18dfb5b34	mvn w9,w10
18dfb5b38	cmp x9,x11, ASR #0x3
18dfb5b3c	b.cs 0x18dfb5bbc
18dfb5b40	lsr x11,x11,#0x3
18dfb5b44	sub w11,w11,#0x1
18dfb5b48	add w12,w1,#0x1
18dfb5b4c	mov w13,#0x1
18dfb5b50	lsl w12,w13,w12
18dfb5b54	sub w12,w12,#0x2
18dfb5b58	mov w13,w11
18dfb5b5c	cmp w1,#0x1e
18dfb5b60	csel w11,w11,w12,hi
18dfb5b64	cmp w13,w11
18dfb5b68	csel w11,w13,w11,cc
18dfb5b6c	add w10,w10,w11
18dfb5b70	add w10,w10,#0x2
18dfb5b74	cmp w3,w10
18dfb5b78	csel w0,w3,w10,cc
18dfb5b7c	cbz w0,0x18dfb5bb8
18dfb5b80	mov x10,#0x0
18dfb5b84	mov x11,x0
18dfb5b88	add x12,x2,x10, LSL #0x5
18dfb5b8c	add x10,x10,#0x1
18dfb5b90	ldr d0,[x8,w9, uxtw #3]
18dfb5b94	uxtl v0.4S,v0.4H
18dfb5b98	uxtl v1.2D,v0.2S
18dfb5b9c	ucvtf v1.2D,v1.2D
18dfb5ba0	uxtl2 v0.2D,v0.4S
18dfb5ba4	ucvtf v0.2D,v0.2D
18dfb5ba8	stp q1,q0,[x12]
18dfb5bac	add w9,w9,#0x1
18dfb5bb0	subs x11,x11,#0x1
18dfb5bb4	b.ne 0x18dfb5b88
18dfb5bb8	ret
18dfb5bbc	mov w0,#0x0
18dfb5bc0	ret
