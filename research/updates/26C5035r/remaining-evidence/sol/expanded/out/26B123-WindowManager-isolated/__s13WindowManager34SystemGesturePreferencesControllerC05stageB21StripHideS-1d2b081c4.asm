1d2b081c4	pacibsp
1d2b081c8	stp x20,x19,[sp, #-0x20]!
1d2b081cc	stp x29,x30,[sp, #0x10]
1d2b081d0	add x29,sp,#0x10
1d2b081d4	bl 0x1d2a9dd20
1d2b081d8	bl 0x1d2b05c30
1d2b081dc	str d0,[x19]
1d2b081e0	adrp x16,0x1d2b08000
1d2b081e4	add x16,x16,#0x204
1d2b081e8	mov x17,x19
1d2b081ec	movk x17,#0xf45, LSL #48
1d2b081f0	pacia x16,x17
1d2b081f4	bl 0x1d2a9dd14
1d2b081f8	ldp x29,x30,[sp, #0x10]
1d2b081fc	ldp x20,x19,[sp], #0x20
1d2b08200	retab
