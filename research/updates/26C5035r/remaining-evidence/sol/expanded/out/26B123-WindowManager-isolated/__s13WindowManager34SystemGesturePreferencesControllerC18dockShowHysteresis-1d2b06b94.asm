1d2b06b94	pacibsp
1d2b06b98	stp x20,x19,[sp, #-0x20]!
1d2b06b9c	stp x29,x30,[sp, #0x10]
1d2b06ba0	add x29,sp,#0x10
1d2b06ba4	bl 0x1d2a9dd20
1d2b06ba8	bl 0x1d2b04d88
1d2b06bac	str d0,[x19]
1d2b06bb0	adrp x16,0x1d2b06000
1d2b06bb4	add x16,x16,#0xbd4
1d2b06bb8	mov x17,x19
1d2b06bbc	movk x17,#0xf45, LSL #48
1d2b06bc0	pacia x16,x17
1d2b06bc4	bl 0x1d2a9dd14
1d2b06bc8	ldp x29,x30,[sp, #0x10]
1d2b06bcc	ldp x20,x19,[sp], #0x20
1d2b06bd0	retab
