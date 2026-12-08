
/* WARNING: Removing unreachable block (ram,0x000182738f6c) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _WSAuditTokenCanMonitorEventsForTargetToken(undefined8 *param_1,long *param_2)

{
  int iVar1;
  ulong uVar2;
  undefined8 *puVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined1 auVar6 [16];
  undefined8 uStack_2a0;
  undefined8 uStack_298;
  undefined8 uStack_290;
  undefined8 uStack_288;
  long lStack_278;
  undefined8 *puStack_270;
  undefined8 uStack_268;
  undefined8 ****ppppuStack_260;
  code *pcStack_258;
  undefined8 uStack_250;
  undefined8 uStack_248;
  undefined8 uStack_240;
  undefined8 uStack_238;
  long lStack_228;
  undefined8 ****ppppuStack_220;
  code *pcStack_218;
  undefined8 uStack_210;
  undefined8 uStack_208;
  undefined8 uStack_200;
  undefined8 uStack_1f8;
  long lStack_1e8;
  undefined8 ****ppppuStack_1e0;
  code *pcStack_1d8;
  undefined8 uStack_1d0;
  undefined8 uStack_1c8;
  undefined8 uStack_1c0;
  undefined8 uStack_1b8;
  long lStack_1a8;
  long ***ppplStack_1a0;
  code *pcStack_198;
  undefined8 uStack_190;
  undefined8 uStack_188;
  undefined8 uStack_180;
  undefined8 uStack_178;
  long lStack_168;
  undefined8 *puStack_160;
  long *plStack_158;
  long ***ppplStack_150;
  code *pcStack_148;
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
  undefined8 uStack_d0;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined8 uStack_b8;
  long lStack_a8;
  long *plStack_a0;
  code *pcStack_98;
  long local_90;
  long lStack_88;
  long lStack_80;
  long lStack_78;
  undefined8 local_70;
  undefined8 uStack_68;
  undefined8 uStack_60;
  undefined8 uStack_58;
  undefined8 local_50;
  undefined8 uStack_48;
  undefined8 uStack_40;
  undefined8 uStack_38;
  long local_28;
  
  local_28 = *_DAT_1e01eb5c8;
  uStack_48 = param_1[1];
  local_50 = *param_1;
  uStack_38 = param_1[3];
  uStack_40 = param_1[2];
  iVar1 = _WSAuditTokenGetMonitorEventsPermissionLevel(&local_50);
  if (iVar1 == 2) {
    uVar2 = 1;
  }
  else {
    if (iVar1 == 1) {
      uStack_68 = param_1[1];
      local_70 = *param_1;
      uStack_58 = param_1[3];
      uStack_60 = param_1[2];
      lStack_88 = param_2[1];
      local_90 = *param_2;
      lStack_78 = param_2[3];
      lStack_80 = param_2[2];
      if (_tcc_per_target_ff_enabled_onceToken != -1) {
        func_0x000188076560(&_tcc_per_target_ff_enabled_onceToken,&___block_literal_global_107);
      }
      if (_tcc_per_target_ff_enabled_enabled == '\x01') {
        uVar2 = _SLAccessControlAuditTokenCheckForTarget
                          (&local_70,&local_90,&cfstringStruct_1e226b758,0);
        goto LAB_182738b14;
      }
    }
    uVar2 = 0;
  }
LAB_182738b14:
  if (*_DAT_1e01eb5c8 == local_28) {
    return uVar2;
  }
  puVar3 = (undefined8 *)func_0x00018806c140(uVar2);
  pcStack_98 = _WSAuditTokenIsScreenCaptureAllowed;
  lStack_a8 = *_DAT_1e01eb5c8;
  plStack_a0 = (long *)((long)register0x00000008 + -0x10);
  if (DAT_1eb1e3400 == 0) {
    uStack_c8 = puVar3[1];
    uStack_d0 = *puVar3;
    uStack_b8 = puVar3[3];
    uStack_c0 = puVar3[2];
    uStack_f8 = uRam00000001eb1e33e0;
    uStack_100 = __kWSTCCServiceScreenCapture;
    uStack_e8 = uRam00000001eb1e33f0;
    uStack_f0 = _DAT_1eb1e33e8;
    uStack_e0 = DAT_1eb1e33f8;
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_d0,&uStack_100,_audit_token_check_tcc_access);
  }
  else {
    uVar2 = (ulong)(DAT_1eb1e3400 == 1);
  }
  if (*_DAT_1e01eb5c8 == lStack_a8) {
    return uVar2;
  }
  func_0x00018806c140(uVar2);
  pcStack_108 = _WSCallerHasAccessibilityUIEntitlement;
  lStack_118 = *_DAT_1e01eb5c8;
  pplStack_110 = &plStack_a0;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_138 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_140 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_128 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_130 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_140,&_kWSEntitlementAccessibilityUI,_audit_token_has_entitlement);
  }
  if (*_DAT_1e01eb5c8 == lStack_118) {
    return uVar2;
  }
  auVar6 = func_0x00018806c140(uVar2);
  uVar5 = auVar6._8_8_;
  puVar3 = auVar6._0_8_;
  pcStack_148 = _audit_token_has_entitlement;
  lStack_168 = *_DAT_1e01eb5c8;
  uStack_188 = puVar3[1];
  uStack_190 = *puVar3;
  uStack_178 = puVar3[3];
  uStack_180 = puVar3[2];
  puStack_160 = param_1;
  plStack_158 = param_2;
  ppplStack_150 = &pplStack_110;
  uVar4 = func_0x000188080400(0,&uStack_190);
  uVar2 = __ZN12_GLOBAL__N_122sec_task_value_is_trueEP9__SecTaskPK10__CFString(uVar4,uVar5);
  if (*_DAT_1e01eb5c8 == lStack_168) {
    return uVar2;
  }
  func_0x00018806c140();
  pcStack_198 = _WSCallerHasMenuBarAgentEntitlement;
  lStack_1a8 = *_DAT_1e01eb5c8;
  ppplStack_1a0 = (long ***)&ppplStack_150;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_1c8 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_1d0 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_1b8 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_1c0 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar4 = func_0x000188080400(0,&uStack_1d0);
    uVar2 = __ZN12_GLOBAL__N_122sec_task_value_is_trueEP9__SecTaskPK10__CFString
                      (uVar4,&cfstringStruct_1e226b418);
  }
  if (*_DAT_1e01eb5c8 == lStack_1a8) {
    return uVar2;
  }
  puVar3 = (undefined8 *)func_0x00018806c140(uVar2);
  pcStack_1d8 = _WSAuditTokenHasSystemGestureEntitlement;
  lStack_1e8 = *_DAT_1e01eb5c8;
  uStack_208 = puVar3[1];
  uStack_210 = *puVar3;
  uStack_1f8 = puVar3[3];
  uStack_200 = puVar3[2];
  ppppuStack_1e0 = &ppplStack_1a0;
  uVar2 = _WSAuditTokenHoldsCachedProcessRight
                    (&uStack_210,&_kWSEntitlementSystemGestures,_audit_token_has_entitlement);
  if (*_DAT_1e01eb5c8 == lStack_1e8) {
    return uVar2;
  }
  func_0x00018806c140();
  pcStack_218 = _WSCallerHasScreenWatcherExemptionEntitlement;
  lStack_228 = *_DAT_1e01eb5c8;
  ppppuStack_220 = &ppppuStack_1e0;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_248 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_250 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_238 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_240 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar2 = _WSAuditTokenHoldsCachedProcessRight
                      (&uStack_250,&_kWSEntitlementScreenWatcherExemption,
                       _audit_token_has_entitlement);
  }
  if (*_DAT_1e01eb5c8 == lStack_228) {
    return uVar2;
  }
  uVar4 = func_0x00018806c140(uVar2);
  pcStack_258 = __ZL22caller_has_entitlementPK10__CFString;
  lStack_278 = *_DAT_1e01eb5c8;
  puStack_270 = param_1;
  uStack_268 = uVar5;
  ppppuStack_260 = &ppppuStack_220;
  if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
    uVar2 = 0;
  }
  else {
    uStack_298 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uStack_2a0 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_288 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_290 = *(undefined8 *)(_sCurrentTrailer + 0x24);
    uVar5 = func_0x000188080400(0,&uStack_2a0);
    uVar2 = __ZN12_GLOBAL__N_122sec_task_value_is_trueEP9__SecTaskPK10__CFString(uVar5,uVar4);
  }
  if (*_DAT_1e01eb5c8 == lStack_278) {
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

