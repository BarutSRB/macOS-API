182ad8fd8	pacibsp
182ad8fdc	stp x20,x19,[sp, #-0x20]!
182ad8fe0	stp x29,x30,[sp, #0x10]
182ad8fe4	add x29,sp,#0x10
182ad8fe8	mov x19,x0
182ad8fec	ldr x16,[x0]
182ad8ff0	mov x17,x0
182ad8ff4	movk x17,#0xc333, LSL #48
182ad8ff8	autda x16,x17
182ad8ffc	mov x17,#0x130
182ad9000	add x16,x16,x17
182ad9004	ldr x8,[x16]
182ad9008	movk x16,#0x47a1, LSL #48
182ad900c	blraa x8,x16
182ad9010	cbz w0,0x182ad9038
182ad9014	adrp x8,0x1eb1b9000
182ad9018	ldrb w8,[x8, #0xb01]
182ad901c	tbz w8,#0x0,0x182ad9028
182ad9020	mov w0,#0x1
182ad9024	b 0x182ad9038
182ad9028	adrp x8,0x1eb1b9000
182ad902c	ldrb w8,[x8, #0xb00]
182ad9030	tbz w8,#0x0,0x182ad9044
182ad9034	mov w0,#0x0
182ad9038	ldp x29,x30,[sp, #0x10]
182ad903c	ldp x20,x19,[sp], #0x20
182ad9040	retab
182ad9044	mov x20,x19
182ad9048	movk x20,#0xc333, LSL #48
182ad904c	ldr x16,[x19]
182ad9050	autda x16,x20
182ad9054	mov x17,#0x160
182ad9058	add x16,x16,x17
182ad905c	ldr x8,[x16]
182ad9060	mov x0,x19
182ad9064	movk x16,#0x4813, LSL #48
182ad9068	blraa x8,x16
182ad906c	tbnz w0,#0x0,0x182ad9020
182ad9070	ldr x16,[x19]
182ad9074	autda x16,x20
182ad9078	mov x17,#0x158
182ad907c	add x16,x16,x17
182ad9080	ldr x1,[x16]
182ad9084	mov x0,x19
182ad9088	ldp x29,x30,[sp, #0x10]
182ad908c	ldp x20,x19,[sp], #0x20
182ad9090	autibsp
182ad9094	eor x17,x30,x30, LSL #0x1
182ad9098	tbz x17,#0x3e,0x182ad90a0
182ad909c	brk #0xc471
182ad90a0	movk x16,#0x4e98, LSL #48
182ad90a4	braa x1,x16
