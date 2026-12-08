18b4f158c	pacibsp
18b4f1590	stp x20,x19,[sp, #-0x20]!
18b4f1594	stp x29,x30,[sp, #0x10]
18b4f1598	add x29,sp,#0x10
18b4f159c	mov x20,x0
18b4f15a0	bl 0x18b4f1410
18b4f15a4	ldp x29,x30,[sp, #0x10]
18b4f15a8	ldp x20,x19,[sp], #0x20
18b4f15ac	retab
