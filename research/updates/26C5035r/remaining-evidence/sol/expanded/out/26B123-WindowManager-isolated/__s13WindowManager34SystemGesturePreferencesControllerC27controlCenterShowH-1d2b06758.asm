1d2b06758	pacibsp
1d2b0675c	stp x20,x19,[sp, #-0x20]!
1d2b06760	stp x29,x30,[sp, #0x10]
1d2b06764	add x29,sp,#0x10
1d2b06768	bl 0x1d2a9dd20
1d2b0676c	bl 0x1d2b049d4
1d2b06770	str d0,[x19]
1d2b06774	adrp x16,0x1d2b06000
1d2b06778	add x16,x16,#0x798
1d2b0677c	mov x17,x19
1d2b06780	movk x17,#0xf45, LSL #48
1d2b06784	pacia x16,x17
1d2b06788	bl 0x1d2a9dd14
1d2b0678c	ldp x29,x30,[sp, #0x10]
1d2b06790	ldp x20,x19,[sp], #0x20
1d2b06794	retab
