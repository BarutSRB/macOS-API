; 27.3-26C5056a-arm64e SkyLight _WSAuditTokenGetPostEventsPermissionLevel
; LC_FUNCTION_STARTS interval [0x182738484,0x182738550) size 204
182738484: pacibsp
182738488: sub	sp, sp, #0x50
18273848c: stp	x20, x19, [sp, #0x30]
182738490: stp	x29, x30, [sp, #0x40]
182738494: add	x29, sp, #0x40
182738498: mov	x19, x0
18273849c: adrp	x8, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
1827384a0: ldr	x8, [x8, #0x5f0]
1827384a4: ldr	x8, [x8]
1827384a8: stur	x8, [x29, #-0x18]
1827384ac: ldp	q0, q1, [x0]
1827384b0: stp	q0, q1, [sp]
1827384b4: mov	x0, sp
1827384b8: bl	0x182738550 <_audit_token_is_unlimited>
1827384bc: tbz	w0, #0x0, 0x1827384c8 <_WSAuditTokenGetPostEventsPermissionLevel+0x44>
1827384c0: mov	w0, #0x4                ; =4
1827384c4: b	0x182738524 <_WSAuditTokenGetPostEventsPermissionLevel+0xa0>
1827384c8: ldp	q0, q1, [x19]
1827384cc: stp	q0, q1, [sp]
1827384d0: adrp	x1, 0x1e025d000 <___block_descriptor_32_e899_v16?0^{CGXSession=IiIIIi{CGXCredentials=II}{CGXCredentials=II}B**^*BBBIBBBBII^{__CFDictionary}^{__CFDictionary}^{__CFDictionary}IIB^{CGXSessionWindowData}^{ZoomManager}^{CGXSessionDisplayZoomData}^{WSSessionWorkspaceData}^{CGXSessionConnectionData}^{CGXSessionConfigurationData}^{WSSessionDisplayPreferencesData}^{CGXSessionDFRData}^{CGXSessionEventData}^{CGXSessionPackageData}^{CGXSessionProcessData}^{CGXSessionDisplayData}^{SessionData}^{WSSessionDisplayConfigData}^{WSCursorData}^{CGXSessionDisplayStreamData}^{WSMessageTraceSessionData}^{WSSessionStructuralRegionData}^{CGXSessionHMDData}^{WSSessionDisplayUpdateData}^{DesktopEffectsSessionData}^{SchedulerSessionData}^{ThrottlingSessionData}^vQ^{WSSessionCaptureData}iiB^{CGXWindow}^{CGXWindow}^{CGXWindow}IBIdBB^{CGXSessionWindowOverrideResolutionData}^{CGXSessionWindowPixelDimensionsHintData}^{CGXSessionUtilityDisplayControllerData}ii}8l+0x10>
1827384d4: add	x1, x1, #0x790
1827384d8: adrp	x16, 0x182739000 <_tccResetNotificationPortDataHandler>
1827384dc: add	x16, x16, #0x640
1827384e0: paciza	x16
1827384e4: mov	x2, x16
1827384e8: mov	x0, sp
1827384ec: bl	0x1827391d4 <_WSAuditTokenHoldsCachedProcessRight>
1827384f0: tbz	w0, #0x0, 0x1827384fc <_WSAuditTokenGetPostEventsPermissionLevel+0x78>
1827384f4: mov	w0, #0x2                ; =2
1827384f8: b	0x182738524 <_WSAuditTokenGetPostEventsPermissionLevel+0xa0>
1827384fc: ldp	q0, q1, [x19]
182738500: stp	q0, q1, [sp]
182738504: adrp	x1, 0x1e025d000 <___block_descriptor_32_e899_v16?0^{CGXSession=IiIIIi{CGXCredentials=II}{CGXCredentials=II}B**^*BBBIBBBBII^{__CFDictionary}^{__CFDictionary}^{__CFDictionary}IIB^{CGXSessionWindowData}^{ZoomManager}^{CGXSessionDisplayZoomData}^{WSSessionWorkspaceData}^{CGXSessionConnectionData}^{CGXSessionConfigurationData}^{WSSessionDisplayPreferencesData}^{CGXSessionDFRData}^{CGXSessionEventData}^{CGXSessionPackageData}^{CGXSessionProcessData}^{CGXSessionDisplayData}^{SessionData}^{WSSessionDisplayConfigData}^{WSCursorData}^{CGXSessionDisplayStreamData}^{WSMessageTraceSessionData}^{WSSessionStructuralRegionData}^{CGXSessionHMDData}^{WSSessionDisplayUpdateData}^{DesktopEffectsSessionData}^{SchedulerSessionData}^{ThrottlingSessionData}^vQ^{WSSessionCaptureData}iiB^{CGXWindow}^{CGXWindow}^{CGXWindow}IBIdBB^{CGXSessionWindowOverrideResolutionData}^{CGXSessionWindowPixelDimensionsHintData}^{CGXSessionUtilityDisplayControllerData}ii}8l+0x10>
182738508: add	x1, x1, #0x760
18273850c: adrp	x16, 0x182739000 <_tccResetNotificationPortDataHandler>
182738510: add	x16, x16, #0x438
182738514: paciza	x16
182738518: mov	x2, x16
18273851c: mov	x0, sp
182738520: bl	0x1827391d4 <_WSAuditTokenHoldsCachedProcessRight>
182738524: ldur	x8, [x29, #-0x18]
182738528: adrp	x9, 0x1e01ef000 <_objc_msgSend$zeroingContainer+0x5d4bb800>
18273852c: ldr	x9, [x9, #0x5f0]
182738530: ldr	x9, [x9]
182738534: cmp	x9, x8
182738538: b.ne	0x18273854c <_WSAuditTokenGetPostEventsPermissionLevel+0xc8>
18273853c: ldp	x29, x30, [sp, #0x40]
182738540: ldp	x20, x19, [sp, #0x30]
182738544: add	sp, sp, #0x50
182738548: retab
18273854c: bl	0x18806c140 <_objc_msgSend$zeroingContainer+0x5338940>
