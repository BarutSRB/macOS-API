1d2b076e0	pacibsp
1d2b076e4	stp x20,x19,[sp, #-0x20]!
1d2b076e8	stp x29,x30,[sp, #0x10]
1d2b076ec	add x29,sp,#0x10
1d2b076f0	bl 0x1d2a9dd70
1d2b076f4	bl 0x1d2b055e4
1d2b076f8	bl 0x1d2a2df94
1d2b076fc	adrp x16,0x1d2b07000
1d2b07700	add x16,x16,#0x720
1d2b07704	mov x17,x19
1d2b07708	movk x17,#0xf45, LSL #48
1d2b0770c	pacia x16,x17
1d2b07710	mov x0,x16
1d2b07714	ldp x29,x30,[sp, #0x10]
1d2b07718	ldp x20,x19,[sp], #0x20
1d2b0771c	retab
