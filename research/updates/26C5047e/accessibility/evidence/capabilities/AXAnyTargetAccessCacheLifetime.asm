192a0ff74	mov x8,x0
192a0ff78	mov x0,#0x0
192a0ff7c	cbz w1,0x192a0ffa0
192a0ff80	ldrb w9,[x8, #0x8]
192a0ff84	cbnz w9,0x192a0ffa0
192a0ff88	ldr w8,[x8]
192a0ff8c	cmp w8,#0x2
192a0ff90	mov x8,#0xf200
192a0ff94	movk x8,#0x2a05, LSL #16
192a0ff98	movk x8,#0x1, LSL #32
192a0ff9c	csinv x0,x8,xzr,eq
192a0ffa0	ret
