187fbd190	pacibsp
187fbd194	stp x22,x21,[sp, #-0x30]!
187fbd198	stp x20,x19,[sp, #0x10]
187fbd19c	stp x29,x30,[sp, #0x20]
187fbd1a0	add x29,sp,#0x20
187fbd1a4	bl 0x188064680
187fbd1a8	mov x21,x0
187fbd1ac	adrp x8,0x1e01ae000
187fbd1b0	ldr x22,[x8, #0xd58]
187fbd1b4	adrp x20,0x1e0716000
187fbd1b8	ldr x0,[x20, #0x170]
187fbd1bc	bl 0x188060f90
187fbd1c0	bl 0x18806e980
187fbd1c4	mov x19,x0
187fbd1c8	ldr x0,[x20, #0x170]
187fbd1cc	bl 0x1880646e0
187fbd1d0	bl 0x18806e980
187fbd1d4	mov x20,x0
187fbd1d8	mov x0,x22
187fbd1dc	mov x2,x19
187fbd1e0	cbz w21,0x187fbd1fc
187fbd1e4	mov x3,x21
187fbd1e8	mov x4,x20
187fbd1ec	mov x5,#0x0
187fbd1f0	bl 0x1880648d0
187fbd1f4	bl 0x18806e980
187fbd1f8	b 0x187fbd20c
187fbd1fc	mov x3,x20
187fbd200	mov x4,#0x0
187fbd204	bl 0x1880648c0
187fbd208	bl 0x18806e980
187fbd20c	mov x21,x0
187fbd210	mov x0,x20
187fbd214	bl 0x18806ead0
187fbd218	mov x0,x19
187fbd21c	bl 0x18806ead0
187fbd220	mov x0,x21
187fbd224	ldp x29,x30,[sp, #0x20]
187fbd228	ldp x20,x19,[sp, #0x10]
187fbd22c	ldp x22,x21,[sp], #0x30
187fbd230	autibsp
187fbd234	eor x16,x30,x30, LSL #0x1
187fbd238	tbz x16,#0x3e,0x187fbd240
187fbd23c	brk #0xc471
187fbd240	b 0x18806e970
