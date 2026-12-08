; 27.3-26C5056a-arm64e SkyLight __ZL21fetch_tap_owner_flagsv
; LC_FUNCTION_STARTS interval [0x1829ee194,0x1829ee2f0) size 348
1829ee194: pacibsp
1829ee198: sub	sp, sp, #0xc0
1829ee19c: stp	x20, x19, [sp, #0xa0]
1829ee1a0: stp	x29, x30, [sp, #0xb0]
1829ee1a4: add	x29, sp, #0xb0
1829ee1a8: adrp	x8, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
1829ee1ac: ldr	x8, [x8, #0x5f0]
1829ee1b0: ldr	x8, [x8]
1829ee1b4: stur	x8, [x29, #-0x18]
1829ee1b8: adrp	x8, 0x1eb1ee000 <_gIdleQueue+0x60>
1829ee1bc: ldr	x19, [x8, #0x438]
1829ee1c0: cbz	x19, 0x1829ee2b4 <__ZL21fetch_tap_owner_flagsv+0x120>
1829ee1c4: ldr	w8, [x19, #0x4]
1829ee1c8: cmp	w8, #0x34
1829ee1cc: b.hs	0x1829ee1d8 <__ZL21fetch_tap_owner_flagsv+0x44>
1829ee1d0: mov	w19, #0x0               ; =0
1829ee1d4: b	0x1829ee2b4 <__ZL21fetch_tap_owner_flagsv+0x120>
1829ee1d8: ldur	q0, [x19, #0x14]
1829ee1dc: ldur	q1, [x19, #0x24]
1829ee1e0: stp	q0, q1, [sp]
1829ee1e4: adrp	x1, 0x1e025d000 <___block_descriptor_32_e899_v16?0^{CGXSession=IiIIIi{CGXCredentials=II}{CGXCredentials=II}B**^*BBBIBBBBII^{__CFDictionary}^{__CFDictionary}^{__CFDictionary}IIB^{CGXSessionWindowData}^{ZoomManager}^{CGXSessionDisplayZoomData}^{WSSessionWorkspaceData}^{CGXSessionConnectionData}^{CGXSessionConfigurationData}^{WSSessionDisplayPreferencesData}^{CGXSessionDFRData}^{CGXSessionEventData}^{CGXSessionPackageData}^{CGXSessionProcessData}^{CGXSessionDisplayData}^{SessionData}^{WSSessionDisplayConfigData}^{WSCursorData}^{CGXSessionDisplayStreamData}^{WSMessageTraceSessionData}^{WSSessionStructuralRegionData}^{CGXSessionHMDData}^{WSSessionDisplayUpdateData}^{DesktopEffectsSessionData}^{SchedulerSessionData}^{ThrottlingSessionData}^vQ^{WSSessionCaptureData}iiB^{CGXWindow}^{CGXWindow}^{CGXWindow}IBIdBB^{CGXSessionWindowOverrideResolutionData}^{CGXSessionWindowPixelDimensionsHintData}^{CGXSessionUtilityDisplayControllerData}ii}8l+0x10>
1829ee1e8: add	x1, x1, #0x870
1829ee1ec: adrp	x16, 0x182738000 <-[WSHIDIncomingServiceConnectionManager handleIncomingTouchStreamConnection:]+0x19c>
1829ee1f0: add	x16, x16, #0x99c
1829ee1f4: paciza	x16
1829ee1f8: mov	x2, x16
1829ee1fc: mov	x0, sp
1829ee200: bl	0x1827391d4 <_WSAuditTokenHoldsCachedProcessRight>
1829ee204: cbz	w0, 0x1829ee240 <__ZL21fetch_tap_owner_flagsv+0xac>
1829ee208: movi.16b	v0, #0xaa
1829ee20c: stp	q0, q0, [sp, #0x70]
1829ee210: stp	q0, q0, [sp, #0x50]
1829ee214: stp	q0, q0, [sp, #0x30]
1829ee218: stp	q0, q0, [sp, #0x10]
1829ee21c: str	q0, [sp]
1829ee220: adrp	x0, 0x182c9c000 <__ZL26hid_usb_apple_2_adb_keymap+0x1c490>
1829ee224: add	x0, x0, #0xaa2
1829ee228: mov	x1, sp
1829ee22c: bl	0x18806ed10 <_objc_msgSend$zeroingContainer+0x533b510>
1829ee230: mov	w8, #0x4                ; =4
1829ee234: cmp	w0, #0x0
1829ee238: csel	w20, wzr, w8, lt
1829ee23c: b	0x1829ee244 <__ZL21fetch_tap_owner_flagsv+0xb0>
1829ee240: mov	w20, #0x0               ; =0
1829ee244: ldur	q0, [x19, #0x14]
1829ee248: ldur	q1, [x19, #0x24]
1829ee24c: stp	q0, q1, [sp]
1829ee250: adrp	x1, 0x1e025d000 <___block_descriptor_32_e899_v16?0^{CGXSession=IiIIIi{CGXCredentials=II}{CGXCredentials=II}B**^*BBBIBBBBII^{__CFDictionary}^{__CFDictionary}^{__CFDictionary}IIB^{CGXSessionWindowData}^{ZoomManager}^{CGXSessionDisplayZoomData}^{WSSessionWorkspaceData}^{CGXSessionConnectionData}^{CGXSessionConfigurationData}^{WSSessionDisplayPreferencesData}^{CGXSessionDFRData}^{CGXSessionEventData}^{CGXSessionPackageData}^{CGXSessionProcessData}^{CGXSessionDisplayData}^{SessionData}^{WSSessionDisplayConfigData}^{WSCursorData}^{CGXSessionDisplayStreamData}^{WSMessageTraceSessionData}^{WSSessionStructuralRegionData}^{CGXSessionHMDData}^{WSSessionDisplayUpdateData}^{DesktopEffectsSessionData}^{SchedulerSessionData}^{ThrottlingSessionData}^vQ^{WSSessionCaptureData}iiB^{CGXWindow}^{CGXWindow}^{CGXWindow}IBIdBB^{CGXSessionWindowOverrideResolutionData}^{CGXSessionWindowPixelDimensionsHintData}^{CGXSessionUtilityDisplayControllerData}ii}8l+0x10>
1829ee254: add	x1, x1, #0x898
1829ee258: adrp	x16, 0x182738000 <-[WSHIDIncomingServiceConnectionManager handleIncomingTouchStreamConnection:]+0x19c>
1829ee25c: add	x16, x16, #0x99c
1829ee260: paciza	x16
1829ee264: mov	x2, x16
1829ee268: mov	x0, sp
1829ee26c: bl	0x1827391d4 <_WSAuditTokenHoldsCachedProcessRight>
1829ee270: orr	w8, w20, #0x8
1829ee274: cmp	w0, #0x0
1829ee278: csel	w20, w8, w20, ne
1829ee27c: ldur	q0, [x19, #0x14]
1829ee280: ldur	q1, [x19, #0x24]
1829ee284: stp	q0, q1, [sp]
1829ee288: mov	x0, sp
1829ee28c: bl	0x1827386c0 <_WSAuditTokenGetMonitorEventsPermissionLevel>
1829ee290: cmp	w0, #0x4
1829ee294: b.eq	0x1829ee2a0 <__ZL21fetch_tap_owner_flagsv+0x10c>
1829ee298: cmp	w0, #0x2
1829ee29c: b.ne	0x1829ee2a8 <__ZL21fetch_tap_owner_flagsv+0x114>
1829ee2a0: orr	w19, w20, #0x2
1829ee2a4: b	0x1829ee2b4 <__ZL21fetch_tap_owner_flagsv+0x120>
1829ee2a8: orr	w8, w20, #0x10
1829ee2ac: cmp	w0, #0x1
1829ee2b0: csel	w19, w8, w20, eq
1829ee2b4: bl	0x1827383e0 <_CGXGetLastMessageCredentials>
1829ee2b8: cmp	w0, #0x0
1829ee2bc: cset	w8, eq
1829ee2c0: ldur	x9, [x29, #-0x18]
1829ee2c4: adrp	x10, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
1829ee2c8: ldr	x10, [x10, #0x5f0]
1829ee2cc: ldr	x10, [x10]
1829ee2d0: cmp	x10, x9
1829ee2d4: b.ne	0x1829ee2ec <__ZL21fetch_tap_owner_flagsv+0x158>
1829ee2d8: orr	w0, w19, w8
1829ee2dc: ldp	x29, x30, [sp, #0xb0]
1829ee2e0: ldp	x20, x19, [sp, #0xa0]
1829ee2e4: add	sp, sp, #0xc0
1829ee2e8: retab
1829ee2ec: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5338940>
