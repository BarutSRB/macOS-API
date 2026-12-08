
/Users/barut/macOS-API-Research/snapshots/27.3-26C5035r-arm64e/Binaries/SkyLight:	file format mach-o arm64

Disassembly of section __TEXT,__text:

0000000182885e94 <__ConnectionsEquivalent>:
182885e94:     	cbz	x0, 0x182885eb4 <__ConnectionsEquivalent+0x20>
182885e98:     	cbz	x1, 0x182885eb4 <__ConnectionsEquivalent+0x20>
182885e9c:     	ldr	x8, [x0, #0x268]
182885ea0:     	ldr	x9, [x1, #0x268]
182885ea4:     	cmp	x8, x9
182885ea8:     	b.ne	0x182885ebc <__ConnectionsEquivalent+0x28>
182885eac:     	mov	w0, #0x1                ; =1
182885eb0:     	ret
182885eb4:     	cmp	x0, x1
182885eb8:     	b	0x182885ec8 <__ConnectionsEquivalent+0x34>
182885ebc:     	ldr	w8, [x0, #0x50]
182885ec0:     	ldr	w9, [x1, #0x50]
182885ec4:     	cmp	w8, w9
182885ec8:     	cset	w0, eq
182885ecc:     	ret
