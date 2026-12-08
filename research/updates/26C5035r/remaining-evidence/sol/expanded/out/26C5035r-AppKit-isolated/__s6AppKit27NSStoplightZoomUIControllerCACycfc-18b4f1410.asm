18b4f1410	pacibsp
18b4f1414	sub sp,sp,#0x20
18b4f1418	stp x29,x30,[sp, #0x10]
18b4f141c	add x29,sp,#0x10
18b4f1420	adrp x8,0x1eb4c8000
18b4f1424	ldr x8,[x8, #0x510]
18b4f1428	str xzr,[x20, x8#0x0]
18b4f142c	adrp x8,0x1eb4c8000
18b4f1430	ldr x8,[x8, #0x470]
18b4f1434	str xzr,[x20, x8#0x0]
18b4f1438	adrp x8,0x1eb4c8000
18b4f143c	ldr x8,[x8, #0x468]
18b4f1440	str xzr,[x20, x8#0x0]
18b4f1444	adrp x8,0x1eb4c8000
18b4f1448	ldr x8,[x8, #0x518]
18b4f144c	add x9,x20,x8
18b4f1450	movi v0.2D,#0x0
18b4f1454	stp q0,q0,[x9]
18b4f1458	mov w8,#0x1
18b4f145c	strb w8,[x9, #0x20]
18b4f1460	adrp x9,0x1eb4c8000
18b4f1464	ldr x9,[x9, #0x478]
18b4f1468	str xzr,[x20, x9#0x0]
18b4f146c	adrp x9,0x1eb4c8000
18b4f1470	ldr x9,[x9, #0x480]
18b4f1474	str xzr,[x20, x9#0x0]
18b4f1478	adrp x9,0x1eb4c8000
18b4f147c	ldr x9,[x9, #0x4e8]
18b4f1480	strb wzr,[x20, x9]
18b4f1484	adrp x9,0x1eb4c8000
18b4f1488	ldr x9,[x9, #0x488]
18b4f148c	add x10,x20,x9
18b4f1490	stp q0,q0,[x10]
18b4f1494	adrp x9,0x1eb4c8000
18b4f1498	ldr x9,[x9, #0x498]
18b4f149c	add x10,x20,x9
18b4f14a0	stp q0,q0,[x10]
18b4f14a4	adrp x9,0x1eb4c8000
18b4f14a8	ldr x9,[x9, #0x4a0]
18b4f14ac	add x10,x20,x9
18b4f14b0	stp q0,q0,[x10]
18b4f14b4	adrp x9,0x1eb4c8000
18b4f14b8	ldr x9,[x9, #0x4a8]
18b4f14bc	add x10,x20,x9
18b4f14c0	stp q0,q0,[x10]
18b4f14c4	adrp x9,0x1eb4c8000
18b4f14c8	ldr x9,[x9, #0x4b0]
18b4f14cc	add x10,x20,x9
18b4f14d0	stp q0,q0,[x10]
18b4f14d4	adrp x9,0x1eb4c8000
18b4f14d8	ldr x9,[x9, #0x4b8]
18b4f14dc	add x10,x20,x9
18b4f14e0	stp q0,q0,[x10]
18b4f14e4	adrp x9,0x1eb4c8000
18b4f14e8	ldr x9,[x9, #0x4c0]
18b4f14ec	add x10,x20,x9
18b4f14f0	stp q0,q0,[x10]
18b4f14f4	adrp x9,0x1eb4c8000
18b4f14f8	ldr x9,[x9, #0x460]
18b4f14fc	add x10,x20,x9
18b4f1500	str xzr,[x10]
18b4f1504	strb w8,[x10, #0x8]
18b4f1508	adrp x8,0x1eb4c8000
18b4f150c	ldr x8,[x8, #0x458]
18b4f1510	str xzr,[x20, x8#0x0]
18b4f1514	adrp x8,0x1eb4c8000
18b4f1518	ldr x8,[x8, #0x4e0]
18b4f151c	str xzr,[x20, x8#0x0]
18b4f1520	adrp x8,0x1eb4c8000
18b4f1524	ldr x8,[x8, #0x4d0]
18b4f1528	add x9,x20,x8
18b4f152c	stp xzr,xzr,[x9]
18b4f1530	adrp x8,0x1eb4c8000
18b4f1534	ldr x8,[x8, #0x4d8]
18b4f1538	str xzr,[x20, x8#0x0]
18b4f153c	adrp x8,0x1eb4c8000
18b4f1540	ldr x8,[x8, #0x4f8]
18b4f1544	strb wzr,[x20, x8]
18b4f1548	adrp x8,0x1eb4c8000
18b4f154c	ldr x8,[x8, #0x450]
18b4f1550	adrp x9,0x1e01ca000
18b4f1554	ldr x9,[x9, #0x340]
18b4f1558	str x9,[x20, x8#0x0]
18b4f155c	adrp x8,0x1eb4c8000
18b4f1560	ldr x8,[x8, #0x4c8]
18b4f1564	str xzr,[x20, x8#0x0]
18b4f1568	bl 0x18b4f1600
18b4f156c	adrp x8,0x1e073d000
18b4f1570	ldr x1,[x8, #0xcb8]
18b4f1574	stp x20,x0,[sp]
18b4f1578	mov x0,sp
18b4f157c	bl 0x190108ea0
18b4f1580	ldp x29,x30,[sp, #0x10]
18b4f1584	add sp,sp,#0x20
18b4f1588	retab
