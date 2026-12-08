18b4f1864	ldr x8,[x20]
18b4f1868	adrp x9,0x1e01ca000
18b4f186c	ldr x9,[x9, #0x3c0]
18b4f1870	ldr x9,[x9]
18b4f1874	and x16,x9,x8
18b4f1878	mov x17,x20
18b4f187c	movk x17,#0x6ae1, LSL #48
18b4f1880	autda x16,x17
18b4f1884	mov x17,#0x378
18b4f1888	add x16,x16,x17
18b4f188c	ldr x0,[x16]
18b4f1890	movk x16,#0x4fb4, LSL #48
18b4f1894	braa x0,x16
