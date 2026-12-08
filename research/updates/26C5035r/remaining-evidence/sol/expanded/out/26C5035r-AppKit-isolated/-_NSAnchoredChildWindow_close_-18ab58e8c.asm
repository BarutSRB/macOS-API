18ab58e8c	pacibsp
18ab58e90	sub sp,sp,#0x30
18ab58e94	stp x20,x19,[sp, #0x10]
18ab58e98	stp x29,x30,[sp, #0x20]
18ab58e9c	add x29,sp,#0x20
18ab58ea0	mov x19,x0
18ab58ea4	bl 0x19000f990
18ab58ea8	adrp x8,0x1e0767000
18ab58eac	ldr x8,[x8, #0x348]
18ab58eb0	stp x19,x8,[sp]
18ab58eb4	adrp x8,0x1f48cf000
18ab58eb8	add x1,x8,#0x2b0
18ab58ebc	mov x0,sp
18ab58ec0	bl 0x190108ea0
18ab58ec4	ldp x29,x30,[sp, #0x20]
18ab58ec8	ldp x20,x19,[sp, #0x10]
18ab58ecc	add sp,sp,#0x30
18ab58ed0	retab
