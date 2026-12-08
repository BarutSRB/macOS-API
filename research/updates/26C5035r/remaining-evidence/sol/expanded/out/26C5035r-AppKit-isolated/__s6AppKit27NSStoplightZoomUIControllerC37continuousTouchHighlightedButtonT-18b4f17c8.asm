18b4f17c8	ldr x8,[x20]
18b4f17cc	adrp x9,0x1e01ca000
18b4f17d0	ldr x9,[x9, #0x3c0]
18b4f17d4	ldr x9,[x9]
18b4f17d8	and x16,x9,x8
18b4f17dc	mov x17,x20
18b4f17e0	movk x17,#0x6ae1, LSL #48
18b4f17e4	autda x16,x17
18b4f17e8	mov x17,#0x2f0
18b4f17ec	add x16,x16,x17
18b4f17f0	ldr x1,[x16]
18b4f17f4	movk x16,#0xd600, LSL #48
18b4f17f8	braa x1,x16
