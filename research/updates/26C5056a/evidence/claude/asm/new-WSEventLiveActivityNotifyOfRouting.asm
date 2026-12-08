; 27.3-26C5056a-arm64e SkyLight _WSEventLiveActivityNotifyOfRouting
; LC_FUNCTION_STARTS interval [0x18286b850,0x18286b8a0) size 80
18286b850: pacibsp
18286b854: stp	x20, x19, [sp, #-0x20]!
18286b858: stp	x29, x30, [sp, #0x10]
18286b85c: add	x29, sp, #0x10
18286b860: mov	x19, x0
18286b864: mov	x0, x1
18286b868: bl	0x1828f72d4 <_CGXConnectionForConnectionID>
18286b86c: mov	x20, x0
18286b870: mov	x0, x19
18286b874: bl	0x18289405c <_WSEventIsPerTargetPostableInteraction>
18286b878: mov	x2, x0
18286b87c: mov	x0, x19
18286b880: mov	x1, x20
18286b884: ldp	x29, x30, [sp, #0x10]
18286b888: ldp	x20, x19, [sp], #0x20
18286b88c: autibsp
18286b890: eor	x16, x30, x30, lsl #1
18286b894: tbz	x16, #0x3e, 0x18286b89c <_WSEventLiveActivityNotifyOfRouting+0x4c>
18286b898: brk	#0xc471
18286b89c: b	0x18286b8a0 <__ZL31live_activity_notify_of_routingP14SLSEventRecordP13CGXConnectionb>
