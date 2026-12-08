18b4f17fc	ldr x8,[x20]
18b4f1800	adrp x9,0x1e01ca000
18b4f1804	ldr x9,[x9, #0x3c0]
18b4f1808	ldr x9,[x9]
18b4f180c	and x16,x9,x8
18b4f1810	mov x17,x20
18b4f1814	movk x17,#0x6ae1, LSL #48
18b4f1818	autda x16,x17
18b4f181c	mov x17,#0x318
18b4f1820	add x16,x16,x17
18b4f1824	ldr x1,[x16]
18b4f1828	movk x16,#0x5edf, LSL #48
18b4f182c	braa x1,x16
