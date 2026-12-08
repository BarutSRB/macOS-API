
/* WARNING: Removing unreachable block (ram,0x000182738f6c) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _WSAuditTokenGetMonitorEventsPermissionLevel(long *param_1)

{
  int iVar1;
  ulong uVar2;
  undefined8 *puVar3;
  undefined8 *puVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  uint uVar7;
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined8 uStack_310;
  undefined8 uStack_308;
  undefined8 uStack_300;
  undefined8 uStack_2f8;
  long lStack_2e8;
  undefined8 *puStack_2e0;
  undefined8 uStack_2d8;
  undefined8 ****ppppuStack_2d0;
  code *pcStack_2c8;
  undefined8 uStack_2c0;
  undefined8 uStack_2b8;
  undefined8 uStack_2b0;
  undefined8 uStack_2a8;
  long lStack_298;
  undefined8 ****ppppuStack_290;
  code *pcStack_288;
  undefined8 uStack_280;
  undefined8 uStack_278;
  undefined8 uStack_270;
  undefined8 uStack_268;
  long lStack_258;
  undefined8 ****ppppuStack_250;
  code *pcStack_248;
  undefined8 uStack_240;
  undefined8 uStack_238;
  undefined8 uStack_230;
  undefined8 uStack_228;
  long lStack_218;
  undefined8 ****ppppuStack_210;
  code *pcStack_208;
  undefined8 uStack_200;
  undefined8 uStack_1f8;
  undefined8 uStack_1f0;
  undefined8 uStack_1e8;
  long lStack_1d8;
  undefined1 auStack_1d0 [16];
  long ***ppplStack_1c0;
  code *pcStack_1b8;
  undefined8 uStack_1b0;
  undefined8 uStack_1a8;
  undefined8 uStack_1a0;
  undefined8 uStack_198;
  long lStack_188;
  long ***ppplStack_180;
  code *pcStack_178;
  undefined8 uStack_170;
  undefined8 uStack_168;
  undefined8 uStack_160;
  undefined8 uStack_158;
  undefined8 uStack_150;
  undefined8 uStack_140;
  undefined8 uStack_138;
  undefined8 uStack_130;
  undefined8 uStack_128;
  long lStack_118;
  long **pplStack_110;
  code *pcStack_108;
  undefined8 uStack_100;
  undefined8 uStack_f8;
  undefined8 uStack_f0;
  undefined8 uStack_e8;
  undefined8 uStack_e0;
  undefined8 uStack_d8;
  undefined8 uStack_d0;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined8 uStack_b8;
  undefined8 uStack_b0;
  undefined8 uStack_a8;
  long lStack_98;
  long *plStack_80;
  code *pcStack_78;
  long local_70;
  long lStack_68;
  long lStack_60;
  long lStack_58;
  long local_50;
  long lStack_48;
  long lStack_40;
  long lStack_38;
  long local_28;
  
  local_28 = *_DAT_1e01eb5c8;
  lStack_48 = param_1[1];
  local_50 = *param_1;
  lStack_38 = param_1[3];
  lStack_40 = param_1[2];
  uVar2 = _WSAuditTokenHoldsCachedProcessRight
                    (&local_50,&_kWSEntitlementMonitorEvent,_audit_token_has_entitlement);
  if ((uVar2 & 1) == 0) {
    lStack_48 = param_1[1];
    local_50 = *param_1;
    lStack_38 = param_1[3];
    lStack_40 = param_1[2];
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&local_50,&_kWSTCCServiceListenEvent,_audit_token_check_tcc_access);
    if ((uVar2 & 1) != 0) goto LAB_1827389c0;
    lStack_68 = param_1[1];
    local_70 = *param_1;
    lStack_58 = param_1[3];
    lStack_60 = param_1[2];
    if (_tcc_per_target_ff_enabled_onceToken != -1) {
      func_0x000188076560(&_tcc_per_target_ff_enabled_onceToken,&___block_literal_global_107);
    }
    if (_tcc_per_target_ff_enabled_enabled == '\x01') {
      uVar2 = _WSAuditTokenHoldsCachedProcessRight
                        (&local_70,&_kWSTCCServiceListenEventPerTarget,0x182739754);
      if ((int)uVar2 != 0) {
        iVar1 = _WSIsPerTargetTCCSupportAvailable();
        uVar7 = 1;
        if (iVar1 == 0) {
          uVar7 = 2;
        }
        uVar2 = (ulong)uVar7;
      }
    }
    else {
      uVar2 = 0;
    }
  }
  else {
LAB_1827389c0:
    uVar2 = 2;
  }
  if (*_DAT_1e01eb5c8 == local_28) {
    return uVar2;
  }
  auVar8 = func_0x00018806c140(uVar2);
  puVar4 = auVar8._8_8_;
  puVar3 = auVar8._0_8_;
  pcStack_78 = _WSAuditTokenCanMonitorEventsForTargetToken;
  lStack_98 = *_DAT_1e01eb5c8;
  uStack_b8 = puVar3[1];
  uStack_c0 = *puVar3;
  uStack_a8 = puVar3[3];
  uStack_b0 = puVar3[2];
  plStack_80 = (long *)((long)register0x00000008 + -0x10);
  iVar1 = _WSAuditTokenGetMonitorEventsPermissionLevel(&uStack_c0);
  if (iVar1 == 2) {
    uVar2 = 1;
  }
  else {
    if (iVar1 == 1) {
      uStack_d8 = puVar3[1];
      uStack_e0 = *puVar3;
      uStack_c8 = puVar3[3];
      uStack_d0 = puVar3[2];
      uStack_f8 = puVar4[1];
      uStack_100 = *puVar4;
      uStack_e8 = puVar4[3];
      uStack_f0 = puVar4[2];
      if (_tcc_per_target_ff_enabled_onceToken != -1) {
        func_0x000188076560(&_tcc_per_target_ff_enabled_onceToken,&___block_literal_global_107);
      }
      if (_tcc_per_target_ff_enabled_enabled == '\x01') {
        uVar2 = _SLAccessControlAuditTokenCheckForTarget
                          (&uStack_e0,&uStack_100,&cfstringStruct_1e226b758,0);
        goto LAB_182738b14;
      }
    }
    uVar2 = 0;
  }
LAB_182738b14:
  if (*_DAT_1e01eb5c8 == lStack_98) {
    return uVar2;
  }
  puVar4 = (undefined8 *)func_0x00018806c140(uVar2);
  pcStack_108 = _WSAuditTokenIsScreenCaptureAllowed;
  lStack_118 = *_DAT_1e01eb5c8;
  pplStack_110 = &plStack_80;
  if (DAT_1eb1e3400 == 0) {
    uStack_138 = puVar4[1];
    uStack_140 = *puVar4;
    uStack_128 = puVar4[3];
    uStack_130 = puVar4[2];
    uStack_168 = uRam00000001eb1e33e0;
    uStack_170 = __kWSTCCServiceScreenCapture;
    uStack_158 = uRam00000001eb1e33f0;
    uStack_160 = _DAT_1eb1e33e8;
    uStack_150 = DAT_1eb1e33f8;
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_140,&uStack_170,_audit_token_check_tcc_access);
  }
  else {
    uVar2 = (ulong)(DAT_1eb1e3400 == 1);
  }
  if (*_DAT_1e01eb5c8 == lStack_118) {
    return uVar2;
  }
  func_0x00018806c140(uVar2);
  pcStack_178 = _WSCallerHasAccessibilityUIEntitlement;
  lStack_188 = *_DAT_1e01eb5c8;
  ppplStack_180 = &pplStack_110;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_1a8 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_1b0 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_198 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_1a0 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_1b0,&_kWSEntitlementAccessibilityUI,_audit_token_has_entitlement);
  }
  if (*_DAT_1e01eb5c8 == lStack_188) {
    return uVar2;
  }
  auVar9 = func_0x00018806c140(uVar2);
  uVar6 = auVar9._8_8_;
  puVar4 = auVar9._0_8_;
  pcStack_1b8 = _audit_token_has_entitlement;
  lStack_1d8 = *_DAT_1e01eb5c8;
  uStack_1f8 = puVar4[1];
  uStack_200 = *puVar4;
  uStack_1e8 = puVar4[3];
  uStack_1f0 = puVar4[2];
  ppplStack_1c0 = (long ***)&ppplStack_180;
  auStack_1d0 = auVar8;
  uVar5 = func_0x000188080400(0,&uStack_200);
  uVar2 = __ZN12_GLOBAL__N_122sec_task_value_is_trueEP9__SecTaskPK10__CFString(uVar5,uVar6);
  if (*_DAT_1e01eb5c8 == lStack_1d8) {
    return uVar2;
  }
  func_0x00018806c140();
  pcStack_208 = _WSCallerHasMenuBarAgentEntitlement;
  lStack_218 = *_DAT_1e01eb5c8;
  ppppuStack_210 = &ppplStack_1c0;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_238 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_240 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_228 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_230 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar5 = func_0x000188080400(0,&uStack_240);
    uVar2 = __ZN12_GLOBAL__N_122sec_task_value_is_trueEP9__SecTaskPK10__CFString
                      (uVar5,&cfstringStruct_1e226b418);
  }
  if (*_DAT_1e01eb5c8 == lStack_218) {
    return uVar2;
  }
  puVar4 = (undefined8 *)func_0x00018806c140(uVar2);
  pcStack_248 = _WSAuditTokenHasSystemGestureEntitlement;
  lStack_258 = *_DAT_1e01eb5c8;
  uStack_278 = puVar4[1];
  uStack_280 = *puVar4;
  uStack_268 = puVar4[3];
  uStack_270 = puVar4[2];
  ppppuStack_250 = &ppppuStack_210;
  uVar2 = _WSAuditTokenHoldsCachedProcessRight
                    (&uStack_280,&_kWSEntitlementSystemGestures,_audit_token_has_entitlement);
  if (*_DAT_1e01eb5c8 == lStack_258) {
    return uVar2;
  }
  func_0x00018806c140();
  pcStack_288 = _WSCallerHasScreenWatcherExemptionEntitlement;
  lStack_298 = *_DAT_1e01eb5c8;
  ppppuStack_290 = &ppppuStack_250;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_2b8 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_2c0 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_2a8 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_2b0 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_2c0,&_kWSEntitlementScreenWatcherExemption,
                       _audit_token_has_entitlement);
  }
  if (*_DAT_1e01eb5c8 == lStack_298) {
    return uVar2;
  }
  uVar5 = func_0x00018806c140(uVar2);
  pcStack_2c8 = __ZL22caller_has_entitlementPK10__CFString;
  lStack_2e8 = *_DAT_1e01eb5c8;
  puStack_2e0 = puVar3;
  uStack_2d8 = uVar6;
  ppppuStack_2d0 = &ppppuStack_290;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_308 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_310 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_2f8 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_300 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar6 = func_0x000188080400(0,&uStack_310);
    uVar2 = __ZN12_GLOBAL__N_122sec_task_value_is_trueEP9__SecTaskPK10__CFString(uVar6,uVar5);
  }
  if (*_DAT_1e01eb5c8 == lStack_2e8) {
    return uVar2;
  }
  func_0x00018806c140(uVar2);
  uVar2 = __ZL22caller_has_entitlementPK10__CFString(&cfstringStruct_1e226b538);
  if (((uVar2 & 1) == 0) &&
     (uVar2 = __ZL22caller_has_entitlementPK10__CFString(&cfstringStruct_1e226b518),
     (uVar2 & 1) == 0)) {
    uVar2 = __ZL22caller_has_entitlementPK10__CFString(&cfstringStruct_1e226b4f8);
    return uVar2;
  }
  return 1;
}

