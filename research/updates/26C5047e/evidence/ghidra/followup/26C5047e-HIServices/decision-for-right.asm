192a0fd7c	sub x8,x0,#0x2
192a0fd80	cmp x8,#0x6
192a0fd84	b.hi 0x192a0fd98
192a0fd88	adrp x9,0x192a43000
192a0fd8c	add x9,x9,#0xac0
192a0fd90	ldr w0,[x9, x8, LSL #0x2]
192a0fd94	ret
192a0fd98	mov w0,#0x0
192a0fd9c	ret
