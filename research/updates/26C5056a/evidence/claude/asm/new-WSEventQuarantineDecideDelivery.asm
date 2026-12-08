; 27.3-26C5056a-arm64e SkyLight _WSEventQuarantineDecideDelivery
; LC_FUNCTION_STARTS interval [0x18286b974,0x18286bcf4) size 896
18286b974: pacibsp
18286b978: sub	sp, sp, #0xa0
18286b97c: stp	x26, x25, [sp, #0x50]
18286b980: stp	x24, x23, [sp, #0x60]
18286b984: stp	x22, x21, [sp, #0x70]
18286b988: stp	x20, x19, [sp, #0x80]
18286b98c: stp	x29, x30, [sp, #0x90]
18286b990: add	x29, sp, #0x90
18286b994: mov	x22, x5
18286b998: mov	x21, x4
18286b99c: mov	x24, x3
18286b9a0: mov	x23, x2
18286b9a4: mov	x20, x1
18286b9a8: mov	x19, x0
18286b9ac: adrp	x8, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
18286b9b0: ldr	x8, [x8, #0x5f0]
18286b9b4: ldr	x8, [x8]
18286b9b8: str	x8, [sp, #0x48]
18286b9bc: mov	w8, #0x1                ; =1
18286b9c0: strb	w8, [x4]
18286b9c4: mov	w1, #0x1                ; =1
18286b9c8: bl	0x18286b770 <__ZL20event_is_tracked_forPK14SLSEventRecord19SLSEventTrackingUse>
18286b9cc: mov	x25, x0
18286b9d0: mov	x0, x20
18286b9d4: bl	0x1828f72d4 <_CGXConnectionForConnectionID>
18286b9d8: mov	x20, x0
18286b9dc: tbz	w25, #0x0, 0x18286ba10 <_WSEventQuarantineDecideDelivery+0x9c>
18286b9e0: cbz	w24, 0x18286b9f0 <_WSEventQuarantineDecideDelivery+0x7c>
18286b9e4: mov	x0, x19
18286b9e8: bl	0x18289405c <_WSEventIsPerTargetPostableInteraction>
18286b9ec: mov	x24, x0
18286b9f0: cbz	x20, 0x18286ba58 <_WSEventQuarantineDecideDelivery+0xe4>
18286b9f4: ldp	q0, q1, [x19, #0xf0]
18286b9f8: stp	q0, q1, [sp, #0x20]
18286b9fc: ldr	x0, [x20, #0x270]
18286ba00: cbz	x0, 0x18286ba3c <_WSEventQuarantineDecideDelivery+0xc8>
18286ba04: mov	x8, sp
18286ba08: bl	0x18801b250 <_objc_msgSend$zeroingContainer+0x52e7a50>
18286ba0c: b	0x18286ba44 <_WSEventQuarantineDecideDelivery+0xd0>
18286ba10: cbz	w24, 0x18286ba24 <_WSEventQuarantineDecideDelivery+0xb0>
18286ba14: mov	x0, x19
18286ba18: bl	0x18289405c <_WSEventIsPerTargetPostableInteraction>
18286ba1c: mov	x2, x0
18286ba20: b	0x18286ba28 <_WSEventQuarantineDecideDelivery+0xb4>
18286ba24: mov	w2, #0x0                ; =0
18286ba28: mov	x0, x19
18286ba2c: mov	x1, x20
18286ba30: bl	0x18286b8a0 <__ZL31live_activity_notify_of_routingP14SLSEventRecordP13CGXConnectionb>
18286ba34: mov	w0, #0x0                ; =0
18286ba38: b	0x18286bb6c <_WSEventQuarantineDecideDelivery+0x1f8>
18286ba3c: movi.2d	v0, #0000000000000000
18286ba40: stp	q0, q0, [sp]
18286ba44: add	x0, sp, #0x20
18286ba48: mov	x1, sp
18286ba4c: mov	x2, x24
18286ba50: bl	0x1827385dc <_WSAuditTokenCanPostEventsToTargetToken>
18286ba54: tbz	w0, #0x0, 0x18286baa8 <_WSEventQuarantineDecideDelivery+0x134>
18286ba58: mov	x0, x19
18286ba5c: mov	w1, #0x1                ; =1
18286ba60: bl	0x18286b770 <__ZL20event_is_tracked_forPK14SLSEventRecord19SLSEventTrackingUse>
18286ba64: tbz	w0, #0x0, 0x18286bc50 <_WSEventQuarantineDecideDelivery+0x2dc>
18286ba68: mov	x0, x23
18286ba6c: bl	0x1828f72d4 <_CGXConnectionForConnectionID>
18286ba70: cbz	x0, 0x18286bb3c <_WSEventQuarantineDecideDelivery+0x1c8>
18286ba74: mov	x23, x0
18286ba78: cbz	x20, 0x18286ba8c <_WSEventQuarantineDecideDelivery+0x118>
18286ba7c: ldr	x8, [x23, #0x268]
18286ba80: ldr	x9, [x20, #0x268]
18286ba84: cmp	x8, x9
18286ba88: b.eq	0x18286bb3c <_WSEventQuarantineDecideDelivery+0x1c8>
18286ba8c: ldp	q0, q1, [x19, #0xf0]
18286ba90: stp	q0, q1, [sp, #0x20]
18286ba94: ldr	x0, [x23, #0x270]
18286ba98: cbz	x0, 0x18286bb20 <_WSEventQuarantineDecideDelivery+0x1ac>
18286ba9c: mov	x8, sp
18286baa0: bl	0x18801b250 <_objc_msgSend$zeroingContainer+0x52e7a50>
18286baa4: b	0x18286bb28 <_WSEventQuarantineDecideDelivery+0x1b4>
18286baa8: mov	x0, x19
18286baac: mov	x1, x20
18286bab0: mov	x2, x22
18286bab4: bl	0x18286bcf4 <_WSEventQuarantineLogDrop>
18286bab8: strb	wzr, [x21]
18286babc: adrp	x19, 0x1eeb90000 <_OBJC_METACLASS_$_WSEventCaptureWindowGestureTracker+0xca8>
18286bac0: add	x19, x19, #0x6a8
18286bac4: ldr	x22, [x19]
18286bac8: mov	x0, x19
18286bacc: blraaz	x22
18286bad0: ldrb	w8, [x0]
18286bad4: adrp	x20, 0x1eeb90000 <_OBJC_METACLASS_$_WSEventCaptureWindowGestureTracker+0xca8>
18286bad8: add	x20, x20, #0x678
18286badc: cbz	w8, 0x18286bc70 <_WSEventQuarantineDecideDelivery+0x2fc>
18286bae0: ldr	x8, [x20]
18286bae4: mov	x0, x20
18286bae8: blraaz	x8
18286baec: ldp	x10, x9, [x0]
18286baf0: cmp	x10, x9
18286baf4: b.eq	0x18286bb14 <_WSEventQuarantineDecideDelivery+0x1a0>
18286baf8: mov	x21, x0
18286bafc: mov	x0, x19
18286bb00: blraaz	x22
18286bb04: ldrb	w10, [x0]
18286bb08: cbz	w10, 0x18286bcb0 <_WSEventQuarantineDecideDelivery+0x33c>
18286bb0c: mov	w8, #0x1                ; =1
18286bb10: sturb	w8, [x9, #-0x8]
18286bb14: bl	0x18288fd74 <_WSEventQuarantineContextApply>
18286bb18: mov	w0, #0x2                ; =2
18286bb1c: b	0x18286bb6c <_WSEventQuarantineDecideDelivery+0x1f8>
18286bb20: movi.2d	v0, #0000000000000000
18286bb24: stp	q0, q0, [sp]
18286bb28: add	x0, sp, #0x20
18286bb2c: mov	x1, sp
18286bb30: mov	w2, #0x0                ; =0
18286bb34: bl	0x1827385dc <_WSAuditTokenCanPostEventsToTargetToken>
18286bb38: tbz	w0, #0x0, 0x18286bba0 <_WSEventQuarantineDecideDelivery+0x22c>
18286bb3c: mov	w8, #0x1                ; =1
18286bb40: strb	w8, [x21]
18286bb44: bl	0x18288fd74 <_WSEventQuarantineContextApply>
18286bb48: mov	x0, x19
18286bb4c: mov	w1, #0x1                ; =1
18286bb50: bl	0x18286b770 <__ZL20event_is_tracked_forPK14SLSEventRecord19SLSEventTrackingUse>
18286bb54: cbz	w0, 0x18286bb64 <_WSEventQuarantineDecideDelivery+0x1f0>
18286bb58: strb	wzr, [x19, #0x110]
18286bb5c: movi.2d	v0, #0000000000000000
18286bb60: stp	q0, q0, [x19, #0xf0]
18286bb64: cmp	x20, #0x0
18286bb68: cset	w0, eq
18286bb6c: ldr	x8, [sp, #0x48]
18286bb70: adrp	x9, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
18286bb74: ldr	x9, [x9, #0x5f0]
18286bb78: ldr	x9, [x9]
18286bb7c: cmp	x9, x8
18286bb80: b.ne	0x18286bcf0 <_WSEventQuarantineDecideDelivery+0x37c>
18286bb84: ldp	x29, x30, [sp, #0x90]
18286bb88: ldp	x20, x19, [sp, #0x80]
18286bb8c: ldp	x22, x21, [sp, #0x70]
18286bb90: ldp	x24, x23, [sp, #0x60]
18286bb94: ldp	x26, x25, [sp, #0x50]
18286bb98: add	sp, sp, #0xa0
18286bb9c: retab
18286bba0: adrp	x8, 0x1eb1e4000 <__OBJC_PROTOCOL_$_MTLDeviceSPI+0x18>
18286bba4: ldr	x24, [x8, #0x80]
18286bba8: mov	x0, x24
18286bbac: mov	w1, #0x0                ; =0
18286bbb0: bl	0x1880770b0 <_objc_msgSend$zeroingContainer+0x53438b0>
18286bbb4: mov	w8, #0x0                ; =0
18286bbb8: cbz	w0, 0x18286bb40 <_WSEventQuarantineDecideDelivery+0x1cc>
18286bbbc: ldr	w26, [x19, #0x8]
18286bbc0: ldp	q0, q1, [x19, #0xf0]
18286bbc4: stp	q0, q1, [sp, #0x20]
18286bbc8: add	x0, sp, #0x20
18286bbcc: bl	0x188080a80 <_objc_msgSend$zeroingContainer+0x534d280>
18286bbd0: mov	x25, x0
18286bbd4: ldr	x0, [x23, #0x270]
18286bbd8: cbz	x0, 0x18286bbe8 <_WSEventQuarantineDecideDelivery+0x274>
18286bbdc: add	x8, sp, #0x20
18286bbe0: bl	0x18801b250 <_objc_msgSend$zeroingContainer+0x52e7a50>
18286bbe4: b	0x18286bbf0 <_WSEventQuarantineDecideDelivery+0x27c>
18286bbe8: movi.2d	v0, #0000000000000000
18286bbec: stp	q0, q0, [sp, #0x20]
18286bbf0: add	x0, sp, #0x20
18286bbf4: bl	0x188080a80 <_objc_msgSend$zeroingContainer+0x534d280>
18286bbf8: adrp	x8, 0x182c5e000 <_type_layout_string 7PKGCore24WindowInteractionSessionC11OutputEventO24BeginTiledSpaceDragStateV+0x848>
18286bbfc: ldr	d0, [x8, #0x168]
18286bc00: str	s0, [sp, #0x20]
18286bc04: stur	x22, [sp, #0x24]
18286bc08: mov	w8, #0x400              ; =1024
18286bc0c: strh	w8, [sp, #0x2c]
18286bc10: stur	w26, [sp, #0x2e]
18286bc14: strh	w8, [sp, #0x32]
18286bc18: str	w25, [sp, #0x34]
18286bc1c: strh	w8, [sp, #0x38]
18286bc20: stur	w0, [sp, #0x3a]
18286bc24: adrp	x0, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
18286bc28: add	x0, x0, #0x0
18286bc2c: adrp	x3, 0x182cf5000 <_xpc_uint64_get_value+0x182cf5000>
18286bc30: add	x3, x3, #0x9d7
18286bc34: add	x4, sp, #0x20
18286bc38: mov	x1, x24
18286bc3c: mov	w2, #0x0                ; =0
18286bc40: mov	w5, #0x1e               ; =30
18286bc44: bl	0x188075f70 <_objc_msgSend$zeroingContainer+0x5342770>
18286bc48: mov	w8, #0x0                ; =0
18286bc4c: b	0x18286bb40 <_WSEventQuarantineDecideDelivery+0x1cc>
18286bc50: adrp	x0, 0x182c98000 <__ZL26hid_usb_apple_2_adb_keymap+0x18490>
18286bc54: add	x0, x0, #0xc9a
18286bc58: adrp	x1, 0x182c98000 <__ZL26hid_usb_apple_2_adb_keymap+0x18490>
18286bc5c: add	x1, x1, #0xcb3
18286bc60: adrp	x3, 0x182c98000 <__ZL26hid_usb_apple_2_adb_keymap+0x18490>
18286bc64: add	x3, x3, #0xcc8
18286bc68: mov	w2, #0xc9               ; =201
18286bc6c: bl	0x18806e460 <_objc_msgSend$zeroingContainer+0x533ac60>
18286bc70: mov	x0, x19
18286bc74: blraaz	x22
18286bc78: mov	w8, #0x1                ; =1
18286bc7c: strb	w8, [x0]
18286bc80: ldr	x8, [x20]
18286bc84: mov	x0, x20
18286bc88: blraaz	x8
18286bc8c: mov	x1, x0
18286bc90: adrp	x2, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
18286bc94: add	x2, x2, #0x0
18286bc98: adrp	x16, 0x18288f000 <_WSUpdateScoreboard+0x14c>
18286bc9c: add	x16, x16, #0xa24
18286bca0: paciza	x16
18286bca4: mov	x0, x16
18286bca8: bl	0x188080a00 <_objc_msgSend$zeroingContainer+0x534d200>
18286bcac: b	0x18286bae0 <_WSEventQuarantineDecideDelivery+0x16c>
18286bcb0: mov	x0, x19
18286bcb4: blraaz	x22
18286bcb8: mov	w9, #0x1                ; =1
18286bcbc: strb	w9, [x0]
18286bcc0: mov	x0, x20
18286bcc4: blraaz	x8
18286bcc8: mov	x1, x0
18286bccc: adrp	x2, 0x1826b0000 <_xpc_uint64_get_value+0x1826b0000>
18286bcd0: add	x2, x2, #0x0
18286bcd4: adrp	x16, 0x18288f000 <_WSUpdateScoreboard+0x14c>
18286bcd8: add	x16, x16, #0xa24
18286bcdc: paciza	x16
18286bce0: mov	x0, x16
18286bce4: bl	0x188080a00 <_objc_msgSend$zeroingContainer+0x534d200>
18286bce8: ldr	x9, [x21, #0x8]
18286bcec: b	0x18286bb0c <_WSEventQuarantineDecideDelivery+0x198>
18286bcf0: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5338940>
