; 27.3-26C5047e-arm64e SkyLight __ZL21fetch_tap_owner_flagsv
; LC_FUNCTION_STARTS interval [0x1829edc94,0x1829edde4) size 336
1829edc94: pacibsp
1829edc98: sub	sp, sp, #0xc0
1829edc9c: stp	x20, x19, [sp, #0xa0]
1829edca0: stp	x29, x30, [sp, #0xb0]
1829edca4: add	x29, sp, #0xb0
1829edca8: adrp	x8, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
1829edcac: ldr	x8, [x8, #0x5c8]
1829edcb0: ldr	x8, [x8]
1829edcb4: stur	x8, [x29, #-0x18]
1829edcb8: adrp	x8, 0x1eb1ee000 <_gIdleQueue+0x60>
1829edcbc: ldr	x19, [x8, #0x448]
1829edcc0: cbz	x19, 0x1829edda8 <__ZL21fetch_tap_owner_flagsv+0x114>
1829edcc4: ldr	w8, [x19, #0x4]
1829edcc8: cmp	w8, #0x34
1829edccc: b.hs	0x1829edcd8 <__ZL21fetch_tap_owner_flagsv+0x44>
1829edcd0: mov	w19, #0x0               ; =0
1829edcd4: b	0x1829edda8 <__ZL21fetch_tap_owner_flagsv+0x114>
1829edcd8: ldur	q0, [x19, #0x14]
1829edcdc: ldur	q1, [x19, #0x24]
1829edce0: stp	q0, q1, [sp]
1829edce4: adrp	x1, 0x1e0259000 <___block_descriptor_32_e33_v16?0"STMediaStatusDomainData"8l>
1829edce8: add	x1, x1, #0x840
1829edcec: adrp	x16, 0x182738000 <-[WSHIDIncomingServiceConnectionManager handleIncomingTouchEventConnection:]+0x9c>
1829edcf0: add	x16, x16, #0xc88
1829edcf4: paciza	x16
1829edcf8: mov	x2, x16
1829edcfc: mov	x0, sp
1829edd00: bl	0x1827394f0 <_WSAuditTokenHoldsCachedProcessRight>
1829edd04: cbz	w0, 0x1829edd40 <__ZL21fetch_tap_owner_flagsv+0xac>
1829edd08: movi.16b	v0, #0xaa
1829edd0c: stp	q0, q0, [sp, #0x70]
1829edd10: stp	q0, q0, [sp, #0x50]
1829edd14: stp	q0, q0, [sp, #0x30]
1829edd18: stp	q0, q0, [sp, #0x10]
1829edd1c: str	q0, [sp]
1829edd20: adrp	x0, 0x182c9c000 <__ZL26hid_usb_apple_2_adb_keymap+0x1cc80>
1829edd24: add	x0, x0, #0x254
1829edd28: mov	x1, sp
1829edd2c: bl	0x18806ed10 <_objc_msgSend$zeroingContainer+0x533bd50>
1829edd30: mov	w8, #0x4                ; =4
1829edd34: cmp	w0, #0x0
1829edd38: csel	w20, wzr, w8, lt
1829edd3c: b	0x1829edd44 <__ZL21fetch_tap_owner_flagsv+0xb0>
1829edd40: mov	w20, #0x0               ; =0
1829edd44: ldur	q0, [x19, #0x14]
1829edd48: ldur	q1, [x19, #0x24]
1829edd4c: stp	q0, q1, [sp]
1829edd50: adrp	x1, 0x1e0259000 <___block_descriptor_32_e33_v16?0"STMediaStatusDomainData"8l>
1829edd54: add	x1, x1, #0x868
1829edd58: adrp	x16, 0x182738000 <-[WSHIDIncomingServiceConnectionManager handleIncomingTouchEventConnection:]+0x9c>
1829edd5c: add	x16, x16, #0xc88
1829edd60: paciza	x16
1829edd64: mov	x2, x16
1829edd68: mov	x0, sp
1829edd6c: bl	0x1827394f0 <_WSAuditTokenHoldsCachedProcessRight>
1829edd70: orr	w8, w20, #0x8
1829edd74: cmp	w0, #0x0
1829edd78: csel	w20, w8, w20, ne
1829edd7c: ldur	q0, [x19, #0x14]
1829edd80: ldur	q1, [x19, #0x24]
1829edd84: stp	q0, q1, [sp]
1829edd88: mov	x0, sp
1829edd8c: bl	0x182738940 <_WSAuditTokenGetMonitorEventsPermissionLevel>
1829edd90: orr	w8, w20, #0x10
1829edd94: orr	w9, w20, #0x2
1829edd98: cmp	w0, #0x2
1829edd9c: csel	w9, w20, w9, ne
1829edda0: cmp	w0, #0x1
1829edda4: csel	w19, w8, w9, eq
1829edda8: bl	0x1827386a4 <_CGXGetLastMessageCredentials>
1829eddac: cmp	w0, #0x0
1829eddb0: cset	w8, eq
1829eddb4: ldur	x9, [x29, #-0x18]
1829eddb8: adrp	x10, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
1829eddbc: ldr	x10, [x10, #0x5c8]
1829eddc0: ldr	x10, [x10]
1829eddc4: cmp	x10, x9
1829eddc8: b.ne	0x1829edde0 <__ZL21fetch_tap_owner_flagsv+0x14c>
1829eddcc: orr	w0, w19, w8
1829eddd0: ldp	x29, x30, [sp, #0xb0]
1829eddd4: ldp	x20, x19, [sp, #0xa0]
1829eddd8: add	sp, sp, #0xc0
1829edddc: retab
1829edde0: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5339180>
