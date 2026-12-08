
/Users/barut/macOS-API-Research/snapshots/27.2-26B123-arm64e/Binaries/SkyLight:	file format mach-o arm64

Disassembly of section __TEXT,__text:

0000000182a57c68 <__ZL32_PKGTransactionCheckWindowAccessP13CGXConnectionjijj>:
182a57c68: d503237f    	pacibsp
182a57c6c: d101c3ff    	sub	sp, sp, #0x70
182a57c70: a9035ff8    	stp	x24, x23, [sp, #0x30]
182a57c74: a90457f6    	stp	x22, x21, [sp, #0x40]
182a57c78: a9054ff4    	stp	x20, x19, [sp, #0x50]
182a57c7c: a9067bfd    	stp	x29, x30, [sp, #0x60]
182a57c80: 910183fd    	add	x29, sp, #0x60
182a57c84: aa0403f5    	mov	x21, x4
182a57c88: aa0303f6    	mov	x22, x3
182a57c8c: aa0203f7    	mov	x23, x2
182a57c90: aa0003f4    	mov	x20, x0
182a57c94: b02ebba8    	adrp	x8, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
182a57c98: f943f908    	ldr	x8, [x8, #0x7f0]
182a57c9c: f9400108    	ldr	x8, [x8]
182a57ca0: f90017e8    	str	x8, [sp, #0x28]
182a57ca4: aa0103e0    	mov	x0, x1
182a57ca8: 97fe5d0f    	bl	0x1829ef0e4 <__ZL12window_by_idj>
182a57cac: aa0003f3    	mov	x19, x0
182a57cb0: b4000260    	cbz	x0, 0x182a57cfc <__ZL32_PKGTransactionCheckWindowAccessP13CGXConnectionjijj+0x94>
182a57cb4: aa1403e0    	mov	x0, x20
182a57cb8: aa1703e1    	mov	x1, x23
182a57cbc: aa1303e2    	mov	x2, x19
182a57cc0: 52800003    	mov	w3, #0x0                ; =0
182a57cc4: aa1603e4    	mov	x4, x22
182a57cc8: 97f832e5    	bl	0x18286485c <_connection_holds_rights_on_window>
182a57ccc: 37000180    	tbnz	w0, #0x0, 0x182a57cfc <__ZL32_PKGTransactionCheckWindowAccessP13CGXConnectionjijj+0x94>
182a57cd0: 34000155    	cbz	w21, 0x182a57cf8 <__ZL32_PKGTransactionCheckWindowAccessP13CGXConnectionjijj+0x90>
182a57cd4: b948de68    	ldr	w8, [x19, #0x8dc]
182a57cd8: 7100091f    	cmp	w8, #0x2
182a57cdc: 540000e1    	b.ne	0x182a57cf8 <__ZL32_PKGTransactionCheckWindowAccessP13CGXConnectionjijj+0x90>
182a57ce0: 910023e8    	add	x8, sp, #0x8
182a57ce4: aa1403e0    	mov	x0, x20
182a57ce8: 97f9f05d    	bl	0x1828d3e5c <_WSConnectionGetMostRecentAuditToken>
182a57cec: 910023e0    	add	x0, sp, #0x8
182a57cf0: 97f30734    	bl	0x1827199c0 <_WSAuditTokenIsScreenCaptureAllowed>
182a57cf4: 37000040    	tbnz	w0, #0x0, 0x182a57cfc <__ZL32_PKGTransactionCheckWindowAccessP13CGXConnectionjijj+0x94>
182a57cf8: d2800013    	mov	x19, #0x0               ; =0
182a57cfc: f94017e8    	ldr	x8, [sp, #0x28]
182a57d00: b02ebba9    	adrp	x9, 0x1e01cc000 <_objc_msgSend$zeroingContainer+0x5d4cd760>
182a57d04: f943f929    	ldr	x9, [x9, #0x7f0]
182a57d08: f9400129    	ldr	x9, [x9]
182a57d0c: eb08013f    	cmp	x9, x8
182a57d10: 54000101    	b.ne	0x182a57d30 <__ZL32_PKGTransactionCheckWindowAccessP13CGXConnectionjijj+0xc8>
182a57d14: aa1303e0    	mov	x0, x19
182a57d18: a9467bfd    	ldp	x29, x30, [sp, #0x60]
182a57d1c: a9454ff4    	ldp	x20, x19, [sp, #0x50]
182a57d20: a94457f6    	ldp	x22, x21, [sp, #0x40]
182a57d24: a9435ff8    	ldp	x24, x23, [sp, #0x30]
182a57d28: 9101c3ff    	add	sp, sp, #0x70
182a57d2c: d65f0fff    	retab
182a57d30: 95585104    	bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x536d8a0>
