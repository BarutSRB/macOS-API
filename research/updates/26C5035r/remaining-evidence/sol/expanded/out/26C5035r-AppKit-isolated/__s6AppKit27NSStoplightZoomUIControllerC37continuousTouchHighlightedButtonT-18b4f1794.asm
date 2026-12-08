18b4f1794	ldr x8,[x20]
18b4f1798	adrp x9,0x1e01ca000
18b4f179c	ldr x9,[x9, #0x3c0]
18b4f17a0	ldr x9,[x9]
18b4f17a4	and x16,x9,x8
18b4f17a8	mov x17,x20
18b4f17ac	movk x17,#0x6ae1, LSL #48
18b4f17b0	autda x16,x17
18b4f17b4	mov x17,#0x2e8
18b4f17b8	add x16,x16,x17
18b4f17bc	ldr x1,[x16]
18b4f17c0	movk x16,#0x9e77, LSL #48
18b4f17c4	braa x1,x16
