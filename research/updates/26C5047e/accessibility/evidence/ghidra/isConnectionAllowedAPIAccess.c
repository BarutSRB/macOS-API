
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 *
__isConnectionAllowedAPIAccess
          (ulong param_1,ulong *param_2,ulong *param_3,long *param_4,long *param_5,
          undefined4 *param_6)

{
  undefined1 *puVar1;
  uint uVar2;
  bool bVar3;
  int iVar4;
  int iVar5;
  undefined8 uVar6;
  long lVar7;
  long lVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  undefined4 *puVar11;
  ulong uVar12;
  long *plVar13;
  undefined8 *puVar14;
  code *pcVar15;
  ulong *puVar16;
  bool bVar17;
  undefined8 *puVar18;
  int iVar19;
  uint uVar20;
  ulong *unaff_x24;
  undefined8 *unaff_x25;
  undefined8 *unaff_x26;
  ulong uVar21;
  ulong uVar22;
  undefined1 auVar23 [16];
  undefined1 auVar24 [12];
  ulong uStack_628;
  long lStack_620;
  long lStack_618;
  undefined8 *puStack_610;
  undefined8 *puStack_608;
  ulong *puStack_600;
  ulong *puStack_5f8;
  long *plStack_5f0;
  undefined8 uStack_5e8;
  ulong uStack_5e0;
  undefined8 *puStack_5d8;
  undefined1 **ppuStack_5d0;
  code *pcStack_5c8;
  undefined8 uStack_5c0;
  undefined8 uStack_5b8;
  code *pcStack_5b0;
  undefined *puStack_5a8;
  undefined8 uStack_5a0;
  undefined8 uStack_598;
  undefined8 uStack_590;
  undefined8 uStack_588;
  undefined8 uStack_580;
  undefined8 uStack_578;
  undefined8 uStack_570;
  undefined8 uStack_568;
  undefined8 uStack_560;
  undefined8 uStack_558;
  undefined8 uStack_550;
  undefined8 uStack_548;
  long lStack_538;
  ulong uStack_530;
  undefined8 *puStack_528;
  undefined1 *puStack_520;
  code *pcStack_518;
  ulong local_508;
  ulong local_500;
  ulong local_4f8;
  long *plStack_4f0;
  ulong local_4e8;
  ulong local_4e0;
  long *plStack_4d8;
  ulong local_4d0;
  ulong uStack_4c8;
  byte local_4b1;
  ulong local_4b0;
  ulong uStack_4a8;
  ulong uStack_4a0;
  ulong uStack_498;
  undefined8 local_490;
  undefined8 uStack_488;
  undefined8 uStack_480;
  undefined8 uStack_478;
  undefined8 local_470;
  undefined8 uStack_468;
  undefined8 uStack_460;
  undefined8 uStack_458;
  undefined8 local_450;
  undefined8 uStack_448;
  undefined8 uStack_440;
  undefined8 uStack_438;
  undefined8 local_430;
  undefined8 uStack_428;
  undefined8 uStack_420;
  undefined8 uStack_418;
  undefined8 local_410;
  undefined8 uStack_408;
  undefined8 uStack_400;
  undefined8 uStack_3f8;
  undefined8 local_3f0;
  undefined8 uStack_3e8;
  undefined8 uStack_3e0;
  undefined8 uStack_3d8;
  undefined8 local_3d0;
  undefined8 uStack_3c8;
  undefined8 uStack_3c0;
  undefined8 uStack_3b8;
  undefined8 local_3b0;
  undefined8 uStack_3a8;
  undefined8 uStack_3a0;
  undefined8 uStack_398;
  undefined8 local_390;
  undefined8 uStack_388;
  undefined8 uStack_380;
  undefined8 uStack_378;
  undefined8 local_370;
  undefined8 uStack_368;
  undefined8 uStack_360;
  undefined8 uStack_358;
  undefined8 local_350;
  undefined8 uStack_348;
  undefined8 uStack_340;
  undefined8 uStack_338;
  undefined8 local_330;
  undefined8 uStack_328;
  undefined8 uStack_320;
  undefined8 uStack_318;
  undefined8 local_310;
  undefined8 uStack_308;
  undefined8 uStack_300;
  undefined8 uStack_2f8;
  undefined8 local_2f0;
  undefined8 uStack_2e8;
  undefined8 uStack_2e0;
  undefined8 uStack_2d8;
  undefined8 local_2d0;
  undefined8 uStack_2c8;
  undefined8 uStack_2c0;
  undefined8 uStack_2b8;
  long local_78;
  undefined1 auStack_70 [16];
  
  puVar1 = auStack_70 + 0x60;
  local_78 = *_DAT_1e01eb5c8;
  uStack_4a8 = param_2[1];
  local_4b0 = *param_2;
  uStack_498 = param_2[3];
  uStack_4a0 = param_2[2];
  puVar16 = param_3;
  plVar13 = param_4;
  uVar6 = func_0x000198106680(&local_4b0);
  iVar4 = func_0x000198104560();
  if (param_4 != (long *)0x0) {
    *(undefined1 *)param_4 = 0;
  }
  iVar19 = (int)param_1;
  if (iVar19 == 0) {
    if ((int)uVar6 != iVar4) {
      if ((param_4 != (long *)0x0) && (iVar4 == (int)param_3)) {
        *(undefined1 *)param_4 = 1;
      }
      goto LAB_192a0751c;
    }
    if (param_4 != (long *)0x0) {
      *(undefined1 *)param_4 = 1;
    }
    puVar18 = (undefined8 *)0x1;
    _gCurrentRequestCanAccessProtectedContent = 1;
    _gCurrentRequestCanAccessInspectionContent = 1;
    _gCurrentRequestCanAccessRemoteDeviceContent = 1;
  }
  else {
LAB_192a0751c:
    param_4 = (long *)_AXTCCChangeGeneration();
    _AXTCCChangeClearIfChanged(param_4,&_gLastSeenTCCChangeGeneration,&___block_literal_global_226);
    local_500 = _gAccessStatusEpoch;
    local_508 = func_0x00019810a450(6);
    unaff_x26 = &_DragInfoPtrSetValueForKey_sDragInfoPtrSetValueForKeyProc;
    unaff_x25 = &_DragInfoPtrSetValueForKey_sDragInfoPtrSetValueForKeyProc;
    if (((_gLastClientAuditToken == (ulong *)0x0) || (iVar19 != _gLastClientPort)) ||
       (param_3 = (ulong *)(ulong)_gLastClientAccess,
       ((*param_2 != *_gLastClientAuditToken || param_2[1] != _gLastClientAuditToken[1]) ||
       (param_2[2] != _gLastClientAuditToken[2] || param_2[3] != _gLastClientAuditToken[3])) ||
       _gLastClientAccess == 0)) {
      if ((_gPortAccessStatusCache != 0) &&
         (lVar7 = func_0x000198102b40(_gPortAccessStatusCache,param_1 & 0xffffffff), lVar7 != 0)) {
        iVar4 = 0;
        bVar3 = true;
        do {
          bVar17 = bVar3;
          unaff_x24 = (ulong *)__createResponsibilityAuditTokenData(param_2,uVar6,iVar4);
          if (unaff_x24 != (ulong *)0x0) {
            lVar8 = func_0x000198102b40(lVar7,unaff_x24);
            if (lVar8 != 0) {
              local_4b0 = CONCAT44(local_4b0._4_4_,1);
              iVar5 = func_0x000198105ef0(lVar8,3,&local_4b0);
              if (iVar5 == 0) {
                param_3 = (ulong *)0x0;
              }
              else {
                uVar2 = (uint)local_4b0;
                param_3 = (ulong *)(local_4b0 & 0xffffffff);
                if (iVar4 == 0 && 1 < (uint)local_4b0) {
                  if (_gLastClientAuditToken == (ulong *)0x0) {
                    _gLastClientAuditToken = (ulong *)func_0x000198106090(0x20,0x1000040e0eab150);
                  }
                  puVar16 = _gLastClientAuditToken;
                  uVar12 = *param_2;
                  uVar22 = param_2[3];
                  uVar21 = param_2[2];
                  _gLastClientAuditToken[1] = param_2[1];
                  *puVar16 = uVar12;
                  puVar16[3] = uVar22;
                  puVar16[2] = uVar21;
                  _gLastClientAccess = uVar2;
                  _gLastClientPort = iVar19;
                }
              }
              func_0x000198102b80(unaff_x24);
              if ((int)param_3 != 0) goto LAB_192a07924;
              break;
            }
            func_0x000198102b80(unaff_x24);
          }
          iVar4 = 1;
          bVar3 = false;
        } while (bVar17);
      }
      _gCurrentRequestCanAccessProtectedContent = 0;
      _gCurrentRequestCanAccessInspectionContent = 0;
      _gCurrentRequestCanAccessRemoteDeviceContent = 0;
      uStack_2c8 = 0;
      local_2d0 = 0;
      uStack_2b8 = 0;
      uStack_2c0 = 0;
      uStack_2e8 = 0;
      local_2f0 = 0;
      uStack_2d8 = 0;
      uStack_2e0 = 0;
      uStack_308 = 0;
      local_310 = 0;
      uStack_2f8 = 0;
      uStack_300 = 0;
      uStack_328 = 0;
      local_330 = 0;
      uStack_318 = 0;
      uStack_320 = 0;
      uStack_348 = 0;
      local_350 = 0;
      uStack_338 = 0;
      uStack_340 = 0;
      uStack_368 = 0;
      local_370 = 0;
      uStack_358 = 0;
      uStack_360 = 0;
      uStack_388 = 0;
      local_390 = 0;
      uStack_378 = 0;
      uStack_380 = 0;
      uStack_3a8 = 0;
      local_3b0 = 0;
      uStack_398 = 0;
      uStack_3a0 = 0;
      uStack_3c8 = 0;
      local_3d0 = 0;
      uStack_3b8 = 0;
      uStack_3c0 = 0;
      uStack_3e8 = 0;
      local_3f0 = 0;
      uStack_3d8 = 0;
      uStack_3e0 = 0;
      uStack_408 = 0;
      local_410 = 0;
      uStack_3f8 = 0;
      uStack_400 = 0;
      uStack_428 = 0;
      local_430 = 0;
      uStack_418 = 0;
      uStack_420 = 0;
      uStack_448 = 0;
      local_450 = 0;
      uStack_438 = 0;
      uStack_440 = 0;
      uStack_468 = 0;
      local_470 = 0;
      uStack_458 = 0;
      uStack_460 = 0;
      uStack_488 = 0;
      local_490 = 0;
      uStack_478 = 0;
      uStack_480 = 0;
      uStack_4a8 = 0;
      local_4b0 = 0;
      uStack_498 = 0;
      uStack_4a0 = 0;
      plStack_4d8 = (long *)param_2[1];
      local_4e0 = *param_2;
      uStack_4c8 = param_2[3];
      local_4d0 = param_2[2];
      unaff_x24 = (ulong *)_clientAccessDecision(&local_4e0,1,&local_4b0,&local_4b1);
      uVar9 = __AXPerAppPermissionsEnabled();
      uVar10 = _AXTCCChangeObserverIsObserving();
      unaff_x25 = (undefined8 *)_AXConnectionApprovalForAccessDecision(unaff_x24,uVar9,uVar10);
      plStack_4d8 = (long *)param_2[1];
      local_4e0 = *param_2;
      uStack_4c8 = param_2[3];
      local_4d0 = param_2[2];
      if ((int)unaff_x25 == 0) {
        unaff_x26 = (undefined8 *)0x0;
      }
      else {
        uVar9 = _appHasEntitlement(&local_4e0,&cfstringStruct_1e32c3560);
        puVar11 = (undefined4 *)_appHasEntitlement(&local_4e0,&cfstringStruct_1e32c3580);
        uVar12 = _appHasEntitlement(&local_4e0,&cfstringStruct_1e32c35a0);
        iVar4 = __AXClientForCurrentRequest;
        if (__AXClientForCurrentRequestOverride != 0) {
          iVar4 = __AXClientForCurrentRequestOverride;
        }
        if (((int)uVar12 != 0) && (iVar4 - 0xbU < 0xfffffffc)) {
          if (__AXIsAppleInternalBuild_onceToken != -1) {
            __isConnectionAllowedAPIAccess_cold_1();
          }
          uVar12 = (ulong)__AXIsAppleInternalBuild_isInternalBuild;
        }
        if ((int)unaff_x25 == 2) {
          param_6 = puVar11;
          unaff_x26 = (undefined8 *)
                      _setMachPortAccessStatus(param_1,&local_4e0,uVar6,1,uVar9,puVar11,uVar12);
        }
        else {
          unaff_x26 = (undefined8 *)0x1;
        }
        _gCurrentRequestCanAccessProtectedContent = (byte)uVar9;
        _gCurrentRequestCanAccessInspectionContent = (byte)puVar11;
        _gCurrentRequestCanAccessRemoteDeviceContent = (byte)uVar12;
      }
      param_3 = (ulong *)(ulong)local_4b1;
      uVar9 = _AXClientAccessVerdictKindForApproval(unaff_x25,unaff_x26,param_3);
      plStack_4d8 = (long *)param_2[1];
      local_4e0 = *param_2;
      uStack_4c8 = param_2[3];
      local_4d0 = param_2[2];
      local_4f8 = local_500;
      local_4e8 = local_508;
      plStack_4f0 = param_4;
      _recordClientAccess(&local_4e0,uVar9,&local_4f8);
      iVar4 = (int)unaff_x26;
      param_4 = (long *)(ulong)(iVar4 == 0 && local_4b1 != 0);
      if (iVar4 == 0 && local_4b1 != 0) {
        param_6 = (undefined4 *)0x0;
        _setMachPortAccessStatus(param_1,param_2,uVar6,0,0,0,0);
      }
      plVar13 = (long *)_AXPerAppApprovalForConnection(unaff_x25,unaff_x26);
      plStack_4d8 = (long *)param_2[1];
      local_4e0 = *param_2;
      uStack_4c8 = param_2[3];
      local_4d0 = param_2[2];
      puVar16 = unaff_x24;
      param_5 = param_4;
      _logAccessDecision(&local_4e0,&local_4b0,unaff_x24);
      if (iVar4 != 0) goto LAB_192a0798c;
    }
    else {
LAB_192a07924:
      _gCurrentRequestCanAccessProtectedContent = 0;
      _gCurrentRequestCanAccessInspectionContent = 0;
      _gCurrentRequestCanAccessRemoteDeviceContent = 0;
      uVar20 = (uint)param_3;
      uVar2 = uVar20 & 3;
      param_1 = (ulong)uVar2;
      uVar9 = _AXClientAccessVerdictKindForApproval(2,uVar2 == 2,1);
      uStack_4a8 = param_2[1];
      local_4b0 = *param_2;
      uStack_498 = param_2[3];
      uStack_4a0 = param_2[2];
      local_4e0 = local_500;
      local_4d0 = local_508;
      puVar16 = &local_4e0;
      plStack_4d8 = param_4;
      _recordClientAccess(&local_4b0,uVar9,puVar16);
      if (uVar2 == 2) {
        _gCurrentRequestCanAccessProtectedContent = (byte)(uVar20 >> 2) & 1;
        _gCurrentRequestCanAccessInspectionContent = (byte)(uVar20 >> 3) & 1;
        _gCurrentRequestCanAccessRemoteDeviceContent = (byte)(uVar20 >> 4) & 1;
LAB_192a0798c:
        uStack_4a8 = param_2[1];
        local_4b0 = *param_2;
        uStack_498 = param_2[3];
        uStack_4a0 = param_2[2];
        puVar18 = (undefined8 *)0x1;
        _reportDisplayInUseIfNeeded(&local_4b0,1);
        goto LAB_192a079ac;
      }
    }
    puVar18 = (undefined8 *)0x0;
  }
LAB_192a079ac:
  if (*_DAT_1e01eb5c8 == local_78) {
    return puVar18;
  }
  auVar24 = func_0x000198104320();
  puVar14 = auVar24._0_8_;
  pcStack_518 = _loadAccessibilityBundles;
  lStack_538 = *_DAT_1e01eb5c8;
  uStack_530 = param_1;
  puStack_528 = puVar18;
  puStack_520 = puVar1;
  if (auVar24._8_4_ == 0) {
    lVar7 = _AccessibilityBundlesLibraryCore(0);
    puVar18 = (undefined8 *)0x0;
    if (lVar7 != 0) {
      lVar7 = _AccessibilityBundlesLibraryCore(0);
      puVar18 = (undefined8 *)0x0;
      if (lVar7 != 0) {
        lVar7 = _getAXBBundleManagerLoadAXBundlesWithClientTokenSymbolLoc();
        puVar18 = (undefined8 *)0x0;
        if (lVar7 != 0) {
          uStack_558 = puVar14[1];
          uStack_560 = *puVar14;
          uStack_548 = puVar14[3];
          uStack_550 = puVar14[2];
          pcVar15 = (code *)_getAXBBundleManagerLoadAXBundlesWithClientTokenSymbolLoc();
          if (pcVar15 == (code *)0x0) {
            __AXPerTargetDecisionForThisProcessToBundleIdentifier_cold_1();
            goto LAB_192a07b04;
          }
          uStack_578 = uStack_558;
          uStack_580 = uStack_560;
          uStack_568 = uStack_548;
          uStack_570 = uStack_550;
          puVar18 = (undefined8 *)(*pcVar15)(&uStack_580);
        }
      }
    }
  }
  else {
    uStack_5c0 = _DAT_1e01eb5a8;
    uStack_5b8 = DAT_192a439b0;
    pcStack_5b0 = ___loadAccessibilityBundles_block_invoke;
    puStack_5a8 = &___block_descriptor_tmp_294;
    uStack_598 = puVar14[1];
    uStack_5a0 = *puVar14;
    uStack_588 = puVar14[3];
    uStack_590 = puVar14[2];
    puVar18 = puVar14;
    if (_loadAccessibilityBundles_onceToken != -1) {
      puVar18 = (undefined8 *)func_0x000198104450(&_loadAccessibilityBundles_onceToken,&uStack_5c0);
    }
  }
  if (*_DAT_1e01eb5c8 == lStack_538) {
    return puVar18;
  }
LAB_192a07b04:
  auVar23 = func_0x000198104320();
  pcStack_5c8 = _serializeWrapper;
  puStack_610 = unaff_x26;
  puStack_608 = unaff_x25;
  puStack_600 = unaff_x24;
  puStack_5f8 = param_3;
  plStack_5f0 = param_4;
  uStack_5e8 = uVar6;
  uStack_5e0 = param_1;
  puStack_5d8 = puVar14;
  ppuStack_5d0 = &puStack_520;
  if (_gSerializePtr == 0) {
    _gSerializePtr = func_0x000198104660(0,0x1000,3,0x1002,0xffffffff,0);
  }
  lStack_620 = 0x1000;
  uStack_628 = 0;
  lStack_618 = _gSerializePtr;
  puVar18 = (undefined8 *)
            _AXSerializeCFType(auVar23._0_8_,0,auVar23._8_8_,&lStack_618,&uStack_628,&lStack_620);
  uVar12 = uStack_628;
  if ((int)puVar18 == 0) {
    if (uStack_628 < 0x1001) {
      func_0x000198104630(puVar16,lStack_618,uStack_628);
      *(int *)plVar13 = (int)uVar12;
      return puVar18;
    }
    *param_5 = lStack_618;
    *param_6 = (int)lStack_620;
  }
  else {
    if (lStack_620 == 0x1000) {
      return puVar18;
    }
    func_0x000198104670(lStack_618);
  }
  _gSerializePtr = 0;
  return puVar18;
}

