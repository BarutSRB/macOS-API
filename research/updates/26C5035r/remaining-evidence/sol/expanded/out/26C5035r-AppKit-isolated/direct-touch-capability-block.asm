18ad8b3c8	pacibsp
18ad8b3cc	stp x20,x19,[sp, #-0x20]!
18ad8b3d0	stp x29,x30,[sp, #0x10]
18ad8b3d4	add x29,sp,#0x10
18ad8b3d8	adrp x8,0x1e01c2000
18ad8b3dc	ldr x0,[x8, #0x868]
18ad8b3e0	bl 0x190108eb0
18ad8b3e4	mov x19,x0
18ad8b3e8	adrp x8,0x1f5a30000
18ad8b3ec	add x2,x8,#0x5b6
18ad8b3f0	bl 0x19005d580
18ad8b3f4	cbz w0,0x18ad8b41c
18ad8b3f8	adrp x8,0x1f5a30000
18ad8b3fc	add x2,x8,#0x39a
18ad8b400	mov x0,x19
18ad8b404	bl 0x19005d580
18ad8b408	cbz w0,0x18ad8b41c
18ad8b40c	adrp x8,0x1f592b000
18ad8b410	add x2,x8,#0xc7c
18ad8b414	mov x0,x19
18ad8b418	bl 0x19005d580
18ad8b41c	adrp x8,0x1eb4d6000
18ad8b420	strb w0,[x8, #0xd05]
18ad8b424	ldp x29,x30,[sp, #0x10]
18ad8b428	ldp x20,x19,[sp], #0x20
18ad8b42c	retab
