182b067d8	mov w8,#0x40
182b067dc	cmp w1,#0x0
182b067e0	csel w8,w8,wzr,ne
182b067e4	ldrb w9,[x0, #0xae0]
182b067e8	and w9,w9,#0xffffffbf
182b067ec	orr w8,w9,w8
182b067f0	strb w8,[x0, #0xae0]
182b067f4	ret
