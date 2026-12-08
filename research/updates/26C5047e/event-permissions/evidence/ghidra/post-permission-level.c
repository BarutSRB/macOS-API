
/* WARNING: Removing unreachable block (ram,0x000182738f6c) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _WSAuditTokenGetPostEventsPermissionLevel(long *param_1)

{
  int iVar1;
  ulong uVar2;
  undefined8 *puVar3;
  undefined8 *puVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 *puVar7;
  undefined8 *puVar8;
  code *pcVar9;
  uint uVar10;
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  undefined8 uStack_420;
  undefined8 uStack_418;
  undefined8 uStack_410;
  undefined8 uStack_408;
  long lStack_3f8;
  undefined8 *puStack_3f0;
  undefined8 uStack_3e8;
  undefined8 ****ppppuStack_3e0;
  code *pcStack_3d8;
  undefined8 uStack_3d0;
  undefined8 uStack_3c8;
  undefined8 uStack_3c0;
  undefined8 uStack_3b8;
  long lStack_3a8;
  undefined8 ****ppppuStack_3a0;
  code *pcStack_398;
  undefined8 uStack_390;
  undefined8 uStack_388;
  undefined8 uStack_380;
  undefined8 uStack_378;
  long lStack_368;
  undefined8 ****ppppuStack_360;
  code *pcStack_358;
  undefined8 uStack_350;
  undefined8 uStack_348;
  undefined8 uStack_340;
  undefined8 uStack_338;
  long lStack_328;
  undefined8 ****ppppuStack_320;
  code *pcStack_318;
  undefined8 uStack_310;
  undefined8 uStack_308;
  undefined8 uStack_300;
  undefined8 uStack_2f8;
  long lStack_2e8;
  undefined1 auStack_2e0 [16];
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
  undefined8 uStack_260;
  undefined8 uStack_250;
  undefined8 uStack_248;
  undefined8 uStack_240;
  undefined8 uStack_238;
  long lStack_228;
  long ***ppplStack_220;
  code *pcStack_218;
  undefined8 uStack_210;
  undefined8 uStack_208;
  undefined8 uStack_200;
  undefined8 uStack_1f8;
  undefined8 uStack_1f0;
  undefined8 uStack_1e8;
  undefined8 uStack_1e0;
  undefined8 uStack_1d8;
  undefined8 uStack_1d0;
  undefined8 uStack_1c8;
  undefined8 uStack_1c0;
  undefined8 uStack_1b8;
  long lStack_1a8;
  undefined8 *puStack_1a0;
  undefined8 *puStack_198;
  long ***ppplStack_190;
  code *pcStack_188;
  undefined8 uStack_180;
  undefined8 uStack_178;
  undefined8 uStack_170;
  undefined8 uStack_168;
  undefined8 uStack_160;
  undefined8 uStack_158;
  undefined8 uStack_150;
  undefined8 uStack_148;
  long lStack_138;
  undefined8 *puStack_130;
  code *pcStack_128;
  long **pplStack_120;
  code *pcStack_118;
  undefined8 uStack_110;
  undefined8 uStack_108;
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
  long lStack_a8;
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
  pcVar9 = _audit_token_check_tcc_access;
  uVar2 = _WSAuditTokenHoldsCachedProcessRight(&local_50,&_kWSTCCServicePostEvent);
  if ((uVar2 & 1) == 0) {
    lStack_68 = param_1[1];
    local_70 = *param_1;
    lStack_58 = param_1[3];
    lStack_60 = param_1[2];
    if (_tcc_per_target_ff_enabled_onceToken != -1) {
      func_0x000188076560(&_tcc_per_target_ff_enabled_onceToken,&___block_literal_global_107);
    }
    if (_tcc_per_target_ff_enabled_enabled == '\x01') {
      pcVar9 = (code *)0x182739754;
      uVar2 = _WSAuditTokenHoldsCachedProcessRight(&local_70,&_kWSTCCServicePostEventPerTarget);
      if ((int)uVar2 != 0) {
        iVar1 = _WSIsPerTargetTCCSupportAvailable();
        uVar10 = 1;
        if (iVar1 == 0) {
          uVar10 = 2;
        }
        uVar2 = (ulong)uVar10;
      }
    }
    else {
      uVar2 = 0;
    }
  }
  else {
    uVar2 = 2;
  }
  if (*_DAT_1e01eb5c8 == local_28) {
    return uVar2;
  }
  auVar11 = func_0x00018806c140(uVar2);
  puVar7 = auVar11._8_8_;
  puVar3 = auVar11._0_8_;
  pcStack_78 = _WSAuditTokenCanPostEventsToTargetToken;
  lStack_a8 = *_DAT_1e01eb5c8;
  uStack_c8 = puVar3[1];
  uStack_d0 = *puVar3;
  uStack_b8 = puVar3[3];
  uStack_c0 = puVar3[2];
  plStack_80 = (long *)((long)register0x00000008 + -0x10);
  iVar1 = _WSAuditTokenGetPostEventsPermissionLevel(&uStack_d0);
  if (iVar1 == 2) {
    uVar2 = 1;
  }
  else {
    if (iVar1 == 1) {
      uStack_e8 = puVar3[1];
      uStack_f0 = *puVar3;
      uStack_d8 = puVar3[3];
      uStack_e0 = puVar3[2];
      uStack_108 = puVar7[1];
      uStack_110 = *puVar7;
      uStack_f8 = puVar7[3];
      uStack_100 = puVar7[2];
      if (_tcc_per_target_ff_enabled_onceToken != -1) {
        func_0x000188076560(&_tcc_per_target_ff_enabled_onceToken,&___block_literal_global_107);
      }
      if (_tcc_per_target_ff_enabled_enabled == '\x01') {
        uVar2 = _SLAccessControlAuditTokenCheckForTarget
                          (&uStack_f0,&uStack_110,&cfstringStruct_1e226b738,pcVar9);
        goto LAB_1827388f8;
      }
    }
    uVar2 = 0;
  }
LAB_1827388f8:
  if (*_DAT_1e01eb5c8 == lStack_a8) {
    return uVar2;
  }
  puVar3 = (undefined8 *)func_0x00018806c140(uVar2);
  pcStack_118 = _WSAuditTokenGetMonitorEventsPermissionLevel;
  lStack_138 = *_DAT_1e01eb5c8;
  uStack_158 = puVar3[1];
  uStack_160 = *puVar3;
  uStack_148 = puVar3[3];
  uStack_150 = puVar3[2];
  puStack_130 = puVar7;
  pcStack_128 = pcVar9;
  pplStack_120 = &plStack_80;
  uVar2 = _WSAuditTokenHoldsCachedProcessRight
                    (&uStack_160,&_kWSEntitlementMonitorEvent,_audit_token_has_entitlement);
  if ((uVar2 & 1) == 0) {
    uStack_158 = puVar3[1];
    uStack_160 = *puVar3;
    uStack_148 = puVar3[3];
    uStack_150 = puVar3[2];
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_160,&_kWSTCCServiceListenEvent,_audit_token_check_tcc_access);
    if ((uVar2 & 1) != 0) goto LAB_1827389c0;
    uStack_178 = puVar3[1];
    uStack_180 = *puVar3;
    uStack_168 = puVar3[3];
    uStack_170 = puVar3[2];
    if (_tcc_per_target_ff_enabled_onceToken != -1) {
      func_0x000188076560(&_tcc_per_target_ff_enabled_onceToken,&___block_literal_global_107);
    }
    if (_tcc_per_target_ff_enabled_enabled == '\x01') {
      uVar2 = _WSAuditTokenHoldsCachedProcessRight
                        (&uStack_180,&_kWSTCCServiceListenEventPerTarget,0x182739754);
      if ((int)uVar2 != 0) {
        iVar1 = _WSIsPerTargetTCCSupportAvailable();
        uVar10 = 1;
        if (iVar1 == 0) {
          uVar10 = 2;
        }
        uVar2 = (ulong)uVar10;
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
  if (*_DAT_1e01eb5c8 == lStack_138) {
    return uVar2;
  }
  auVar11 = func_0x00018806c140(uVar2);
  puVar8 = auVar11._8_8_;
  puVar4 = auVar11._0_8_;
  pcStack_188 = _WSAuditTokenCanMonitorEventsForTargetToken;
  lStack_1a8 = *_DAT_1e01eb5c8;
  uStack_1c8 = puVar4[1];
  uStack_1d0 = *puVar4;
  uStack_1b8 = puVar4[3];
  uStack_1c0 = puVar4[2];
  puStack_1a0 = puVar7;
  puStack_198 = puVar3;
  ppplStack_190 = &pplStack_120;
  iVar1 = _WSAuditTokenGetMonitorEventsPermissionLevel(&uStack_1d0);
  if (iVar1 == 2) {
    uVar2 = 1;
  }
  else {
    if (iVar1 == 1) {
      uStack_1e8 = puVar4[1];
      uStack_1f0 = *puVar4;
      uStack_1d8 = puVar4[3];
      uStack_1e0 = puVar4[2];
      uStack_208 = puVar8[1];
      uStack_210 = *puVar8;
      uStack_1f8 = puVar8[3];
      uStack_200 = puVar8[2];
      if (_tcc_per_target_ff_enabled_onceToken != -1) {
        func_0x000188076560(&_tcc_per_target_ff_enabled_onceToken,&___block_literal_global_107);
      }
      if (_tcc_per_target_ff_enabled_enabled == '\x01') {
        uVar2 = _SLAccessControlAuditTokenCheckForTarget
                          (&uStack_1f0,&uStack_210,&cfstringStruct_1e226b758,0);
        goto LAB_182738b14;
      }
    }
    uVar2 = 0;
  }
LAB_182738b14:
  if (*_DAT_1e01eb5c8 == lStack_1a8) {
    return uVar2;
  }
  puVar3 = (undefined8 *)func_0x00018806c140(uVar2);
  pcStack_218 = _WSAuditTokenIsScreenCaptureAllowed;
  lStack_228 = *_DAT_1e01eb5c8;
  ppplStack_220 = (long ***)&ppplStack_190;
  if (DAT_1eb1e3400 == 0) {
    uStack_248 = puVar3[1];
    uStack_250 = *puVar3;
    uStack_238 = puVar3[3];
    uStack_240 = puVar3[2];
    uStack_278 = uRam00000001eb1e33e0;
    uStack_280 = __kWSTCCServiceScreenCapture;
    uStack_268 = uRam00000001eb1e33f0;
    uStack_270 = _DAT_1eb1e33e8;
    uStack_260 = DAT_1eb1e33f8;
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_250,&uStack_280,_audit_token_check_tcc_access);
  }
  else {
    uVar2 = (ulong)(DAT_1eb1e3400 == 1);
  }
  if (*_DAT_1e01eb5c8 == lStack_228) {
    return uVar2;
  }
  func_0x00018806c140(uVar2);
  pcStack_288 = _WSCallerHasAccessibilityUIEntitlement;
  lStack_298 = *_DAT_1e01eb5c8;
  ppppuStack_290 = &ppplStack_220;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_2b8 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_2c0 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_2a8 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_2b0 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_2c0,&_kWSEntitlementAccessibilityUI,_audit_token_has_entitlement);
  }
  if (*_DAT_1e01eb5c8 == lStack_298) {
    return uVar2;
  }
  auVar12 = func_0x00018806c140(uVar2);
  uVar6 = auVar12._8_8_;
  puVar3 = auVar12._0_8_;
  pcStack_2c8 = _audit_token_has_entitlement;
  lStack_2e8 = *_DAT_1e01eb5c8;
  uStack_308 = puVar3[1];
  uStack_310 = *puVar3;
  uStack_2f8 = puVar3[3];
  uStack_300 = puVar3[2];
  ppppuStack_2d0 = &ppppuStack_290;
  auStack_2e0 = auVar11;
  uVar5 = func_0x000188080400(0,&uStack_310);
  uVar2 = __ZN12_GLOBAL__N_122sec_task_value_is_trueEP9__SecTaskPK10__CFString(uVar5,uVar6);
  if (*_DAT_1e01eb5c8 == lStack_2e8) {
    return uVar2;
  }
  func_0x00018806c140();
  pcStack_318 = _WSCallerHasMenuBarAgentEntitlement;
  lStack_328 = *_DAT_1e01eb5c8;
  ppppuStack_320 = &ppppuStack_2d0;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_348 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_350 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_338 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_340 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar5 = func_0x000188080400(0,&uStack_350);
    uVar2 = __ZN12_GLOBAL__N_122sec_task_value_is_trueEP9__SecTaskPK10__CFString
                      (uVar5,&cfstringStruct_1e226b418);
  }
  if (*_DAT_1e01eb5c8 == lStack_328) {
    return uVar2;
  }
  puVar3 = (undefined8 *)func_0x00018806c140(uVar2);
  pcStack_358 = _WSAuditTokenHasSystemGestureEntitlement;
  lStack_368 = *_DAT_1e01eb5c8;
  uStack_388 = puVar3[1];
  uStack_390 = *puVar3;
  uStack_378 = puVar3[3];
  uStack_380 = puVar3[2];
  ppppuStack_360 = &ppppuStack_320;
  uVar2 = _WSAuditTokenHoldsCachedProcessRight
                    (&uStack_390,&_kWSEntitlementSystemGestures,_audit_token_has_entitlement);
  if (*_DAT_1e01eb5c8 == lStack_368) {
    return uVar2;
  }
  func_0x00018806c140();
  pcStack_398 = _WSCallerHasScreenWatcherExemptionEntitlement;
  lStack_3a8 = *_DAT_1e01eb5c8;
  ppppuStack_3a0 = &ppppuStack_360;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_3c8 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_3d0 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_3b8 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_3c0 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_3d0,&_kWSEntitlementScreenWatcherExemption,
                       _audit_token_has_entitlement);
  }
  if (*_DAT_1e01eb5c8 == lStack_3a8) {
    return uVar2;
  }
  uVar5 = func_0x00018806c140(uVar2);
  pcStack_3d8 = __ZL22caller_has_entitlementPK10__CFString;
  lStack_3f8 = *_DAT_1e01eb5c8;
  puStack_3f0 = puVar4;
  uStack_3e8 = uVar6;
  ppppuStack_3e0 = &ppppuStack_3a0;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_418 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_420 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_408 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_410 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar6 = func_0x000188080400(0,&uStack_420);
    uVar2 = __ZN12_GLOBAL__N_122sec_task_value_is_trueEP9__SecTaskPK10__CFString(uVar6,uVar5);
  }
  if (*_DAT_1e01eb5c8 == lStack_3f8) {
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

