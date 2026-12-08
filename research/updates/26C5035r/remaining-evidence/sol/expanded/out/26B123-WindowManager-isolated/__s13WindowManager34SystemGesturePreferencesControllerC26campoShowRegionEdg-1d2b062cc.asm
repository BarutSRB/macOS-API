1d2b062cc	pacibsp
1d2b062d0	stp x20,x19,[sp, #-0x20]!
1d2b062d4	stp x29,x30,[sp, #0x10]
1d2b062d8	add x29,sp,#0x10
1d2b062dc	ldr x19,[x20, #0x10]
1d2b062e0	cbz x19,0x1d2b06310
1d2b062e4	bl 0x1d8114860
1d2b062e8	bl 0x1d2a35460
1d2b062ec	bl 0x1d8042c80
1d2b062f0	mov x0,x20
1d2b062f4	ldp x29,x30,[sp, #0x10]
1d2b062f8	ldp x20,x19,[sp], #0x20
1d2b062fc	autibsp
1d2b06300	eor x16,x30,x30, LSL #0x1
1d2b06304	tbz x16,#0x3e,0x1d2b0630c
1d2b06308	brk #0xc471
1d2b0630c	b 0x1d8108370
1d2b06310	ldp x29,x30,[sp, #0x10]
1d2b06314	ldp x20,x19,[sp], #0x20
1d2b06318	retab
