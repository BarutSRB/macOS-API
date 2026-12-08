1d2b068c4	pacibsp
1d2b068c8	stp x20,x19,[sp, #-0x20]!
1d2b068cc	stp x29,x30,[sp, #0x10]
1d2b068d0	add x29,sp,#0x10
1d2b068d4	bl 0x1d2a9dd70
1d2b068d8	bl 0x1d2b04adc
1d2b068dc	bl 0x1d2a2df94
1d2b068e0	adrp x16,0x1d2b06000
1d2b068e4	add x16,x16,#0x904
1d2b068e8	mov x17,x19
1d2b068ec	movk x17,#0xf45, LSL #48
1d2b068f0	pacia x16,x17
1d2b068f4	mov x0,x16
1d2b068f8	ldp x29,x30,[sp, #0x10]
1d2b068fc	ldp x20,x19,[sp], #0x20
1d2b06900	retab
