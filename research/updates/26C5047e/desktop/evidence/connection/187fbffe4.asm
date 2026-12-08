187fbffe4	pacibsp
187fbffe8	sub sp,sp,#0x20
187fbffec	stp x29,x30,[sp, #0x10]
187fbfff0	add x29,sp,#0x10
187fbfff4	adrp x8,0x187fc2000
187fbfff8	ldr d0,[x8, #0xfa0]
187fbfffc	bl 0x187fb0038
187fc0000	adrp x3,0x187fc4000
187fc0004	add x3,x3,#0x643
187fc0008	bl 0x187fb004c
187fc000c	ldp x29,x30,[sp, #0x10]
187fc0010	add sp,sp,#0x20
187fc0014	retab
