1003ddf74	pacibsp
1003ddf78	stp x26,x25,[sp, #-0x50]!
1003ddf7c	stp x24,x23,[sp, #0x10]
1003ddf80	stp x22,x21,[sp, #0x20]
1003ddf84	stp x20,x19,[sp, #0x30]
1003ddf88	stp x29,x30,[sp, #0x40]
1003ddf8c	add x29,sp,#0x40
1003ddf90	mov x19,x5
1003ddf94	mov x21,x3
1003ddf98	mov x22,x2
1003ddf9c	mov x23,x1
1003ddfa0	and w25,w4,#0xff
1003ddfa4	mov x0,#0x0
1003ddfa8	bl 0x1001cf99c
1003ddfac	mov x1,x0
1003ddfb0	bl 0x100014444
1003ddfb4	movk x17,#0x2e3f, LSL #48
1003ddfb8	autda x16,x17
1003ddfbc	ldr x8,[x16, #0x40]
1003ddfc0	mov x9,x8
1003ddfc4	adrp x17,0x1005df000
1003ddfc8	add x17,x17,#0x968
1003ddfcc	ldr x16,[x17]
1003ddfd0	blraa x16,x17
1003ddfd4	bl 0x10001409c
1003ddfd8	sub x24,x9,x8
1003ddfdc	mov sp,x24
1003ddfe0	cmp w25,#0x1
1003ddfe4	cset w8,eq
1003ddfe8	csel x9,xzr,x22,eq
1003ddfec	csel x10,xzr,x21,eq
1003ddff0	str x23,[x24]
1003ddff4	stp x9,x10,[x24, #0x10]
1003ddff8	strb w8,[x24, #0x20]
1003ddffc	strb w19,[x24, #0x21]
1003de000	mov x0,x24
1003de004	mov w2,#0x1b
1003de008	bl 0x1004a172c
1003de00c	mov x0,x23
1003de010	bl 0x1004a16ac
1003de014	mov x0,x24
1003de018	bl 0x1003c81e4
1003de01c	bl 0x1003df3dc
1003de020	mov x0,x24
1003de024	bl 0x1003df15c
1003de028	sub sp,x29,#0x40
1003de02c	ldp x29,x30,[sp, #0x40]
1003de030	ldp x20,x19,[sp, #0x30]
1003de034	ldp x22,x21,[sp, #0x20]
1003de038	ldp x24,x23,[sp, #0x10]
1003de03c	ldp x26,x25,[sp], #0x50
1003de040	retab
