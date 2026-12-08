
/* WARNING: Removing unreachable block (ram,0x000182738f6c) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _WSAuditTokenCanPostEventsToTargetToken(undefined8 *param_1,long *param_2,undefined8 param_3)

{
  int iVar1;
  ulong uVar2;
  undefined8 *puVar3;
  undefined8 *puVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 *puVar7;
  uint uVar8;
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined8 uStack_3b0;
  undefined8 uStack_3a8;
  undefined8 uStack_3a0;
  undefined8 uStack_398;
  long lStack_388;
  undefined8 *puStack_380;
  undefined8 uStack_378;
  undefined8 ****ppppuStack_370;
  code *pcStack_368;
  undefined8 uStack_360;
  undefined8 uStack_358;
  undefined8 uStack_350;
  undefined8 uStack_348;
  long lStack_338;
  undefined8 ****ppppuStack_330;
  code *pcStack_328;
  undefined8 uStack_320;
  undefined8 uStack_318;
  undefined8 uStack_310;
  undefined8 uStack_308;
  long lStack_2f8;
  undefined8 ****ppppuStack_2f0;
  code *pcStack_2e8;
  undefined8 uStack_2e0;
  undefined8 uStack_2d8;
  undefined8 uStack_2d0;
  undefined8 uStack_2c8;
  long lStack_2b8;
  undefined8 ****ppppuStack_2b0;
  code *pcStack_2a8;
  undefined8 uStack_2a0;
  undefined8 uStack_298;
  undefined8 uStack_290;
  undefined8 uStack_288;
  long lStack_278;
  undefined1 auStack_270 [16];
  undefined8 ****ppppuStack_260;
  code *pcStack_258;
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
  undefined8 uStack_1e0;
  undefined8 uStack_1d8;
  undefined8 uStack_1d0;
  undefined8 uStack_1c8;
  long lStack_1b8;
  long **pplStack_1b0;
  code *pcStack_1a8;
  undefined8 uStack_1a0;
  undefined8 uStack_198;
  undefined8 uStack_190;
  undefined8 uStack_188;
  undefined8 uStack_180;
  undefined8 uStack_178;
  undefined8 uStack_170;
  undefined8 uStack_168;
  undefined8 uStack_160;
  undefined8 uStack_158;
  undefined8 uStack_150;
  undefined8 uStack_148;
  long lStack_138;
  long *plStack_130;
  undefined8 *puStack_128;
  long *plStack_120;
  code *pcStack_118;
  undefined8 uStack_110;
  undefined8 uStack_108;
  undefined8 uStack_100;
  undefined8 uStack_f8;
  undefined8 uStack_f0;
  undefined8 uStack_e8;
  undefined8 uStack_e0;
  undefined8 uStack_d8;
  long lStack_c8;
  long *plStack_c0;
  undefined8 uStack_b8;
  long lStack_b0;
  code *pcStack_a8;
  long local_a0;
  long lStack_98;
  long lStack_90;
  long lStack_88;
  undefined8 local_80;
  undefined8 uStack_78;
  undefined8 uStack_70;
  undefined8 uStack_68;
  undefined8 local_60;
  undefined8 uStack_58;
  undefined8 uStack_50;
  undefined8 uStack_48;
  undefined8 local_38;
  
  local_38 = *_DAT_1e01eb5c8;
  uStack_58 = param_1[1];
  local_60 = *param_1;
  uStack_48 = param_1[3];
  uStack_50 = param_1[2];
  iVar1 = _WSAuditTokenGetPostEventsPermissionLevel(&local_60);
  if (iVar1 == 2) {
    uVar2 = 1;
  }
  else {
    if (iVar1 == 1) {
      uStack_78 = param_1[1];
      local_80 = *param_1;
      uStack_68 = param_1[3];
      uStack_70 = param_1[2];
      lStack_98 = param_2[1];
      local_a0 = *param_2;
      lStack_88 = param_2[3];
      lStack_90 = param_2[2];
      if (_tcc_per_target_ff_enabled_onceToken != -1) {
        func_0x000188076560(&_tcc_per_target_ff_enabled_onceToken,&___block_literal_global_107);
      }
      if (_tcc_per_target_ff_enabled_enabled == '\x01') {
        uVar2 = _SLAccessControlAuditTokenCheckForTarget
                          (&local_80,&local_a0,&cfstringStruct_1e226b738,param_3);
        goto LAB_1827388f8;
      }
    }
    uVar2 = 0;
  }
LAB_1827388f8:
  if (*_DAT_1e01eb5c8 == local_38) {
    return uVar2;
  }
  puVar3 = (undefined8 *)func_0x00018806c140(uVar2);
  pcStack_a8 = _WSAuditTokenGetMonitorEventsPermissionLevel;
  lStack_c8 = *_DAT_1e01eb5c8;
  uStack_e8 = puVar3[1];
  uStack_f0 = *puVar3;
  uStack_d8 = puVar3[3];
  uStack_e0 = puVar3[2];
  plStack_c0 = param_2;
  uStack_b8 = param_3;
  lStack_b0 = (long)register0x00000008 + -0x10;
  uVar2 = _WSAuditTokenHoldsCachedProcessRight
                    (&uStack_f0,&_kWSEntitlementMonitorEvent,_audit_token_has_entitlement);
  if ((uVar2 & 1) == 0) {
    uStack_e8 = puVar3[1];
    uStack_f0 = *puVar3;
    uStack_d8 = puVar3[3];
    uStack_e0 = puVar3[2];
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_f0,&_kWSTCCServiceListenEvent,_audit_token_check_tcc_access);
    if ((uVar2 & 1) != 0) goto LAB_1827389c0;
    uStack_108 = puVar3[1];
    uStack_110 = *puVar3;
    uStack_f8 = puVar3[3];
    uStack_100 = puVar3[2];
    if (_tcc_per_target_ff_enabled_onceToken != -1) {
      func_0x000188076560(&_tcc_per_target_ff_enabled_onceToken,&___block_literal_global_107);
    }
    if (_tcc_per_target_ff_enabled_enabled == '\x01') {
      uVar2 = _WSAuditTokenHoldsCachedProcessRight
                        (&uStack_110,&_kWSTCCServiceListenEventPerTarget,0x182739754);
      if ((int)uVar2 != 0) {
        iVar1 = _WSIsPerTargetTCCSupportAvailable();
        uVar8 = 1;
        if (iVar1 == 0) {
          uVar8 = 2;
        }
        uVar2 = (ulong)uVar8;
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
  if (*_DAT_1e01eb5c8 == lStack_c8) {
    return uVar2;
  }
  auVar9 = func_0x00018806c140(uVar2);
  puVar7 = auVar9._8_8_;
  puVar4 = auVar9._0_8_;
  pcStack_118 = _WSAuditTokenCanMonitorEventsForTargetToken;
  lStack_138 = *_DAT_1e01eb5c8;
  uStack_158 = puVar4[1];
  uStack_160 = *puVar4;
  uStack_148 = puVar4[3];
  uStack_150 = puVar4[2];
  plStack_130 = param_2;
  puStack_128 = puVar3;
  plStack_120 = &lStack_b0;
  iVar1 = _WSAuditTokenGetMonitorEventsPermissionLevel(&uStack_160);
  if (iVar1 == 2) {
    uVar2 = 1;
  }
  else {
    if (iVar1 == 1) {
      uStack_178 = puVar4[1];
      uStack_180 = *puVar4;
      uStack_168 = puVar4[3];
      uStack_170 = puVar4[2];
      uStack_198 = puVar7[1];
      uStack_1a0 = *puVar7;
      uStack_188 = puVar7[3];
      uStack_190 = puVar7[2];
      if (_tcc_per_target_ff_enabled_onceToken != -1) {
        func_0x000188076560(&_tcc_per_target_ff_enabled_onceToken,&___block_literal_global_107);
      }
      if (_tcc_per_target_ff_enabled_enabled == '\x01') {
        uVar2 = _SLAccessControlAuditTokenCheckForTarget
                          (&uStack_180,&uStack_1a0,&cfstringStruct_1e226b758,0);
        goto LAB_182738b14;
      }
    }
    uVar2 = 0;
  }
LAB_182738b14:
  if (*_DAT_1e01eb5c8 == lStack_138) {
    return uVar2;
  }
  puVar3 = (undefined8 *)func_0x00018806c140(uVar2);
  pcStack_1a8 = _WSAuditTokenIsScreenCaptureAllowed;
  lStack_1b8 = *_DAT_1e01eb5c8;
  pplStack_1b0 = &plStack_120;
  if (DAT_1eb1e3400 == 0) {
    uStack_1d8 = puVar3[1];
    uStack_1e0 = *puVar3;
    uStack_1c8 = puVar3[3];
    uStack_1d0 = puVar3[2];
    uStack_208 = uRam00000001eb1e33e0;
    uStack_210 = __kWSTCCServiceScreenCapture;
    uStack_1f8 = uRam00000001eb1e33f0;
    uStack_200 = _DAT_1eb1e33e8;
    uStack_1f0 = DAT_1eb1e33f8;
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_1e0,&uStack_210,_audit_token_check_tcc_access);
  }
  else {
    uVar2 = (ulong)(DAT_1eb1e3400 == 1);
  }
  if (*_DAT_1e01eb5c8 == lStack_1b8) {
    return uVar2;
  }
  func_0x00018806c140(uVar2);
  pcStack_218 = _WSCallerHasAccessibilityUIEntitlement;
  lStack_228 = *_DAT_1e01eb5c8;
  ppplStack_220 = &pplStack_1b0;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_248 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_250 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_238 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_240 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_250,&_kWSEntitlementAccessibilityUI,_audit_token_has_entitlement);
  }
  if (*_DAT_1e01eb5c8 == lStack_228) {
    return uVar2;
  }
  auVar10 = func_0x00018806c140(uVar2);
  uVar6 = auVar10._8_8_;
  puVar3 = auVar10._0_8_;
  pcStack_258 = _audit_token_has_entitlement;
  lStack_278 = *_DAT_1e01eb5c8;
  uStack_298 = puVar3[1];
  uStack_2a0 = *puVar3;
  uStack_288 = puVar3[3];
  uStack_290 = puVar3[2];
  ppppuStack_260 = &ppplStack_220;
  auStack_270 = auVar9;
  uVar5 = func_0x000188080400(0,&uStack_2a0);
  uVar2 = __ZN12_GLOBAL__N_122sec_task_value_is_trueEP9__SecTaskPK10__CFString(uVar5,uVar6);
  if (*_DAT_1e01eb5c8 == lStack_278) {
    return uVar2;
  }
  func_0x00018806c140();
  pcStack_2a8 = _WSCallerHasMenuBarAgentEntitlement;
  lStack_2b8 = *_DAT_1e01eb5c8;
  ppppuStack_2b0 = &ppppuStack_260;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_2d8 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_2e0 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_2c8 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_2d0 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar5 = func_0x000188080400(0,&uStack_2e0);
    uVar2 = __ZN12_GLOBAL__N_122sec_task_value_is_trueEP9__SecTaskPK10__CFString
                      (uVar5,&cfstringStruct_1e226b418);
  }
  if (*_DAT_1e01eb5c8 == lStack_2b8) {
    return uVar2;
  }
  puVar3 = (undefined8 *)func_0x00018806c140(uVar2);
  pcStack_2e8 = _WSAuditTokenHasSystemGestureEntitlement;
  lStack_2f8 = *_DAT_1e01eb5c8;
  uStack_318 = puVar3[1];
  uStack_320 = *puVar3;
  uStack_308 = puVar3[3];
  uStack_310 = puVar3[2];
  ppppuStack_2f0 = &ppppuStack_2b0;
  uVar2 = _WSAuditTokenHoldsCachedProcessRight
                    (&uStack_320,&_kWSEntitlementSystemGestures,_audit_token_has_entitlement);
  if (*_DAT_1e01eb5c8 == lStack_2f8) {
    return uVar2;
  }
  func_0x00018806c140();
  pcStack_328 = _WSCallerHasScreenWatcherExemptionEntitlement;
  lStack_338 = *_DAT_1e01eb5c8;
  ppppuStack_330 = &ppppuStack_2f0;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_358 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_360 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_348 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_350 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_360,&_kWSEntitlementScreenWatcherExemption,
                       _audit_token_has_entitlement);
  }
  if (*_DAT_1e01eb5c8 == lStack_338) {
    return uVar2;
  }
  uVar5 = func_0x00018806c140(uVar2);
  pcStack_368 = __ZL22caller_has_entitlementPK10__CFString;
  lStack_388 = *_DAT_1e01eb5c8;
  puStack_380 = puVar4;
  uStack_378 = uVar6;
  ppppuStack_370 = &ppppuStack_330;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_3a8 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_3b0 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_398 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_3a0 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar6 = func_0x000188080400(0,&uStack_3b0);
    uVar2 = __ZN12_GLOBAL__N_122sec_task_value_is_trueEP9__SecTaskPK10__CFString(uVar6,uVar5);
  }
  if (*_DAT_1e01eb5c8 == lStack_388) {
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

