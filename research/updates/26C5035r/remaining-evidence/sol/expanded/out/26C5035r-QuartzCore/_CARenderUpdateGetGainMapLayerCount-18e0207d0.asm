18e0207d0	cbz x0,0x18e0207e8
18e0207d4	add x8,x0,#0x530
18e0207d8	mov w0,#0xffffffff
18e0207dc	ldr x8,[x8]
18e0207e0	add w0,w0,#0x1
18e0207e4	cbnz x8,0x18e0207dc
18e0207e8	ret
