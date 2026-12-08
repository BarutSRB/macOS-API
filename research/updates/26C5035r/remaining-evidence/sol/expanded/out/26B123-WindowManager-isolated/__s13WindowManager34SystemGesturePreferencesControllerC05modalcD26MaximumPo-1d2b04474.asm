1d2b04474	pacibsp
1d2b04478	sub sp,sp,#0x60
1d2b0447c	stp x20,x19,[sp, #0x40]
1d2b04480	stp x29,x30,[sp, #0x50]
1d2b04484	add x29,sp,#0x50
1d2b04488	bl 0x1d811e240
1d2b0448c	cbz w0,0x1d2b04504
1d2b04490	ldr x0,[x20, #0x10]
1d2b04494	cbz x0,0x1d2b044b8
1d2b04498	bl 0x1d80425b0
1d2b0449c	mov x29,x29
1d2b044a0	bl 0x1d81083b0
1d2b044a4	cbz x0,0x1d2b044c0
1d2b044a8	bl 0x1d2b0f454
1d2b044ac	mov x0,x19
1d2b044b0	bl 0x1d810a760
1d2b044b4	b 0x1d2b044c4
1d2b044b8	bl 0x1d2b0f43c
1d2b044bc	b 0x1d2b044fc
1d2b044c0	bl 0x1d2a9dcd4
1d2b044c4	bl 0x1d2b0f3fc
1d2b044c8	cbz x8,0x1d2b044fc
1d2b044cc	adrp x8,0x1e01ca000
1d2b044d0	ldr x8,[x8, #0xda8]
1d2b044d4	adrp x3,0x1e01c9000
1d2b044d8	ldr x3,[x3, #0x680]
1d2b044dc	mov x0,sp
1d2b044e0	add x1,sp,#0x20
1d2b044e4	add x2,x8,#0x8
1d2b044e8	mov w4,#0x6
1d2b044ec	bl 0x1d810a4a0
1d2b044f0	cbz w0,0x1d2b04504
1d2b044f4	ldr x0,[sp]
1d2b044f8	b 0x1d2b04508
1d2b044fc	add x0,sp,#0x20
1d2b04500	bl 0x1d2a9ee64
1d2b04504	mov w0,#0xc8
1d2b04508	ldp x29,x30,[sp, #0x50]
1d2b0450c	ldp x20,x19,[sp, #0x40]
1d2b04510	add sp,sp,#0x60
1d2b04514	retab
