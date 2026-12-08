192a0cda4	pacibsp
192a0cda8	sub sp,sp,#0x60
192a0cdac	stp x20,x19,[sp, #0x40]
192a0cdb0	stp x29,x30,[sp, #0x50]
192a0cdb4	add x29,sp,#0x50
192a0cdb8	movi v0.2D,#0x0
192a0cdbc	stp q0,q0,[sp, #0x20]
192a0cdc0	ldp q0,q1,[x0]
192a0cdc4	stp q0,q1,[sp]
192a0cdc8	mov x0,sp
192a0cdcc	add x1,sp,#0x20
192a0cdd0	mov x2,#0x0
192a0cdd4	mov x3,#0x0
192a0cdd8	bl 0x19810dea0
192a0cddc	cbz w0,0x192a0cde8
192a0cde0	mov w0,#0x0
192a0cde4	b 0x192a0ce10
192a0cde8	bl 0x192a0ce20
192a0cdec	cmp w0,#0x1
192a0cdf0	b.lt 0x192a0cde0
192a0cdf4	mov x19,x0
192a0cdf8	ldp q0,q1,[sp, #0x20]
192a0cdfc	stp q0,q1,[sp]
192a0ce00	mov x0,sp
192a0ce04	bl 0x198106680
192a0ce08	cmp w0,w19
192a0ce0c	cset w0,eq
192a0ce10	ldp x29,x30,[sp, #0x50]
192a0ce14	ldp x20,x19,[sp, #0x40]
192a0ce18	add sp,sp,#0x60
192a0ce1c	retab
