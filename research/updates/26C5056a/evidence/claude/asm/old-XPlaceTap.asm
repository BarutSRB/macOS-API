; 27.3-26C5047e-arm64e SkyLight __XPlaceTap
; LC_FUNCTION_STARTS interval [0x182b53f1c,0x182b54348) size 1068
182b53f1c: pacibsp
182b53f20: sub	sp, sp, #0xc0
182b53f24: stp	d9, d8, [sp, #0x50]
182b53f28: stp	x28, x27, [sp, #0x60]
182b53f2c: stp	x26, x25, [sp, #0x70]
182b53f30: stp	x24, x23, [sp, #0x80]
182b53f34: stp	x22, x21, [sp, #0x90]
182b53f38: stp	x20, x19, [sp, #0xa0]
182b53f3c: stp	x29, x30, [sp, #0xb0]
182b53f40: add	x29, sp, #0xb0
182b53f44: mov	x19, x1
182b53f48: adrp	x8, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
182b53f4c: ldr	x8, [x8, #0x5c8]
182b53f50: ldr	x8, [x8]
182b53f54: str	x8, [sp, #0x48]
182b53f58: ldr	w8, [x0]
182b53f5c: tbz	w8, #0x1f, 0x182b53f9c <__XPlaceTap+0x80>
182b53f60: ldr	w8, [x0, #0x18]
182b53f64: cmp	w8, #0x1
182b53f68: b.ne	0x182b53f9c <__XPlaceTap+0x80>
182b53f6c: ldr	w8, [x0, #0x4]
182b53f70: cmp	w8, #0x44
182b53f74: b.ne	0x182b53f9c <__XPlaceTap+0x80>
182b53f78: ldrh	w8, [x0, #0x26]
182b53f7c: lsl	w8, w8, #16
182b53f80: cmp	w8, #0x110, lsl #12     ; =0x110000
182b53f84: b.ne	0x182b53ff0 <__XPlaceTap+0xd4>
182b53f88: ldr	w22, [x0, #0x30]
182b53f8c: cmp	w22, #0x2
182b53f90: b.ls	0x182b53ff8 <__XPlaceTap+0xdc>
182b53f94: mov	w8, #0x3ef              ; =1007
182b53f98: b	0x182b53fa0 <__XPlaceTap+0x84>
182b53f9c: mov	w8, #-0x130             ; =-304
182b53fa0: str	w8, [x19, #0x20]
182b53fa4: adrp	x8, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
182b53fa8: ldr	x8, [x8, #0x7d0]
182b53fac: ldr	x8, [x8]
182b53fb0: str	x8, [x19, #0x18]
182b53fb4: ldr	x8, [sp, #0x48]
182b53fb8: adrp	x9, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
182b53fbc: ldr	x9, [x9, #0x5c8]
182b53fc0: ldr	x9, [x9]
182b53fc4: cmp	x9, x8
182b53fc8: b.ne	0x182b54344 <__XPlaceTap+0x428>
182b53fcc: ldp	x29, x30, [sp, #0xb0]
182b53fd0: ldp	x20, x19, [sp, #0xa0]
182b53fd4: ldp	x22, x21, [sp, #0x90]
182b53fd8: ldp	x24, x23, [sp, #0x80]
182b53fdc: ldp	x26, x25, [sp, #0x70]
182b53fe0: ldp	x28, x27, [sp, #0x60]
182b53fe4: ldp	d9, d8, [sp, #0x50]
182b53fe8: add	sp, sp, #0xc0
182b53fec: retab
182b53ff0: mov	w8, #-0x12c             ; =-300
182b53ff4: b	0x182b53fa0 <__XPlaceTap+0x84>
182b53ff8: adrp	x8, 0x1eb1ee000 <_gIdleQueue+0x60>
182b53ffc: ldr	x8, [x8, #0x448]
182b54000: cbz	x8, 0x182b540a8 <__XPlaceTap+0x18c>
182b54004: ldr	w9, [x8, #0x4]
182b54008: cmp	w9, #0x34
182b5400c: b.lo	0x182b540a8 <__XPlaceTap+0x18c>
182b54010: ldr	w21, [x0, #0x1c]
182b54014: ldur	d8, [x0, #0x34]
182b54018: ldp	w26, w27, [x0, #0x3c]
182b5401c: ldur	q0, [x8, #0x24]
182b54020: ldur	q1, [x8, #0x14]
182b54024: stp	q0, q1, [sp]
182b54028: stp	q1, q0, [sp, #0x20]
182b5402c: add	x0, sp, #0x20
182b54030: bl	0x188080a80 <_objc_msgSend$zeroingContainer+0x534dac0>
182b54034: mov	x20, x0
182b54038: ldp	q0, q1, [sp]
182b5403c: stp	q1, q0, [sp, #0x20]
182b54040: add	x0, sp, #0x20
182b54044: bl	0x188080a90 <_objc_msgSend$zeroingContainer+0x534dad0>
182b54048: cbz	w20, 0x182b540a8 <__XPlaceTap+0x18c>
182b5404c: mov	x23, x0
182b54050: tbz	w26, #0x0, 0x182b540b0 <__XPlaceTap+0x194>
182b54054: ldp	q0, q1, [sp]
182b54058: stp	q1, q0, [sp, #0x20]
182b5405c: add	x0, sp, #0x20
182b54060: bl	0x182738940 <_WSAuditTokenGetMonitorEventsPermissionLevel>
182b54064: mov	x24, x0
182b54068: cmp	w22, #0x2
182b5406c: b.eq	0x182b5411c <__XPlaceTap+0x200>
182b54070: cmp	w24, #0x1
182b54074: b.ne	0x182b5411c <__XPlaceTap+0x200>
182b54078: adrp	x8, 0x1ed96f000 <_xpc_uint64_get_value+0x1ed96f000>
182b5407c: ldr	x20, [x8, #0xf68]
182b54080: mov	x0, x20
182b54084: mov	w1, #0x0                ; =0
182b54088: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53440f0>
182b5408c: cbz	w0, 0x182b54114 <__XPlaceTap+0x1f8>
182b54090: strh	wzr, [sp, #0x20]
182b54094: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
182b54098: add	x0, x0, #0x0
182b5409c: adrp	x3, 0x182d00000 <_xpc_uint64_get_value+0x182d00000>
182b540a0: add	x3, x3, #0x426
182b540a4: b	0x182b54100 <__XPlaceTap+0x1e4>
182b540a8: mov	w8, #0x3e8              ; =1000
182b540ac: b	0x182b53fa0 <__XPlaceTap+0x84>
182b540b0: ldp	q0, q1, [sp]
182b540b4: stp	q1, q0, [sp, #0x20]
182b540b8: add	x0, sp, #0x20
182b540bc: bl	0x182738748 <_WSAuditTokenGetPostEventsPermissionLevel>
182b540c0: cbz	w0, 0x182b540d4 <__XPlaceTap+0x1b8>
182b540c4: mov	x24, x0
182b540c8: cbnz	w22, 0x182b5411c <__XPlaceTap+0x200>
182b540cc: cmp	w24, #0x2
182b540d0: b.eq	0x182b5411c <__XPlaceTap+0x200>
182b540d4: adrp	x8, 0x1ed96f000 <_xpc_uint64_get_value+0x1ed96f000>
182b540d8: ldr	x20, [x8, #0xf68]
182b540dc: mov	x0, x20
182b540e0: mov	w1, #0x0                ; =0
182b540e4: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53440f0>
182b540e8: cbz	w0, 0x182b54114 <__XPlaceTap+0x1f8>
182b540ec: strh	wzr, [sp, #0x20]
182b540f0: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
182b540f4: add	x0, x0, #0x0
182b540f8: adrp	x3, 0x182d00000 <_xpc_uint64_get_value+0x182d00000>
182b540fc: add	x3, x3, #0x3ec
182b54100: add	x4, sp, #0x20
182b54104: mov	x1, x20
182b54108: mov	w2, #0x0                ; =0
182b5410c: mov	w5, #0x2                ; =2
182b54110: bl	0x188075f70 <_objc_msgSend$zeroingContainer+0x5342fb0>
182b54114: mov	w8, #0x3ea              ; =1002
182b54118: b	0x182b53fa0 <__XPlaceTap+0x84>
182b5411c: bl	0x1829edc94 <__ZL21fetch_tap_owner_flagsv>
182b54120: mov	x25, x0
182b54124: and	w8, w27, #0xfffff3ff
182b54128: mov	w9, #0x17               ; =23
182b5412c: tst	w0, w9
182b54130: csel	w8, w8, w27, eq
182b54134: and	w9, w8, #0xfffbffff
182b54138: tst	w0, #0x8
182b5413c: csel	w28, w9, w8, eq
182b54140: cbz	w27, 0x182b54148 <__XPlaceTap+0x22c>
182b54144: cbz	w28, 0x182b53f94 <__XPlaceTap+0x78>
182b54148: mov	w8, w20
182b5414c: orr	x27, x8, x23, lsl #32
182b54150: mov	x2, #0xba12             ; =47634
182b54154: movk	x2, #0x379d, lsl #16
182b54158: movk	x2, #0x40, lsl #32
182b5415c: movk	x2, #0x10a, lsl #48
182b54160: mov	w0, #0x1                ; =1
182b54164: mov	w1, #0x108              ; =264
182b54168: bl	0x18806c4e0 <_objc_msgSend$zeroingContainer+0x5339520>
182b5416c: mov	x23, x0
182b54170: adrp	x8, 0x1eb1ef000 <__ZZ20SLSDFRSetDimmingStepE4once>
182b54174: cbz	w22, 0x182b54188 <__XPlaceTap+0x26c>
182b54178: ldr	x8, [x8, #0x8c0]
182b5417c: cbz	x8, 0x182b5418c <__XPlaceTap+0x270>
182b54180: ldr	x8, [x8, #0x20]
182b54184: b	0x182b5418c <__XPlaceTap+0x270>
182b54188: mov	x8, #0x0                ; =0
182b5418c: str	x8, [x23, #0x10]
182b54190: str	d8, [x23, #0x18]
182b54194: bl	0x1829edde4 <__ZL19generate_new_tap_idv>
182b54198: cmp	w24, #0x0
182b5419c: cset	w8, eq
182b541a0: and	w8, w26, w8
182b541a4: stp	w0, w22, [x23, #0x20]
182b541a8: str	w26, [x23, #0x28]
182b541ac: str	x28, [x23, #0x30]
182b541b0: str	w25, [x23, #0x100]
182b541b4: str	w28, [x19, #0x28]
182b541b8: str	w21, [x23, #0x38]
182b541bc: str	x27, [x23, #0x98]
182b541c0: strb	w8, [x23, #0xa0]
182b541c4: ldp	q1, q0, [sp]
182b541c8: stur	q1, [x23, #0xb4]
182b541cc: stur	q0, [x23, #0xa4]
182b541d0: str	w24, [x23, #0xc4]
182b541d4: str	wzr, [x23, #0xf4]
182b541d8: adrp	x8, 0x1eb1f1000 <_SLSSymbolicHotKeyName.name_bytes+0x2c0>
182b541dc: ldrb	w8, [x8, #0x230]
182b541e0: strb	w8, [x23, #0x104]
182b541e4: adrp	x8, 0x1eb1f1000 <_SLSSymbolicHotKeyName.name_bytes+0x2c0>
182b541e8: ldr	x9, [x8, #0x1f8]
182b541ec: str	x9, [x23, #0x8]
182b541f0: str	x23, [x8, #0x1f8]
182b541f4: mov	x0, x22
182b541f8: bl	0x1829ec9f0 <__ZL25head_pointer_for_tap_type18CGEventTapLocation>
182b541fc: ldr	x8, [x0]
182b54200: cbz	x8, 0x182b54248 <__XPlaceTap+0x32c>
182b54204: ldr	w9, [x23, #0x18]
182b54208: ldr	w11, [x8, #0x18]
182b5420c: cmp	w9, w11
182b54210: b.hi	0x182b54248 <__XPlaceTap+0x32c>
182b54214: mov	x10, x8
182b54218: cmp	w9, w11
182b5421c: b.ne	0x182b54228 <__XPlaceTap+0x30c>
182b54220: ldr	w8, [x23, #0x1c]
182b54224: cbz	w8, 0x182b54244 <__XPlaceTap+0x328>
182b54228: ldr	x8, [x10]
182b5422c: cbz	x8, 0x182b5423c <__XPlaceTap+0x320>
182b54230: ldr	w11, [x8, #0x18]
182b54234: mov	x0, x10
182b54238: b	0x182b5420c <__XPlaceTap+0x2f0>
182b5423c: mov	x0, x10
182b54240: b	0x182b54248 <__XPlaceTap+0x32c>
182b54244: mov	x8, x10
182b54248: str	x8, [x23]
182b5424c: str	x23, [x0]
182b54250: ldr	w2, [x23, #0x20]
182b54254: str	w2, [x19, #0x24]
182b54258: cbz	w22, 0x182b54270 <__XPlaceTap+0x354>
182b5425c: adrp	x8, 0x1eb1ef000 <__ZZ20SLSDFRSetDimmingStepE4once>
182b54260: ldr	x8, [x8, #0x8c0]
182b54264: ldr	x8, [x8, #0x20]
182b54268: ldr	w3, [x8]
182b5426c: b	0x182b54274 <__XPlaceTap+0x358>
182b54270: mov	w3, #0x0                ; =0
182b54274: adrp	x16, 0x1829ed000 <_WSEventTapAddTapsToExternalDebuggingDictionary+0x164>
182b54278: add	x16, x16, #0xe28
182b5427c: paciza	x16
182b54280: mov	x1, x16
182b54284: mov	x0, x21
182b54288: bl	0x182778390 <_register_for_port_notification_in_session>
182b5428c: add	x0, sp, #0x20
182b54290: bl	0x1829edea8 <__ZL34foreground_versioned_pid_token_setv>
182b54294: add	x1, sp, #0x20
182b54298: mov	x0, x23
182b5429c: bl	0x1829ede2c <__ZL27tap_update_foreground_stateP11CGXEventTapRKNSt3__113unordered_setImNS1_4hashImEENS1_8equal_toImEENS1_9allocatorImEEEE>
182b542a0: add	x0, sp, #0x20
182b542a4: bl	0x1826e7174 <__ZNSt3__112__hash_tableImNS_4hashImEENS_8equal_toImEENS_9allocatorImEEED2Ev>
182b542a8: ldrb	w8, [x23, #0x104]
182b542ac: cmp	w8, #0x1
182b542b0: b.ne	0x182b542d0 <__XPlaceTap+0x3b4>
182b542b4: bl	0x1829562b4 <_SLSLogBreak>
182b542b8: adrp	x8, 0x1ed96f000 <_xpc_uint64_get_value+0x1ed96f000>
182b542bc: ldr	x21, [x8, #0xf68]
182b542c0: mov	x0, x21
182b542c4: mov	w1, #0x10               ; =16
182b542c8: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53440f0>
182b542cc: cbnz	w0, 0x182b542fc <__XPlaceTap+0x3e0>
182b542d0: adrp	x0, 0x182cad000 <__ZL26hid_usb_apple_2_adb_keymap+0x2dc80>
182b542d4: add	x0, x0, #0x415
182b542d8: bl	0x188080ea0 <_objc_msgSend$zeroingContainer+0x534dee0>
182b542dc: str	wzr, [x19, #0x20]
182b542e0: adrp	x8, 0x1e01eb000 <_objc_msgSend$zeroingContainer+0x5d4b8040>
182b542e4: ldr	x8, [x8, #0x7d0]
182b542e8: ldr	x8, [x8]
182b542ec: str	x8, [x19, #0x18]
182b542f0: mov	w8, #0x2c               ; =44
182b542f4: str	w8, [x19, #0x4]
182b542f8: b	0x182b53fb4 <__XPlaceTap+0x98>
182b542fc: ldr	w8, [x23, #0x20]
182b54300: adrp	x9, 0x182c5d000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x28>
182b54304: ldr	d0, [x9, #0x1d0]
182b54308: str	s0, [sp, #0x20]
182b5430c: str	w8, [sp, #0x24]
182b54310: mov	w8, #0x400              ; =1024
182b54314: strh	w8, [sp, #0x28]
182b54318: stur	w20, [sp, #0x2a]
182b5431c: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
182b54320: add	x0, x0, #0x0
182b54324: adrp	x3, 0x182d00000 <_xpc_uint64_get_value+0x182d00000>
182b54328: add	x3, x3, #0x477
182b5432c: add	x4, sp, #0x20
182b54330: mov	x1, x21
182b54334: mov	w2, #0x10               ; =16
182b54338: mov	w5, #0xe                ; =14
182b5433c: bl	0x188075f50 <_objc_msgSend$zeroingContainer+0x5342f90>
182b54340: b	0x182b542d0 <__XPlaceTap+0x3b4>
182b54344: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5339180>
