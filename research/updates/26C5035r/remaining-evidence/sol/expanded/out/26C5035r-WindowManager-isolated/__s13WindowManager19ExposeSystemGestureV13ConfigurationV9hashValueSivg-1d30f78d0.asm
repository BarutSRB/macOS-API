1d30f78d0	pacibsp
1d30f78d4	sub sp,sp,#0xa0
1d30f78d8	stp d9,d8,[sp, #0x50]
1d30f78dc	stp x24,x23,[sp, #0x60]
1d30f78e0	stp x22,x21,[sp, #0x70]
1d30f78e4	stp x20,x19,[sp, #0x80]
1d30f78e8	stp x29,x30,[sp, #0x90]
1d30f78ec	add x29,sp,#0x90
1d30f78f0	ldrb w21,[x20]
1d30f78f4	ldrb w22,[x20, #0x1]
1d30f78f8	ldr x19,[x20, #0x8]
1d30f78fc	ldrb w24,[x20, #0x10]
1d30f7900	ldp d9,d8,[x20, #0x18]
1d30f7904	ldrb w23,[x20, #0x28]
1d30f7908	add x8,sp,#0x8
1d30f790c	mov x0,#0x0
1d30f7910	bl 0x1d80ea6f0
1d30f7914	add x20,sp,#0x8
1d30f7918	mov x0,x21
1d30f791c	bl 0x1d80ebc40
1d30f7920	add x20,sp,#0x8
1d30f7924	mov x0,x22
1d30f7928	bl 0x1d80ebc40
1d30f792c	add x20,sp,#0x8
1d30f7930	cmp w24,#0x1
1d30f7934	b.ne 0x1d30f7944
1d30f7938	mov w0,#0x0
1d30f793c	bl 0x1d80ebc50
1d30f7940	b 0x1d30f7958
1d30f7944	mov w0,#0x1
1d30f7948	bl 0x1d80ebc50
1d30f794c	add x20,sp,#0x8
1d30f7950	mov x0,x19
1d30f7954	bl 0x1d80ebc40
1d30f7958	add x20,sp,#0x8
1d30f795c	cmp w23,#0x1
1d30f7960	b.ne 0x1d30f7970
1d30f7964	mov w0,#0x0
1d30f7968	bl 0x1d80ebc50
1d30f796c	b 0x1d30f7990
1d30f7970	mov w0,#0x1
1d30f7974	bl 0x1d80ebc50
1d30f7978	add x0,sp,#0x8
1d30f797c	mov v0.16B,v9.16B
1d30f7980	bl 0x1d80f6a40
1d30f7984	add x0,sp,#0x8
1d30f7988	mov v0.16B,v8.16B
1d30f798c	bl 0x1d80f6a40
1d30f7990	add x20,sp,#0x8
1d30f7994	bl 0x1d80ea700
1d30f7998	ldp x29,x30,[sp, #0x90]
1d30f799c	ldp x20,x19,[sp, #0x80]
1d30f79a0	ldp x22,x21,[sp, #0x70]
1d30f79a4	ldp x24,x23,[sp, #0x60]
1d30f79a8	ldp d9,d8,[sp, #0x50]
1d30f79ac	add sp,sp,#0xa0
1d30f79b0	retab
