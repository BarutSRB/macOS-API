187fc0018	pacibsp
187fc001c	sub sp,sp,#0x20
187fc0020	stp x29,x30,[sp, #0x10]
187fc0024	add x29,sp,#0x10
187fc0028	adrp x8,0x187fc2000
187fc002c	ldr d0,[x8, #0xfa0]
187fc0030	bl 0x187fb0038
187fc0034	adrp x3,0x187fc4000
187fc0038	add x3,x3,#0x67f
187fc003c	bl 0x187fb004c
187fc0040	ldp x29,x30,[sp, #0x10]
187fc0044	add sp,sp,#0x20
187fc0048	retab
