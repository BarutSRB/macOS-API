1001cf99c	mov x8,x0
1001cf9a0	adrp x9,0x10060e000
1001cf9a4	ldr x0,[x9, #0xcb0]
1001cf9a8	cbz x0,0x1001cf9b4
1001cf9ac	mov x1,#0x0
1001cf9b0	ret
1001cf9b4	pacibsp
1001cf9b8	stp x29,x30,[sp, #-0x10]!
1001cf9bc	mov x29,sp
1001cf9c0	adrp x16,0x10052c000
1001cf9c4	add x16,x16,#0xee4
1001cf9c8	mov x17,#0xae86
1001cf9cc	pacda x16,x17
1001cf9d0	mov x1,x16
1001cf9d4	mov x0,x8
1001cf9d8	bl 0x1004a156c
1001cf9dc	ldp x29,x30,[sp], #0x10
1001cf9e0	autibsp
1001cf9e4	ret
