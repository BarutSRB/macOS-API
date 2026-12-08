
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _clientAccessDecision(undefined8 *param_1,undefined8 param_2,long param_3,undefined1 *param_4)

{
  bool bVar1;
  undefined1 uVar2;
  int iVar3;
  ulong uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  ulong *puVar7;
  undefined4 uVar8;
  ulong uVar9;
  ulong uVar10;
  undefined8 uStack_160;
  undefined8 uStack_158;
  code *pcStack_150;
  undefined *puStack_148;
  ulong uStack_140;
  undefined8 uStack_138;
  undefined8 uStack_d8;
  undefined8 uStack_d0;
  long lStack_c8;
  long lStack_c0;
  code *pcStack_b8;
  undefined8 local_b0;
  undefined8 uStack_a8;
  undefined8 uStack_a0;
  undefined8 uStack_98;
  undefined8 local_90;
  undefined8 uStack_88;
  undefined8 uStack_80;
  undefined8 uStack_78;
  undefined8 local_70;
  undefined8 uStack_68;
  undefined8 uStack_60;
  undefined8 uStack_58;
  undefined8 local_48;
  
  local_48 = *_DAT_1e01eb5c8;
  *param_4 = 1;
  if (__AXAuditTokenAccessDecisionCallback == (code *)0x0) {
    if (__AXAuditTokenIsAuthenticatedCallback == (code *)0x0) {
      iVar3 = __AXPerAppPermissionsEnabled();
      if (iVar3 != 0) {
        _AXPerAppDecisionTraceInit(param_3,2);
        _AXTCCChangeObserverStart();
        __AXPerAppLogEnvironmentOnce(0);
        uStack_68 = param_1[1];
        local_70 = *param_1;
        uStack_58 = param_1[3];
        uStack_60 = param_1[2];
        uStack_88 = 0;
        local_90 = 0;
        uStack_78 = 0;
        uStack_80 = 0;
        local_b0 = CONCAT44(local_b0._4_4_,8);
        iVar3 = func_0x000198107450(*_DAT_1e01eb850,0xf,&local_90,&local_b0);
        if (iVar3 == 0) {
          uStack_a8 = uStack_88;
          local_b0 = local_90;
          uStack_98 = uStack_78;
          uStack_a0 = uStack_80;
          uVar4 = _accessDecisionForRequester(&local_70,&local_b0,0,param_2,param_3);
        }
        else {
          uVar4 = 0;
          *(undefined4 *)(param_3 + 0x18) = 7;
        }
        uVar6 = _AXTCCChangeObserverIsObserving();
        uVar5 = 1;
        goto LAB_192a0d13c;
      }
      bVar1 = __AXAuditTokenIsAuthenticatedCallback == (code *)0x0;
      uVar8 = 3;
      if (!bVar1) {
        uVar8 = 1;
      }
    }
    else {
      bVar1 = false;
      uVar8 = 1;
    }
    _AXPerAppDecisionTraceInit(param_3,uVar8);
    if (__AXAuditTokenIsAuthenticatedCallback == (code *)0x0) {
      uStack_88 = param_1[1];
      local_90 = *param_1;
      uStack_78 = param_1[3];
      uStack_80 = param_1[2];
      iVar3 = func_0x00019810d740(*_DAT_1e01da7c0,&local_90,0);
    }
    else {
      uStack_88 = param_1[1];
      local_90 = *param_1;
      uStack_78 = param_1[3];
      uStack_80 = param_1[2];
      iVar3 = (*__AXAuditTokenIsAuthenticatedCallback)(&local_90);
    }
    uVar4 = (ulong)(iVar3 != 0);
    if (bVar1) {
      *(uint *)(param_3 + 4) = (uint)(iVar3 != 0);
    }
  }
  else {
    _AXPerAppDecisionTraceInit(param_3,0);
    iVar3 = __AXPerAppPermissionsEnabled();
    if (iVar3 != 0) {
      _AXTCCChangeObserverStart();
      __AXPerAppLogEnvironmentOnce(0);
    }
    uStack_88 = param_1[1];
    local_90 = *param_1;
    uStack_78 = param_1[3];
    uStack_80 = param_1[2];
    uVar4 = (*__AXAuditTokenAccessDecisionCallback)(&local_90);
    uVar5 = __AXPerAppPermissionsEnabled();
    uVar6 = _AXTCCChangeObserverIsObserving();
LAB_192a0d13c:
    uVar2 = _AXShouldCacheAccessDenial(uVar5,uVar6);
    *param_4 = uVar2;
  }
  if (*_DAT_1e01eb5c8 == local_48) {
    return uVar4;
  }
  func_0x000198104320();
  pcStack_b8 = ___clientAccessRevalidationModes_block_invoke;
  lStack_c8 = *_DAT_1e01eb5c8;
  uStack_d8 = *_DAT_1e01841c0;
  uStack_d0 = _kAXServerRunLoopMode;
  lStack_c0 = (long)register0x00000008 + -0x10;
  _clientAccessRevalidationModes_modes = func_0x000198107b90(0,&uStack_d8,2,_DAT_1e01842c0);
  if (*_DAT_1e01eb5c8 == lStack_c8) {
    return _clientAccessRevalidationModes_modes;
  }
  puVar7 = (ulong *)func_0x000198104320();
  uVar4 = func_0x000198102bc0();
  uVar9 = *puVar7;
  if (uVar9 != 0) {
    func_0x000198108110(uVar9,puVar7[1],_kAXServerRunLoopMode);
    uVar10 = *puVar7;
    uVar6 = func_0x000198104490(0,1000000000);
    uVar5 = func_0x0001981067d0(0);
    func_0x0001981067c0();
    uStack_160 = _DAT_1e01eb5a8;
    uStack_158 = DAT_192a439b0;
    pcStack_150 = ___stopAXThread_block_invoke;
    puStack_148 = &___block_descriptor_tmp_223;
    uStack_140 = uVar10;
    uStack_138 = uVar5;
    func_0x000198108720(*puVar7,_kAXServerRunLoopMode,&uStack_160);
    func_0x000198108760(*puVar7);
    puVar7[0x10] = puVar7[0x10] + 1;
    *puVar7 = 0;
    if (*(char *)((long)puVar7 + 0x94) != '\0') {
      func_0x000198107bc0(_gAXServicingRunLoop,_gRunLoopSource,_kAXServerRunLoopMode);
      func_0x000198107bc0(_gAXServicingRunLoop,_gRunLoopSource,*_DAT_1e01841c0);
    }
    if ((uVar4 != uVar9) && (*(char *)((long)puVar7 + 0x94) == '\0')) {
      func_0x0001981067f0(uVar5,uVar6);
    }
    uVar4 = func_0x0001981067a0(uVar5);
  }
  return uVar4;
}

