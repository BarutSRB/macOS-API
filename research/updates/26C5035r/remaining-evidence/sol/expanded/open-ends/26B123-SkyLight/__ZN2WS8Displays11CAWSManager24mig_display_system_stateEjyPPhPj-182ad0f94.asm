182ad0f94	pacibsp
182ad0f98	sub sp,sp,#0x80
182ad0f9c	stp x26,x25,[sp, #0x30]
182ad0fa0	stp x24,x23,[sp, #0x40]
182ad0fa4	stp x22,x21,[sp, #0x50]
182ad0fa8	stp x20,x19,[sp, #0x60]
182ad0fac	stp x29,x30,[sp, #0x70]
182ad0fb0	add x29,sp,#0x70
182ad0fb4	mov x22,x0
182ad0fb8	adrp x8,0x1e01cc000
182ad0fbc	ldr x8,[x8, #0x7f0]
182ad0fc0	ldr x8,[x8]
182ad0fc4	str x8,[sp, #0x28]
182ad0fc8	mov w0,#0x3e8
182ad0fcc	cbz x3,0x182ad136c
182ad0fd0	mov x19,x4
182ad0fd4	cbz x4,0x182ad136c
182ad0fd8	mov x20,x3
182ad0fdc	ldr x25,[x22, #0x398]
182ad0fe0	cbz x2,0x182ad0ffc
182ad0fe4	cmp x2,x25
182ad0fe8	b.ne 0x182ad0ffc
182ad0fec	mov w0,#0x0
182ad0ff0	str xzr,[x20]
182ad0ff4	str wzr,[x19]
182ad0ff8	b 0x182ad136c
182ad0ffc	ldr x16,[x22]
182ad1000	mov x17,x22
182ad1004	movk x17,#0x80ec, LSL #48
182ad1008	autda x16,x17
182ad100c	mov x17,#0x778
182ad1010	add x16,x16,x17
182ad1014	ldr x8,[x16]
182ad1018	mov x0,x22
182ad101c	movk x16,#0x6bd4, LSL #48
182ad1020	blraa x8,x16
182ad1024	mov x21,x0
182ad1028	ldr x8,[x0, #0x140]
182ad102c	cmp x25,x8
182ad1030	b.eq 0x182ad1308
182ad1034	stp xzr,xzr,[sp]
182ad1038	str xzr,[sp, #0x10]
182ad103c	mov x0,sp
182ad1040	mov w1,#0x4
182ad1044	bl 0x1828dd344
182ad1048	ldr x8,[sp]
182ad104c	str wzr,[x8]
182ad1050	ldr x23,[x22, #0x398]
182ad1054	ldp x9,x8,[sp]
182ad1058	sub x24,x8,x9
182ad105c	mov x0,sp
182ad1060	add x1,x24,#0x8
182ad1064	bl 0x1828dd344
182ad1068	ldr x8,[sp]
182ad106c	str x23,[x8, x24#0x0]
182ad1070	mov x0,x22
182ad1074	bl 0x182abb88c
182ad1078	mov x23,x0
182ad107c	ldr x8,[x0, #0xf0]
182ad1080	ldr w24,[x8, #0x4]
182ad1084	ldp x9,x8,[sp]
182ad1088	sub x26,x8,x9
182ad108c	mov x0,sp
182ad1090	add x1,x26,#0x4
182ad1094	bl 0x1828dd344
182ad1098	ldr x8,[sp]
182ad109c	str w24,[x8, x26#0x0]
182ad10a0	ldr x8,[x23, #0xf0]
182ad10a4	ldr w24,[x8, #0x8]
182ad10a8	ldp x9,x8,[sp]
182ad10ac	sub x26,x8,x9
182ad10b0	mov x0,sp
182ad10b4	add x1,x26,#0x4
182ad10b8	bl 0x1828dd344
182ad10bc	ldr x8,[sp]
182ad10c0	str w24,[x8, x26#0x0]
182ad10c4	ldr x8,[x23, #0xf0]
182ad10c8	ldrb w24,[x8, #0x14]
182ad10cc	ldp x9,x8,[sp]
182ad10d0	sub x26,x8,x9
182ad10d4	mov x0,sp
182ad10d8	add x1,x26,#0x4
182ad10dc	bl 0x1828dd344
182ad10e0	ldr x8,[sp]
182ad10e4	str w24,[x8, x26#0x0]
182ad10e8	ldr x8,[x23, #0xf0]
182ad10ec	ldrb w9,[x8, #0x16]
182ad10f0	tbz w9,#0x0,0x182ad10fc
182ad10f4	mov w24,#0x1
182ad10f8	b 0x182ad1104
182ad10fc	ldrb w8,[x8, #0x15]
182ad1100	lsl w24,w8,#0x1
182ad1104	ldp x9,x8,[sp]
182ad1108	sub x26,x8,x9
182ad110c	mov x0,sp
182ad1110	add x1,x26,#0x4
182ad1114	bl 0x1828dd344
182ad1118	ldr x8,[sp]
182ad111c	str w24,[x8, x26#0x0]
182ad1120	ldr x8,[x23, #0xf0]
182ad1124	ldr w23,[x8, #0x18]
182ad1128	ldp x9,x8,[sp]
182ad112c	sub x24,x8,x9
182ad1130	mov x0,sp
182ad1134	add x1,x24,#0x4
182ad1138	bl 0x1828dd344
182ad113c	ldr x8,[sp]
182ad1140	str w23,[x8, x24#0x0]
182ad1144	mov x0,x22
182ad1148	bl 0x182acae1c
182ad114c	mov x23,x0
182ad1150	cmp x0,#0x0
182ad1154	cset w24,ne
182ad1158	ldp x9,x8,[sp]
182ad115c	sub x26,x8,x9
182ad1160	mov x0,sp
182ad1164	add x1,x26,#0x1
182ad1168	bl 0x1828dd344
182ad116c	ldr x8,[sp]
182ad1170	strb w24,[x8, x26]
182ad1174	cbz x23,0x182ad1198
182ad1178	orr x8,xzr,#-0x5555555555555556
182ad117c	stp x8,x8,[sp, #0x18]
182ad1180	add x2,sp,#0x18
182ad1184	mov x0,x23
182ad1188	bl 0x18800bf50
182ad118c	mov x0,sp
182ad1190	add x1,sp,#0x18
182ad1194	bl 0x1828dd024
182ad1198	mov x23,x22
182ad119c	movk x23,#0x80ec, LSL #48
182ad11a0	ldr x16,[x22]
182ad11a4	autda x16,x23
182ad11a8	ldr x8,[x16, #0x58]!
182ad11ac	mov x0,x22
182ad11b0	movk x16,#0x3690, LSL #48
182ad11b4	blraa x8,x16
182ad11b8	ldp x26,x24,[x0]
182ad11bc	ldr x16,[x22]
182ad11c0	autda x16,x23
182ad11c4	ldr x8,[x16, #0x98]!
182ad11c8	mov x0,x22
182ad11cc	movk x16,#0xdf57, LSL #48
182ad11d0	blraa x8,x16
182ad11d4	sub x8,x24,x26
182ad11d8	lsr x8,x8,#0x4
182ad11dc	ldp x10,x9,[x0]
182ad11e0	sub x9,x9,x10
182ad11e4	lsr x9,x9,#0x4
182ad11e8	add w24,w9,w8
182ad11ec	ldp x9,x8,[sp]
182ad11f0	sub x26,x8,x9
182ad11f4	mov x0,sp
182ad11f8	add x1,x26,#0x4
182ad11fc	bl 0x1828dd344
182ad1200	ldr x8,[sp]
182ad1204	str w24,[x8, x26#0x0]
182ad1208	ldr x16,[x22]
182ad120c	autda x16,x23
182ad1210	ldr x8,[x16, #0x58]!
182ad1214	mov x0,x22
182ad1218	movk x16,#0x3690, LSL #48
182ad121c	blraa x8,x16
182ad1220	ldp x24,x26,[x0]
182ad1224	cmp x24,x26
182ad1228	b.eq 0x182ad123c
182ad122c	ldr x1,[x24], #0x10
182ad1230	mov x0,sp
182ad1234	bl 0x182ace300
182ad1238	b 0x182ad1224
182ad123c	ldr x16,[x22]
182ad1240	autda x16,x23
182ad1244	ldr x8,[x16, #0x98]!
182ad1248	mov x0,x22
182ad124c	movk x16,#0xdf57, LSL #48
182ad1250	blraa x8,x16
182ad1254	ldp x22,x23,[x0]
182ad1258	cmp x22,x23
182ad125c	b.eq 0x182ad1270
182ad1260	ldr x1,[x22], #0x10
182ad1264	mov x0,sp
182ad1268	bl 0x182ace300
182ad126c	b 0x182ad1258
182ad1270	ldp x23,x8,[sp]
182ad1274	subs x24,x8,x23
182ad1278	b.eq 0x182ad12b0
182ad127c	b.mi 0x182ad13d0
182ad1280	mov x1,#0x4924
182ad1284	movk x1,#0x7777, LSL #16
182ad1288	movk x1,#0xc00, LSL #32
182ad128c	movk x1,#0x100, LSL #48
182ad1290	mov x0,x24
182ad1294	bl 0x1880808a0
182ad1298	mov x22,x0
182ad129c	add x26,x0,x24
182ad12a0	mov x1,x23
182ad12a4	mov x2,x24
182ad12a8	bl 0x18806c560
182ad12ac	b 0x182ad12b8
182ad12b0	mov x22,#0x0
182ad12b4	mov x26,#0x0
182ad12b8	sub x1,x26,x22
182ad12bc	str x1,[x21, #0x150]
182ad12c0	ldr x0,[x21, #0x148]
182ad12c4	mov x2,#0x4924
182ad12c8	movk x2,#0x7777, LSL #16
182ad12cc	movk x2,#0x40, LSL #32
182ad12d0	movk x2,#0x100, LSL #48
182ad12d4	bl 0x18806c510
182ad12d8	str x0,[x21, #0x148]
182ad12dc	ldr x2,[x21, #0x150]
182ad12e0	mov x1,x22
182ad12e4	bl 0x18806c550
182ad12e8	str x25,[x21, #0x140]
182ad12ec	cbz x22,0x182ad12f8
182ad12f0	mov x0,x22
182ad12f4	bl 0x188080870
182ad12f8	ldr x0,[sp]
182ad12fc	cbz x0,0x182ad1308
182ad1300	str x0,[sp, #0x8]
182ad1304	bl 0x188080870
182ad1308	ldp x22,x21,[x21, #0x148]
182ad130c	adrp x8,0x1e01cc000
182ad1310	ldr x8,[x8, #0xa78]
182ad1314	ldr w0,[x8]
182ad1318	mov x1,x20
182ad131c	mov x2,x21
182ad1320	mov w3,#0x1
182ad1324	movk w3,#0x2a00, LSL #16
182ad1328	bl 0x188076be0
182ad132c	cbz w0,0x182ad1354
182ad1330	bl 0x18292fddc
182ad1334	adrp x8,0x1ed87c000
182ad1338	ldr x19,[x8, #0x10]
182ad133c	mov x0,x19
182ad1340	mov w1,#0x10
182ad1344	bl 0x1880770a0
182ad1348	cbnz w0,0x182ad13a0
182ad134c	mov w0,#0x3e8
182ad1350	b 0x182ad136c
182ad1354	ldr x0,[x20]
182ad1358	mov x1,x22
182ad135c	mov x2,x21
182ad1360	bl 0x18806c550
182ad1364	mov w0,#0x0
182ad1368	str w21,[x19]
182ad136c	ldr x8,[sp, #0x28]
182ad1370	adrp x9,0x1e01cc000
182ad1374	ldr x9,[x9, #0x7f0]
182ad1378	ldr x9,[x9]
182ad137c	cmp x9,x8
182ad1380	b.ne 0x182ad13cc
182ad1384	ldp x29,x30,[sp, #0x70]
182ad1388	ldp x20,x19,[sp, #0x60]
182ad138c	ldp x22,x21,[sp, #0x50]
182ad1390	ldp x24,x23,[sp, #0x40]
182ad1394	ldp x26,x25,[sp, #0x30]
182ad1398	add sp,sp,#0x80
182ad139c	retab
182ad13a0	strh wzr,[sp]
182ad13a4	adrp x0,0x182693000
182ad13a8	add x0,x0,#0x0
182ad13ac	adrp x3,0x182cd4000
182ad13b0	add x3,x3,#0xadd
182ad13b4	mov x4,sp
182ad13b8	mov x1,x19
182ad13bc	mov w2,#0x10
182ad13c0	mov w5,#0x2
182ad13c4	bl 0x188075f50
182ad13c8	b 0x182ad134c
182ad13cc	bl 0x18806c140
182ad13d0	bl 0x182c1286c
182ad13d4	mov x19,x0
182ad13d8	cbz x22,0x182ad13fc
182ad13dc	mov x0,x22
182ad13e0	bl 0x188080870
182ad13e4	b 0x182ad13fc
182ad13e8	mov x19,x0
182ad13ec	b 0x182ad140c
182ad13f0	b 0x182ad13f8
182ad13f4	b 0x182ad13f8
182ad13f8	mov x19,x0
182ad13fc	ldr x0,[sp]
182ad1400	cbz x0,0x182ad140c
182ad1404	str x0,[sp, #0x8]
182ad1408	bl 0x188080870
182ad140c	mov x0,x19
182ad1410	bl 0x18806c090
