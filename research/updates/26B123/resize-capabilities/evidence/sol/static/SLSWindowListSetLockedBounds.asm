
/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/SkyLight:	file format mach-o arm64

Disassembly of section __TEXT,__text:

00000001829b5a9c <_SLSWindowListSetLockedBounds>:
1829b5a9c: d503237f    	pacibsp
1829b5aa0: 6db833ed    	stp	d13, d12, [sp, #-0x80]!
1829b5aa4: 6d012beb    	stp	d11, d10, [sp, #0x10]
1829b5aa8: 6d0223e9    	stp	d9, d8, [sp, #0x20]
1829b5aac: a90367fa    	stp	x26, x25, [sp, #0x30]
1829b5ab0: a9045ff8    	stp	x24, x23, [sp, #0x40]
1829b5ab4: a90557f6    	stp	x22, x21, [sp, #0x50]
1829b5ab8: a9064ff4    	stp	x20, x19, [sp, #0x60]
1829b5abc: a9077bfd    	stp	x29, x30, [sp, #0x70]
1829b5ac0: 9101c3fd    	add	x29, sp, #0x70
1829b5ac4: aa0303f5    	mov	x21, x3
1829b5ac8: aa0203f7    	mov	x23, x2
1829b5acc: aa0103f4    	mov	x20, x1
1829b5ad0: aa0003f6    	mov	x22, x0
1829b5ad4: d37b7ea0    	ubfiz	x0, x21, #5, #32
1829b5ad8: d2962a01    	mov	x1, #0xb150             ; =45392
1829b5adc: f2bc1d41    	movk	x1, #0xe0ea, lsl #16
1829b5ae0: f2c00801    	movk	x1, #0x40, lsl #32
1829b5ae4: f2e02001    	movk	x1, #0x100, lsl #48
1829b5ae8: 955ada82    	bl	0x18806c4f0 <_objc_msgSend$zeroingContainer+0x536dc50>
1829b5aec: aa0003f3    	mov	x19, x0
1829b5af0: 34000595    	cbz	w21, 0x1829b5ba0 <_SLSWindowListSetLockedBounds+0x104>
1829b5af4: d2800018    	mov	x24, #0x0               ; =0
1829b5af8: 2a1503f9    	mov	w25, w21
1829b5afc: 6f00e40c    	movi.2d	v12, #0000000000000000
1829b5b00: d2effe08    	mov	x8, #0x7ff0000000000000 ; =9218868437227405312
1829b5b04: 9e67010d    	fmov	d13, x8
1829b5b08: 8b18167a    	add	x26, x19, x24, lsl #5
1829b5b0c: 8b1816e8    	add	x8, x23, x24, lsl #5
1829b5b10: 6d402508    	ldp	d8, d9, [x8]
1829b5b14: 6d412d0a    	ldp	d10, d11, [x8, #0x10]
1829b5b18: 4ea81d00    	mov.16b	v0, v8
1829b5b1c: 4ea91d21    	mov.16b	v1, v9
1829b5b20: 4eaa1d42    	mov.16b	v2, v10
1829b5b24: 4eab1d63    	mov.16b	v3, v11
1829b5b28: 955b24de    	bl	0x18807eea0 <_objc_msgSend$zeroingContainer+0x5380600>
1829b5b2c: 360000e0    	tbz	w0, #0x0, 0x1829b5b48 <_SLSWindowListSetLockedBounds+0xac>
1829b5b30: d2effe08    	mov	x8, #0x7ff0000000000000 ; =9218868437227405312
1829b5b34: 9e670100    	fmov	d0, x8
1829b5b38: 4ea01c03    	mov.16b	v3, v0
1829b5b3c: 6f00e401    	movi.2d	v1, #0000000000000000
1829b5b40: 6f00e402    	movi.2d	v2, #0000000000000000
1829b5b44: 1400000b    	b	0x1829b5b70 <_SLSWindowListSetLockedBounds+0xd4>
1829b5b48: 4ea81d00    	mov.16b	v0, v8
1829b5b4c: 4ea91d21    	mov.16b	v1, v9
1829b5b50: 4eaa1d42    	mov.16b	v2, v10
1829b5b54: 4eab1d63    	mov.16b	v3, v11
1829b5b58: 955b24ce    	bl	0x18807ee90 <_objc_msgSend$zeroingContainer+0x53805f0>
1829b5b5c: 7100001f    	cmp	w0, #0x0
1829b5b60: 1e681d80    	fcsel	d0, d12, d8, ne
1829b5b64: 1e691d83    	fcsel	d3, d12, d9, ne
1829b5b68: 1e6a1da1    	fcsel	d1, d13, d10, ne
1829b5b6c: 1e6b1da2    	fcsel	d2, d13, d11, ne
1829b5b70: 6d000f40    	stp	d0, d3, [x26]
1829b5b74: 91000718    	add	x24, x24, #0x1
1829b5b78: 6d010b41    	stp	d1, d2, [x26, #0x10]
1829b5b7c: f1000739    	subs	x25, x25, #0x1
1829b5b80: 54fffc41    	b.ne	0x1829b5b08 <_SLSWindowListSetLockedBounds+0x6c>
1829b5b84: aa1603e0    	mov	x0, x22
1829b5b88: 97f3864a    	bl	0x1826974b0 <_CGSGetConnectionPortById>
1829b5b8c: aa1403e1    	mov	x1, x20
1829b5b90: aa1503e2    	mov	x2, x21
1829b5b94: aa1303e3    	mov	x3, x19
1829b5b98: aa1503e4    	mov	x4, x21
1829b5b9c: 14000007    	b	0x1829b5bb8 <_SLSWindowListSetLockedBounds+0x11c>
1829b5ba0: aa1603e0    	mov	x0, x22
1829b5ba4: 97f38643    	bl	0x1826974b0 <_CGSGetConnectionPortById>
1829b5ba8: aa1403e1    	mov	x1, x20
1829b5bac: 52800002    	mov	w2, #0x0                ; =0
1829b5bb0: aa1303e3    	mov	x3, x19
1829b5bb4: 52800004    	mov	w4, #0x0                ; =0
1829b5bb8: 9405e5cb    	bl	0x182b2f2e4 <__CGSWindowListSetLockedBounds>
1829b5bbc: aa1303e0    	mov	x0, x19
1829b5bc0: a9477bfd    	ldp	x29, x30, [sp, #0x70]
1829b5bc4: a9464ff4    	ldp	x20, x19, [sp, #0x60]
1829b5bc8: a94557f6    	ldp	x22, x21, [sp, #0x50]
1829b5bcc: a9445ff8    	ldp	x24, x23, [sp, #0x40]
1829b5bd0: a94367fa    	ldp	x26, x25, [sp, #0x30]
1829b5bd4: 6d4223e9    	ldp	d9, d8, [sp, #0x20]
1829b5bd8: 6d412beb    	ldp	d11, d10, [sp, #0x10]
1829b5bdc: 6cc833ed    	ldp	d13, d12, [sp], #0x80
1829b5be0: d50323ff    	autibsp
1829b5be4: ca1e07d0    	eor	x16, x30, x30, lsl #1
1829b5be8: b6f00050    	tbz	x16, #0x3e, 0x1829b5bf0 <_SLSWindowListSetLockedBounds+0x154>
1829b5bec: d4388e20    	brk	#0xc471
1829b5bf0: 155ad9f8    	b	0x18806c3d0 <_objc_msgSend$zeroingContainer+0x536db30>
