182ad085c	pacibsp
182ad0860	sub sp,sp,#0x40
182ad0864	stp x22,x21,[sp, #0x10]
182ad0868	stp x20,x19,[sp, #0x20]
182ad086c	stp x29,x30,[sp, #0x30]
182ad0870	add x29,sp,#0x30
182ad0874	mov x19,x2
182ad0878	mov x20,x1
182ad087c	mov x0,#0x0
182ad0880	bl 0x182c3c060
182ad0884	cbz x0,0x182ad08ec
182ad0888	bl 0x182b0741c
182ad088c	cbz x0,0x182ad08ec
182ad0890	ldp x21,x0,[x20, #0x178]
182ad0894	cbz x0,0x182ad08a8
182ad0898	add x8,x0,#0x8
182ad089c	mov w9,#0x1
182ad08a0	ldadd x9,x8,[x8]
182ad08a4	bl 0x1826cc07c
182ad08a8	cbz x21,0x182ad08ec
182ad08ac	ldr x20,[x21, #0x38]
182ad08b0	cbz x20,0x182ad08ec
182ad08b4	bl 0x182b0741c
182ad08b8	cbz x0,0x182ad0900
182ad08bc	mov x2,x0
182ad08c0	mov x0,x20
182ad08c4	mov x1,x19
182ad08c8	ldp x29,x30,[sp, #0x30]
182ad08cc	ldp x20,x19,[sp, #0x20]
182ad08d0	ldp x22,x21,[sp, #0x10]
182ad08d4	add sp,sp,#0x40
182ad08d8	autibsp
182ad08dc	eor x16,x30,x30, LSL #0x1
182ad08e0	tbz x16,#0x3e,0x182ad08e8
182ad08e4	brk #0xc471
182ad08e8	braaz x2
182ad08ec	ldp x29,x30,[sp, #0x30]
182ad08f0	ldp x20,x19,[sp, #0x20]
182ad08f4	ldp x22,x21,[sp, #0x10]
182ad08f8	add sp,sp,#0x40
182ad08fc	retab
182ad0900	bl 0x18806c340
182ad0904	str x0,[sp]
182ad0908	adrp x0,0x182cab000
182ad090c	add x0,x0,#0x37a
182ad0910	bl 0x18807b4a0
