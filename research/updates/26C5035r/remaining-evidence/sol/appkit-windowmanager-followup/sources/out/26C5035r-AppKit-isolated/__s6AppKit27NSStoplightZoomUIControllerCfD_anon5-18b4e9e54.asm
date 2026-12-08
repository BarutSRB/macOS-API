18b4e9e54	pacibsp
18b4e9e58	sub sp,sp,#0xa0
18b4e9e5c	stp x28,x27,[sp, #0x40]
18b4e9e60	stp x26,x25,[sp, #0x50]
18b4e9e64	stp x24,x23,[sp, #0x60]
18b4e9e68	stp x22,x21,[sp, #0x70]
18b4e9e6c	stp x20,x19,[sp, #0x80]
18b4e9e70	stp x29,x30,[sp, #0x90]
18b4e9e74	add x29,sp,#0x90
18b4e9e78	mov x19,x20
18b4e9e7c	mov x21,x1
18b4e9e80	mov x22,x0
18b4e9e84	bl 0x19008f130
18b4e9e88	mov x23,x0
18b4e9e8c	adrp x8,0x1eb4c8000
18b4e9e90	ldr x25,[x8, #0x470]
18b4e9e94	ldr x0,[x20, x25#0x0]
18b4e9e98	cbz x0,0x18b4e9f2c
18b4e9e9c	bl 0x190068430
18b4e9ea0	mov x29,x29
18b4e9ea4	bl 0x190108f50
18b4e9ea8	cbz x0,0x18b4e9f2c
18b4e9eac	mov x20,x0
18b4e9eb0	mov w2,#0x2
18b4e9eb4	bl 0x1900855a0
18b4e9eb8	mov x29,x29
18b4e9ebc	bl 0x190108f50
18b4e9ec0	mov x24,x0
18b4e9ec4	mov x0,x20
18b4e9ec8	bl 0x190108f10
18b4e9ecc	cbz x24,0x18b4e9f2c
18b4e9ed0	mov x0,x24
18b4e9ed4	bl 0x1900470c0
18b4e9ed8	mov x29,x29
18b4e9edc	bl 0x190108f50
18b4e9ee0	mov x20,x0
18b4e9ee4	mov x0,x24
18b4e9ee8	bl 0x190108f10
18b4e9eec	cbz x20,0x18b4e9f2c
18b4e9ef0	adrp x8,0x1e0770000
18b4e9ef4	ldr x0,[x8, #0xb58]
18b4e9ef8	bl 0x190108ef0
18b4e9efc	mov x1,x0
18b4e9f00	mov x0,x20
18b4e9f04	bl 0x1901097b0
18b4e9f08	cbz x0,0x18b4e9f24
18b4e9f0c	bl 0x190069140
18b4e9f10	mov x24,x0
18b4e9f14	mov x0,x20
18b4e9f18	bl 0x190108f10
18b4e9f1c	tbz w24,#0x0,0x18b4e9f2c
18b4e9f20	b 0x18b4ea370
18b4e9f24	mov x0,x20
18b4e9f28	bl 0x190108f10
18b4e9f2c	adrp x8,0x1eb4c8000
18b4e9f30	ldr x26,[x8, #0x468]
18b4e9f34	ldr x8,[x19, x26#0x0]
18b4e9f38	cbz x8,0x18b4e9f48
18b4e9f3c	ldr x0,[x19, x25#0x0]
18b4e9f40	cbnz x0,0x18b4e9f5c
18b4e9f44	b 0x18b4ea370
18b4e9f48	mov x0,x22
18b4e9f4c	mov x20,x19
18b4e9f50	bl 0x18b4f1ec4
18b4e9f54	ldr x0,[x19, x25#0x0]
18b4e9f58	cbz x0,0x18b4ea370
18b4e9f5c	bl 0x190108f20
18b4e9f60	mov x24,x0
18b4e9f64	bl 0x1900605a0
18b4e9f68	tbz w0,#0x0,0x18b4e9fa0
18b4e9f6c	mov x0,x24
18b4e9f70	ldp x29,x30,[sp, #0x90]
18b4e9f74	ldp x20,x19,[sp, #0x80]
18b4e9f78	ldp x22,x21,[sp, #0x70]
18b4e9f7c	ldp x24,x23,[sp, #0x60]
18b4e9f80	ldp x26,x25,[sp, #0x50]
18b4e9f84	ldp x28,x27,[sp, #0x40]
18b4e9f88	add sp,sp,#0xa0
18b4e9f8c	autibsp
18b4e9f90	eor x16,x30,x30, LSL #0x1
18b4e9f94	tbz x16,#0x3e,0x18b4e9f9c
18b4e9f98	brk #0xc471
18b4e9f9c	b 0x190108f10
18b4e9fa0	mov x0,x22
18b4e9fa4	mov w2,#0x2
18b4e9fa8	bl 0x1900855a0
18b4e9fac	mov x29,x29
18b4e9fb0	bl 0x190108f50
18b4e9fb4	cbz x0,0x18b4ea004
18b4e9fb8	mov x25,x0
18b4e9fbc	bl 0x1900470c0
18b4e9fc0	mov x29,x29
18b4e9fc4	bl 0x190108f50
18b4e9fc8	mov x20,x0
18b4e9fcc	mov x0,x25
18b4e9fd0	bl 0x190108f10
18b4e9fd4	cbz x20,0x18b4ea004
18b4e9fd8	adrp x8,0x1e0770000
18b4e9fdc	ldr x0,[x8, #0xb58]
18b4e9fe0	bl 0x190108ef0
18b4e9fe4	mov x1,x0
18b4e9fe8	mov x0,x20
18b4e9fec	bl 0x1901097b0
18b4e9ff0	cbz x0,0x18b4e9ffc
18b4e9ff4	mov w2,#0x0
18b4e9ff8	bl 0x19007c060
18b4e9ffc	mov x0,x20
18b4ea000	bl 0x190108f10
18b4ea004	ldr x8,[x19, x26#0x0]
18b4ea008	cbz x8,0x18b4ea05c
18b4ea00c	adrp x9,0x1eb4c8000
18b4ea010	ldr x9,[x9, #0x4f0]
18b4ea014	ldr x0,[x8, x9#0x0]
18b4ea018	cbz x0,0x18b4ea05c
18b4ea01c	bl 0x1900470c0
18b4ea020	mov x29,x29
18b4ea024	bl 0x190108f50
18b4ea028	cbz x0,0x18b4ea05c
18b4ea02c	mov x20,x0
18b4ea030	adrp x8,0x1e0770000
18b4ea034	ldr x0,[x8, #0xb58]
18b4ea038	bl 0x190108ef0
18b4ea03c	mov x1,x0
18b4ea040	mov x0,x20
18b4ea044	bl 0x1901097b0
18b4ea048	cbz x0,0x18b4ea054
18b4ea04c	mov w2,#0x0
18b4ea050	bl 0x19007c060
18b4ea054	mov x0,x20
18b4ea058	bl 0x190108f10
18b4ea05c	mov x0,x22
18b4ea060	bl 0x18b4f19b0
18b4ea064	mov x0,x24
18b4ea068	mov w2,#0x1
18b4ea06c	mov w3,#0x0
18b4ea070	bl 0x190077f00
18b4ea074	mov x0,x22
18b4ea078	mov x2,x24
18b4ea07c	mov w3,#0x1
18b4ea080	bl 0x1900403d0
18b4ea084	mov x0,x22
18b4ea088	bl 0x1900864a0
18b4ea08c	tbz w0,#0xe,0x18b4ea168
18b4ea090	adrp x8,0x1eb4c8000
18b4ea094	ldr x8,[x8, #0x460]
18b4ea098	add x9,x19,x8
18b4ea09c	ldrb w8,[x9, #0x8]
18b4ea0a0	cmp w8,#0x1
18b4ea0a4	b.ne 0x18b4ea168
18b4ea0a8	adrp x8,0x1e076f000
18b4ea0ac	ldr x0,[x8, #0x968]
18b4ea0b0	bl 0x190108ef0
18b4ea0b4	mov x20,x0
18b4ea0b8	adrp x0,0x1e2828000
18b4ea0bc	add x0,x0,#0xbf0
18b4ea0c0	mov w1,#0x18
18b4ea0c4	mov w2,#0x7
18b4ea0c8	bl 0x190109580
18b4ea0cc	mov x25,x0
18b4ea0d0	add x0,x0,#0x10
18b4ea0d4	mov x1,x19
18b4ea0d8	bl 0x190109cd0
18b4ea0dc	adrp x16,0x18b4f2000
18b4ea0e0	add x16,x16,#0x8f8
18b4ea0e4	mov x17,#0x4a6e
18b4ea0e8	pacia x16,x17
18b4ea0ec	stp x16,x25,[sp, #0x30]
18b4ea0f0	add x8,sp,#0x10
18b4ea0f4	adrp x16,0x1e01cb000
18b4ea0f8	ldr x16,[x16, #0xd48]
18b4ea0fc	mov x17,x8
18b4ea100	movk x17,#0x6ae1, LSL #48
18b4ea104	pacda x16,x17
18b4ea108	str x16,[sp, #0x10]
18b4ea10c	adrp x9,0x18b7df000
18b4ea110	ldr d0,[x9, #0xb60]
18b4ea114	str d0,[sp, #0x18]
18b4ea118	add x8,x8,#0x10
18b4ea11c	adrp x16,0x18b4ed000
18b4ea120	add x16,x16,#0x574
18b4ea124	pacia x16,x8
18b4ea128	adrp x8,0x1e2829000
18b4ea12c	add x8,x8,#0x30
18b4ea130	stp x16,x8,[sp, #0x20]
18b4ea134	add x0,sp,#0x10
18b4ea138	bl 0x190107030
18b4ea13c	mov x25,x0
18b4ea140	ldr x0,[sp, #0x38]
18b4ea144	bl 0x190109b00
18b4ea148	mov x0,x20
18b4ea14c	mov w2,#0x1
18b4ea150	mov w3,#0x1
18b4ea154	mov x4,#0x0
18b4ea158	mov x5,x25
18b4ea15c	bl 0x1900282f0
18b4ea160	mov x0,x25
18b4ea164	bl 0x190107060
18b4ea168	mov x0,x22
18b4ea16c	bl 0x19003da80
18b4ea170	mov x29,x29
18b4ea174	bl 0x190108f50
18b4ea178	mov x25,x0
18b4ea17c	adrp x1,0x1ed99b000
18b4ea180	add x1,x1,#0xe40
18b4ea184	adrp x2,0x1e0770000
18b4ea188	add x2,x2,#0x5d8
18b4ea18c	mov x0,#0x0
18b4ea190	bl 0x18b223a9c
18b4ea194	mov x20,x0
18b4ea198	mov x0,x25
18b4ea19c	mov x1,x22
18b4ea1a0	bl 0x1900fd350
18b4ea1a4	mov x20,x0
18b4ea1a8	mov x0,x25
18b4ea1ac	bl 0x190108f10
18b4ea1b0	tbnz w20,#0x0,0x18b4ea344
18b4ea1b4	adrp x8,0x1e2829000
18b4ea1b8	add x8,x8,#0x108
18b4ea1bc	str x8,[sp, #0x28]
18b4ea1c0	bl 0x18b4f28a4
18b4ea1c4	str x0,[sp, #0x30]
18b4ea1c8	add x0,sp,#0x10
18b4ea1cc	bl 0x1900f76d0
18b4ea1d0	mov x20,x0
18b4ea1d4	add x0,sp,#0x10
18b4ea1d8	bl 0x18b224828
18b4ea1dc	tbz w20,#0x0,0x18b4ea344
18b4ea1e0	adrp x20,0x1e01ca000
18b4ea1e4	ldr x20,[x20, #0x340]
18b4ea1e8	str x20,[sp, #0x10]
18b4ea1ec	mov x0,x22
18b4ea1f0	bl 0x19003daf0
18b4ea1f4	mov x29,x29
18b4ea1f8	bl 0x190108f50
18b4ea1fc	adrp x27,0x1e0171000
18b4ea200	cbz x0,0x18b4ea258
18b4ea204	mov x25,x0
18b4ea208	bl 0x19004a650
18b4ea20c	mov x20,x0
18b4ea210	ldr x0,[x27, #0xd00]
18b4ea214	bl 0x190108cd0
18b4ea218	mov x2,x20
18b4ea21c	bl 0x19005c570
18b4ea220	mov x26,x0
18b4ea224	add x20,sp,#0x10
18b4ea228	bl 0x1900fc9e0
18b4ea22c	ldr x8,[sp, #0x10]
18b4ea230	and x8,x8,#0xffffffffffffff8
18b4ea234	ldp x0,x8,[x8, #0x10]
18b4ea238	cmp x0,x8, LSR #0x1
18b4ea23c	b.cs 0x18b4ea394
18b4ea240	add x20,sp,#0x10
18b4ea244	mov x1,x26
18b4ea248	bl 0x1900fcad0
18b4ea24c	mov x0,x25
18b4ea250	bl 0x190108f10
18b4ea254	ldr x20,[sp, #0x10]
18b4ea258	mov x0,x24
18b4ea25c	bl 0x19003daf0
18b4ea260	mov x29,x29
18b4ea264	bl 0x190108f50
18b4ea268	cbz x0,0x18b4ea2c0
18b4ea26c	mov x25,x0
18b4ea270	bl 0x19004a650
18b4ea274	mov x20,x0
18b4ea278	ldr x0,[x27, #0xd00]
18b4ea27c	bl 0x190108cd0
18b4ea280	mov x2,x20
18b4ea284	bl 0x19005c570
18b4ea288	mov x26,x0
18b4ea28c	add x20,sp,#0x10
18b4ea290	bl 0x1900fc9e0
18b4ea294	ldr x8,[sp, #0x10]
18b4ea298	and x8,x8,#0xffffffffffffff8
18b4ea29c	ldp x0,x8,[x8, #0x10]
18b4ea2a0	cmp x0,x8, LSR #0x1
18b4ea2a4	b.cs 0x18b4ea3bc
18b4ea2a8	add x20,sp,#0x10
18b4ea2ac	mov x1,x26
18b4ea2b0	bl 0x1900fcad0
18b4ea2b4	mov x0,x25
18b4ea2b8	bl 0x190108f10
18b4ea2bc	ldr x20,[sp, #0x10]
18b4ea2c0	mov x0,x22
18b4ea2c4	bl 0x190070990
18b4ea2c8	mov x29,x29
18b4ea2cc	bl 0x190108f50
18b4ea2d0	cbz x0,0x18b4ea3e4
18b4ea2d4	mov x26,x0
18b4ea2d8	bl 0x19000d270
18b4ea2dc	mov x25,x0
18b4ea2e0	mov x0,x26
18b4ea2e4	bl 0x190108f10
18b4ea2e8	adrp x8,0x1e076f000
18b4ea2ec	ldr x0,[x8, #0x968]
18b4ea2f0	bl 0x190108ef0
18b4ea2f4	mov x26,x0
18b4ea2f8	adrp x1,0x1ed99b000
18b4ea2fc	add x1,x1,#0x780
18b4ea300	adrp x2,0x1e0171000
18b4ea304	add x2,x2,#0xd00
18b4ea308	mov x0,#0x0
18b4ea30c	bl 0x18b223a9c
18b4ea310	mov x1,x0
18b4ea314	mov x0,x20
18b4ea318	bl 0x1900fc9f0
18b4ea31c	tbnz x25,#0x3f,0x18b4ea390
18b4ea320	mov x27,x0
18b4ea324	mov x0,x26
18b4ea328	mov x2,x27
18b4ea32c	mov x3,x25
18b4ea330	bl 0x190003cc0
18b4ea334	mov x0,x20
18b4ea338	bl 0x1901095f0
18b4ea33c	mov x0,x27
18b4ea340	bl 0x190108f10
18b4ea344	cmp x23,#0x1
18b4ea348	cset w23,eq
18b4ea34c	mov x0,x22
18b4ea350	mov x20,x19
18b4ea354	bl 0x18b4ee7c4
18b4ea358	mov x0,x22
18b4ea35c	mov x1,x23
18b4ea360	mov x2,x21
18b4ea364	bl 0x18b4eea60
18b4ea368	mov x0,x24
18b4ea36c	bl 0x190108f10
18b4ea370	ldp x29,x30,[sp, #0x90]
18b4ea374	ldp x20,x19,[sp, #0x80]
18b4ea378	ldp x22,x21,[sp, #0x70]
18b4ea37c	ldp x24,x23,[sp, #0x60]
18b4ea380	ldp x26,x25,[sp, #0x50]
18b4ea384	ldp x28,x27,[sp, #0x40]
18b4ea388	add sp,sp,#0xa0
18b4ea38c	retab
18b4ea390	brk #0x1
18b4ea394	cmp x8,#0x1
18b4ea398	cset w8,hi
18b4ea39c	add x1,x0,#0x1
18b4ea3a0	add x20,sp,#0x10
18b4ea3a4	str x0,[sp, #0x8]
18b4ea3a8	mov x0,x8
18b4ea3ac	mov w2,#0x1
18b4ea3b0	bl 0x1900fca70
18b4ea3b4	ldr x0,[sp, #0x8]
18b4ea3b8	b 0x18b4ea240
18b4ea3bc	cmp x8,#0x1
18b4ea3c0	cset w8,hi
18b4ea3c4	add x1,x0,#0x1
18b4ea3c8	add x20,sp,#0x10
18b4ea3cc	mov x27,x0
18b4ea3d0	mov x0,x8
18b4ea3d4	mov w2,#0x1
18b4ea3d8	bl 0x1900fca70
18b4ea3dc	mov x0,x27
18b4ea3e0	b 0x18b4ea2a8
18b4ea3e4	brk #0x1
