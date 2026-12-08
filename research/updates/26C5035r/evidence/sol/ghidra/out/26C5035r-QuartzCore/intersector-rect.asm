18dfb5bc4	cbz x0,0x18dfb5bf8
18dfb5bc8	ldp x8,x9,[x0]
18dfb5bcc	cmp x9,x8
18dfb5bd0	b.eq 0x18dfb5bf8
18dfb5bd4	ldr h0,[x8]
18dfb5bd8	ucvtf d0,d0
18dfb5bdc	ldr h1,[x8, #0x2]
18dfb5be0	ucvtf d1,d1
18dfb5be4	ldr h2,[x8, #0x4]
18dfb5be8	ucvtf d2,d2
18dfb5bec	ldr h3,[x8, #0x6]
18dfb5bf0	ucvtf d3,d3
18dfb5bf4	ret
18dfb5bf8	adrp x8,0x1e0164000
18dfb5bfc	ldr x8,[x8, #0xd78]
18dfb5c00	ldp d0,d1,[x8]
18dfb5c04	ldp d2,d3,[x8, #0x10]
18dfb5c08	ret
