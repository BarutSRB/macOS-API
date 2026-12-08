; 27.3-26C5056a-arm64e SkyLight _WSEventQuarantineDecideAdmission
; LC_FUNCTION_STARTS interval [0x18286be3c,0x18286bef4) size 184
18286be3c: pacibsp
18286be40: stp	x22, x21, [sp, #-0x30]!
18286be44: stp	x20, x19, [sp, #0x10]
18286be48: stp	x29, x30, [sp, #0x20]
18286be4c: add	x29, sp, #0x20
18286be50: mov	x20, x2
18286be54: mov	x21, x1
18286be58: mov	x19, x0
18286be5c: mov	w1, #0x1                ; =1
18286be60: bl	0x18286b770 <__ZL20event_is_tracked_forPK14SLSEventRecord19SLSEventTrackingUse>
18286be64: mov	x22, x0
18286be68: mov	x0, x21
18286be6c: bl	0x1828f72d4 <_CGXConnectionForConnectionID>
18286be70: mov	x21, x0
18286be74: mov	x0, x19
18286be78: bl	0x18289405c <_WSEventIsPerTargetPostableInteraction>
18286be7c: mov	x2, x0
18286be80: tbz	w22, #0x0, 0x18286beb8 <_WSEventQuarantineDecideAdmission+0x7c>
18286be84: mov	x0, x19
18286be88: mov	x1, x21
18286be8c: bl	0x18286b7bc <_WSEventQuarantineCheck>
18286be90: tbz	w0, #0x0, 0x18286becc <_WSEventQuarantineDecideAdmission+0x90>
18286be94: mov	w20, #0x1               ; =1
18286be98: mov	x0, x19
18286be9c: mov	w1, #0x1                ; =1
18286bea0: bl	0x18286b770 <__ZL20event_is_tracked_forPK14SLSEventRecord19SLSEventTrackingUse>
18286bea4: cbz	w0, 0x18286bee0 <_WSEventQuarantineDecideAdmission+0xa4>
18286bea8: strb	wzr, [x19, #0x110]
18286beac: movi.2d	v0, #0000000000000000
18286beb0: stp	q0, q0, [x19, #0xf0]
18286beb4: b	0x18286bee0 <_WSEventQuarantineDecideAdmission+0xa4>
18286beb8: mov	x0, x19
18286bebc: mov	x1, x21
18286bec0: bl	0x18286b8a0 <__ZL31live_activity_notify_of_routingP14SLSEventRecordP13CGXConnectionb>
18286bec4: mov	w20, #0x1               ; =1
18286bec8: b	0x18286bee0 <_WSEventQuarantineDecideAdmission+0xa4>
18286becc: mov	x0, x19
18286bed0: mov	x1, x21
18286bed4: mov	x2, x20
18286bed8: bl	0x18286bcf4 <_WSEventQuarantineLogDrop>
18286bedc: mov	w20, #0x0               ; =0
18286bee0: mov	x0, x20
18286bee4: ldp	x29, x30, [sp, #0x20]
18286bee8: ldp	x20, x19, [sp, #0x10]
18286beec: ldp	x22, x21, [sp], #0x30
18286bef0: retab
