1d2b07358	pacibsp
1d2b0735c	stp x20,x19,[sp, #-0x20]!
1d2b07360	stp x29,x30,[sp, #0x10]
1d2b07364	add x29,sp,#0x10
1d2b07368	bl 0x1d2a9dd20
1d2b0736c	bl 0x1d2b0523c
1d2b07370	str d0,[x19]
1d2b07374	adrp x16,0x1d2b07000
1d2b07378	add x16,x16,#0x398
1d2b0737c	mov x17,x19
1d2b07380	movk x17,#0xf45, LSL #48
1d2b07384	pacia x16,x17
1d2b07388	bl 0x1d2a9dd14
1d2b0738c	ldp x29,x30,[sp, #0x10]
1d2b07390	ldp x20,x19,[sp], #0x20
1d2b07394	retab
