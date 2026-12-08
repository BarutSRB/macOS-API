18b4f1760	ldr x8,[x20]
18b4f1764	adrp x9,0x1e01ca000
18b4f1768	ldr x9,[x9, #0x3c0]
18b4f176c	ldr x9,[x9]
18b4f1770	and x16,x9,x8
18b4f1774	mov x17,x20
18b4f1778	movk x17,#0x6ae1, LSL #48
18b4f177c	autda x16,x17
18b4f1780	mov x17,#0x2e0
18b4f1784	add x16,x16,x17
18b4f1788	ldr x0,[x16]
18b4f178c	movk x16,#0x21ce, LSL #48
18b4f1790	braa x0,x16
