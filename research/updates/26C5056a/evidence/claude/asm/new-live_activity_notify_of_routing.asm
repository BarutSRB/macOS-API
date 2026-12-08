; 27.3-26C5056a-arm64e SkyLight __ZL31live_activity_notify_of_routingP14SLSEventRecordP13CGXConnectionb
; LC_FUNCTION_STARTS interval [0x18286b8a0,0x18286b974) size 212
18286b8a0: pacibsp
18286b8a4: sub	sp, sp, #0xa0
18286b8a8: stp	x22, x21, [sp, #0x70]
18286b8ac: stp	x20, x19, [sp, #0x80]
18286b8b0: stp	x29, x30, [sp, #0x90]
18286b8b4: add	x29, sp, #0x90
18286b8b8: mov	x21, x2
18286b8bc: mov	x20, x1
18286b8c0: mov	x19, x0
18286b8c4: adrp	x8, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
18286b8c8: ldr	x8, [x8, #0x5f0]
18286b8cc: ldr	x8, [x8]
18286b8d0: stur	x8, [x29, #-0x28]
18286b8d4: mov	w1, #0x2                ; =2
18286b8d8: bl	0x18286b770 <__ZL20event_is_tracked_forPK14SLSEventRecord19SLSEventTrackingUse>
18286b8dc: cbz	w0, 0x18286b944 <__ZL31live_activity_notify_of_routingP14SLSEventRecordP13CGXConnectionb+0xa4>
18286b8e0: ldrb	w8, [x19, #0x80]
18286b8e4: tbnz	w8, #0x0, 0x18286b944 <__ZL31live_activity_notify_of_routingP14SLSEventRecordP13CGXConnectionb+0xa4>
18286b8e8: cbz	w21, 0x18286b938 <__ZL31live_activity_notify_of_routingP14SLSEventRecordP13CGXConnectionb+0x98>
18286b8ec: cbz	x20, 0x18286b938 <__ZL31live_activity_notify_of_routingP14SLSEventRecordP13CGXConnectionb+0x98>
18286b8f0: ldp	q0, q1, [x19, #0xf0]
18286b8f4: stp	q0, q1, [sp, #0x20]
18286b8f8: ldr	x0, [x20, #0x270]
18286b8fc: cbz	x0, 0x18286b90c <__ZL31live_activity_notify_of_routingP14SLSEventRecordP13CGXConnectionb+0x6c>
18286b900: mov	x8, sp
18286b904: bl	0x18801b250 <_objc_msgSend$zeroingContainer+0x52e7a50>
18286b908: b	0x18286b914 <__ZL31live_activity_notify_of_routingP14SLSEventRecordP13CGXConnectionb+0x74>
18286b90c: movi.2d	v0, #0000000000000000
18286b910: stp	q0, q0, [sp]
18286b914: add	x0, sp, #0x20
18286b918: bl	0x182738484 <_WSAuditTokenGetPostEventsPermissionLevel>
18286b91c: cmp	w0, #0x2
18286b920: b.ne	0x18286b938 <__ZL31live_activity_notify_of_routingP14SLSEventRecordP13CGXConnectionb+0x98>
18286b924: ldp	q0, q1, [sp]
18286b928: stp	q0, q1, [sp, #0x40]
18286b92c: add	x0, sp, #0x20
18286b930: add	x1, sp, #0x40
18286b934: bl	0x18288d7b4 <_SLAccessControlAuditTokenNotifyForTarget>
18286b938: strb	wzr, [x19, #0x110]
18286b93c: movi.2d	v0, #0000000000000000
18286b940: stp	q0, q0, [x19, #0xf0]
18286b944: ldur	x8, [x29, #-0x28]
18286b948: adrp	x9, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
18286b94c: ldr	x9, [x9, #0x5f0]
18286b950: ldr	x9, [x9]
18286b954: cmp	x9, x8
18286b958: b.ne	0x18286b970 <__ZL31live_activity_notify_of_routingP14SLSEventRecordP13CGXConnectionb+0xd0>
18286b95c: ldp	x29, x30, [sp, #0x90]
18286b960: ldp	x20, x19, [sp, #0x80]
18286b964: ldp	x22, x21, [sp, #0x70]
18286b968: add	sp, sp, #0xa0
18286b96c: retab
18286b970: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5338940>
