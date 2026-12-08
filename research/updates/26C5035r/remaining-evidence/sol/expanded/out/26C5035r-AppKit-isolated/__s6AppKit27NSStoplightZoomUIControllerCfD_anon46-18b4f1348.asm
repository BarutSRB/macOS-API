18b4f1348	pacibsp
18b4f134c	sub sp,sp,#0x50
18b4f1350	stp x22,x21,[sp, #0x20]
18b4f1354	stp x20,x19,[sp, #0x30]
18b4f1358	stp x29,x30,[sp, #0x40]
18b4f135c	add x29,sp,#0x40
18b4f1360	mov x19,x3
18b4f1364	mov x20,x0
18b4f1368	cbz x2,0x18b4f1394
18b4f136c	mov x21,x2
18b4f1370	mov x0,x20
18b4f1374	bl 0x190108f20
18b4f1378	mov x0,x21
18b4f137c	bl 0x190109c40
18b4f1380	mov x8,sp
18b4f1384	bl 0x1900fd520
18b4f1388	mov x0,x21
18b4f138c	bl 0x190109c20
18b4f1390	b 0x18b4f13a4
18b4f1394	movi v0.2D,#0x0
18b4f1398	stp q0,q0,[sp]
18b4f139c	mov x0,x20
18b4f13a0	bl 0x190108f20
18b4f13a4	mov x0,sp
18b4f13a8	mov x17,#0xd6ca
18b4f13ac	blraa x19,x17
18b4f13b0	mov x0,x20
18b4f13b4	bl 0x190108f10
18b4f13b8	adrp x1,0x1ed99b000
18b4f13bc	add x1,x1,#0xec0
18b4f13c0	adrp x2,0x18b7d7000
18b4f13c4	add x2,x2,#0x500
18b4f13c8	mov x0,sp
18b4f13cc	bl 0x18b219a74
18b4f13d0	ldp x29,x30,[sp, #0x40]
18b4f13d4	ldp x20,x19,[sp, #0x30]
18b4f13d8	ldp x22,x21,[sp, #0x20]
18b4f13dc	add sp,sp,#0x50
18b4f13e0	retab
