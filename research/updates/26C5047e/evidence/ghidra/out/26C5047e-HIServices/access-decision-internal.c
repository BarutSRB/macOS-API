
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _accessDecisionForRequester
                (undefined8 *param_1,undefined8 *param_2,undefined8 *param_3,int param_4,
                long param_5)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  ulong uVar6;
  code *pcVar7;
  undefined8 *puVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  long lVar13;
  long lVar14;
  long lVar15;
  undefined8 uVar16;
  undefined8 uVar17;
  undefined8 uVar18;
  undefined8 uVar19;
  undefined8 uVar20;
  undefined8 uVar21;
  undefined8 uVar22;
  uint *puVar23;
  int iVar24;
  long lVar25;
  undefined4 uVar26;
  char *pcVar27;
  undefined1 auVar28 [16];
  undefined4 uStack_430;
  undefined4 uStack_42c;
  undefined4 uStack_428;
  undefined2 uStack_424;
  undefined2 uStack_422;
  undefined6 uStack_420;
  undefined2 uStack_41a;
  undefined8 uStack_418;
  undefined2 uStack_410;
  undefined8 uStack_40e;
  undefined2 uStack_406;
  undefined8 uStack_404;
  undefined2 uStack_3fc;
  undefined8 uStack_3fa;
  undefined2 uStack_3f2;
  undefined8 uStack_3f0;
  undefined2 uStack_3e8;
  undefined8 uStack_3e6;
  undefined2 uStack_3de;
  undefined8 uStack_3dc;
  undefined2 uStack_3d4;
  undefined4 uStack_3d2;
  undefined2 uStack_3ce;
  undefined8 uStack_3cc;
  undefined2 uStack_3c4;
  undefined8 uStack_3c2;
  undefined2 uStack_3ba;
  undefined8 uStack_3b8;
  undefined2 uStack_3b0;
  uint uStack_3ae;
  undefined2 uStack_3aa;
  undefined4 uStack_3a8;
  undefined2 uStack_3a4;
  long lStack_3a2;
  undefined2 uStack_39a;
  long lStack_398;
  undefined2 uStack_390;
  char *pcStack_38e;
  undefined4 uStack_37c;
  undefined1 auStack_378 [16];
  undefined4 auStack_368 [6];
  undefined8 uStack_350;
  undefined8 uStack_348;
  undefined8 uStack_340;
  undefined8 uStack_338;
  undefined8 uStack_330;
  undefined8 uStack_328;
  ulong uStack_320;
  undefined8 uStack_318;
  undefined8 uStack_310;
  undefined8 uStack_308;
  undefined8 uStack_300;
  undefined8 uStack_2f8;
  undefined8 uStack_2f0;
  undefined8 uStack_2e8;
  undefined8 uStack_2e0;
  undefined8 uStack_2d8;
  undefined8 uStack_2d0;
  undefined8 uStack_2c8;
  undefined8 uStack_2c0;
  undefined8 uStack_2b8;
  undefined8 uStack_2b0;
  undefined8 uStack_2a8;
  undefined8 uStack_2a0;
  undefined8 uStack_298;
  undefined8 uStack_290;
  undefined8 uStack_288;
  undefined8 uStack_280;
  undefined8 uStack_278;
  undefined8 uStack_270;
  undefined8 uStack_268;
  undefined8 uStack_260;
  undefined8 uStack_258;
  undefined8 uStack_250;
  undefined8 uStack_248;
  undefined8 uStack_240;
  undefined8 uStack_238;
  undefined8 uStack_230;
  undefined8 uStack_228;
  undefined8 uStack_220;
  undefined8 uStack_218;
  undefined8 uStack_210;
  undefined8 uStack_208;
  undefined8 uStack_200;
  undefined8 uStack_1f8;
  undefined8 uStack_1f0;
  undefined8 uStack_1e8;
  long lStack_1d8;
  undefined8 local_160;
  undefined8 local_158;
  code *local_150;
  undefined *puStack_148;
  undefined8 local_140;
  undefined8 uStack_138;
  undefined8 uStack_130;
  undefined8 uStack_128;
  undefined8 local_120;
  undefined8 uStack_118;
  undefined8 uStack_110;
  undefined8 uStack_108;
  undefined8 local_f8;
  undefined8 local_f0;
  undefined8 uStack_e8;
  undefined8 uStack_e0;
  undefined8 uStack_d8;
  undefined8 local_d0;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined8 uStack_b8;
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
  long local_48;
  
  local_48 = *_DAT_1e01eb5c8;
  lVar25 = param_5;
  iVar24 = param_4;
  if (param_3 == (undefined8 *)0x0) {
    uStack_e8 = param_1[1];
    local_f0 = *param_1;
    uStack_d8 = param_1[3];
    uStack_e0 = param_1[2];
    iVar2 = func_0x00019810d740(*_DAT_1e01da7c0,&local_f0);
    *(int *)(param_5 + 4) = iVar2;
    if (iVar2 == 0) {
      uVar9 = __AXPerAppPermissionsEnabled();
      local_160 = _DAT_1e01eb5a8;
      local_158 = DAT_192a439b0;
      local_150 = ___accessDecisionForRequester_block_invoke;
      puStack_148 = &___block_descriptor_tmp_217;
      uStack_138 = param_1[1];
      local_140 = *param_1;
      uStack_128 = param_1[3];
      uStack_130 = param_1[2];
      uVar6 = _AXShouldCheckPerTargetAccess(uVar9,&local_160);
      if ((int)uVar6 == 0) {
        uVar26 = 1;
        if ((int)uVar9 != 0) {
          uVar26 = 2;
        }
      }
      else {
        uStack_e8 = param_2[1];
        local_f0 = *param_2;
        uStack_d8 = param_2[3];
        uStack_e0 = param_2[2];
        uVar6 = _isProcessOfThisApp(&local_f0);
        if ((uVar6 & 1) != 0) {
          uStack_a8 = param_1[1];
          local_b0 = *param_1;
          uStack_98 = param_1[3];
          uStack_a0 = param_1[2];
          uStack_c8 = param_2[1];
          local_d0 = *param_2;
          uStack_b8 = param_2[3];
          uStack_c0 = param_2[2];
          uStack_68 = param_1[1];
          local_70 = *param_1;
          uStack_58 = param_1[3];
          uStack_60 = param_1[2];
          uStack_88 = param_2[1];
          local_90 = *param_2;
          uStack_78 = param_2[3];
          uStack_80 = param_2[2];
          lVar13 = _TCCLibraryCore(0);
          if ((((lVar13 == 0) ||
               (lVar13 = _getkTCCServiceAccessibilityPerTargetSymbolLoc(), lVar13 == 0)) ||
              (lVar13 = _TCCLibraryCore(0), lVar13 == 0)) ||
             (lVar13 = _gettcc_indirect_object_create_with_target_app_audit_tokenSymbolLoc(),
             lVar13 == 0)) {
            uVar26 = 5;
LAB_192a06aac:
            uVar9 = 0;
            *(undefined4 *)(param_5 + 0x18) = uVar26;
          }
          else {
            pcVar7 = (code *)_gettcc_indirect_object_create_with_target_app_audit_tokenSymbolLoc();
            if (pcVar7 == (code *)0x0) {
              uVar6 = __AXPerTargetDecisionForThisProcessToBundleIdentifier_cold_1();
              goto LAB_192a06b00;
            }
            uStack_e8 = uStack_88;
            local_f0 = local_90;
            uStack_d8 = uStack_78;
            uStack_e0 = uStack_80;
            puVar8 = (undefined8 *)(*pcVar7)(&local_f0);
            if (puVar8 == (undefined8 *)0x0) {
              uVar26 = 6;
              goto LAB_192a06aac;
            }
            uVar9 = _getkTCCServiceAccessibilityPerTarget();
            uStack_e8 = uStack_68;
            local_f0 = local_70;
            uStack_d8 = uStack_58;
            uStack_e0 = uStack_60;
            iVar24 = 0;
            param_3 = puVar8;
            uVar9 = func_0x00019810ded0(uVar9,&local_f0);
            func_0x000198107270(puVar8);
            *(undefined1 *)(param_5 + 8) = 1;
            *(undefined8 *)(param_5 + 0x10) = uVar9;
            uVar9 = _AXPerTargetDecisionForRight(uVar9);
            if ((param_4 != 0) && ((int)uVar9 == 3)) {
              uStack_e8 = 0;
              local_f0 = 0;
              uStack_d8 = 0;
              uStack_e0 = 0;
              local_f8 = 0x400;
              uStack_68 = uStack_a8;
              local_70 = local_b0;
              uStack_58 = uStack_98;
              uStack_60 = uStack_a0;
              param_3 = &local_f8;
              iVar24 = (int)param_5 + 0x2d;
              iVar2 = func_0x00019810dea0(&local_70,&local_f0);
              if (iVar2 == 0) {
                uStack_68 = uStack_e8;
                local_70 = local_f0;
                uStack_58 = uStack_d8;
                uStack_60 = uStack_e0;
                uStack_118 = uStack_c8;
                local_120 = local_d0;
                uStack_108 = uStack_b8;
                uStack_110 = uStack_c0;
                param_3 = &local_120;
                iVar24 = (int)param_5 + 0x1c;
                __AXRegisterControlComputerAccessFromSource(&local_70,param_5 + 0x2d);
              }
              else {
                *(undefined1 *)(param_5 + 0x2d) = 0;
                uStack_68 = uStack_a8;
                local_70 = local_b0;
                uStack_58 = uStack_98;
                uStack_60 = uStack_a0;
                __AXLogControlComputerAccessSourceLookupFailed(&local_70);
              }
              uVar9 = 3;
            }
          }
          uVar6 = _AXAccessDecisionForPerTargetDecision(uVar9);
          goto LAB_192a068f8;
        }
        uVar6 = 0;
        uVar26 = 3;
      }
      goto LAB_192a068b4;
    }
    *(undefined4 *)(param_5 + 0x18) = 8;
    uVar6 = 1;
  }
  else {
    uVar6 = 0;
    uVar26 = 4;
LAB_192a068b4:
    *(undefined4 *)(param_5 + 0x18) = uVar26;
  }
LAB_192a068f8:
  if (*_DAT_1e01eb5c8 == local_48) {
    return uVar6;
  }
LAB_192a06b00:
  auVar28 = func_0x000198104320(uVar6);
  puVar23 = auVar28._8_8_;
  puVar8 = auVar28._0_8_;
  lStack_1d8 = *_DAT_1e01eb5c8;
  _AXPerAppCountDecision(*puVar23,param_3);
  uVar9 = _AXTCCChangeGeneration();
  uStack_328 = puVar8[1];
  uStack_330 = *puVar8;
  uStack_318 = puVar8[3];
  uStack_320 = puVar8[2];
  uVar10 = func_0x000198106680(&uStack_330);
  uStack_328 = puVar8[1];
  uStack_330 = *puVar8;
  uStack_318 = puVar8[3];
  uStack_320 = puVar8[2];
  uVar11 = func_0x00019810dca0(&uStack_330);
  uVar1 = *puVar23;
  uStack_37c = 0;
  uVar12 = _AXPerAppDecisionLogLimiter();
  uStack_330 = CONCAT44((int)uVar11,(int)uVar10);
  uStack_328 = (ulong)uVar1 << 0x20;
  uStack_320 = (ulong)param_3 & 0xffffffff;
  uStack_318 = uVar9;
  uVar6 = _AXPerAppLogLimiterShouldLog(uVar12,&uStack_330,&uStack_37c);
  if ((int)uVar6 != 0) {
    uStack_200 = 0;
    uStack_208 = 0;
    uStack_1f0 = 0;
    uStack_1f8 = 0;
    uStack_220 = 0;
    uStack_228 = 0;
    uStack_210 = 0;
    uStack_218 = 0;
    uStack_1e8 = 0;
    uStack_230 = 0;
    uStack_238 = 0;
    uStack_240 = 0;
    uStack_248 = 0;
    uStack_250 = 0;
    uStack_258 = 0;
    uStack_260 = 0;
    uStack_268 = 0;
    uStack_270 = 0;
    uStack_278 = 0;
    uStack_280 = 0;
    uStack_288 = 0;
    uStack_290 = 0;
    uStack_298 = 0;
    uStack_2a0 = 0;
    uStack_2a8 = 0;
    uStack_2b0 = 0;
    uStack_2b8 = 0;
    uStack_2c0 = 0;
    uStack_2c8 = 0;
    uStack_2d0 = 0;
    uStack_2d8 = 0;
    uStack_2e0 = 0;
    uStack_2e8 = 0;
    uStack_2f0 = 0;
    uStack_2f8 = 0;
    uStack_300 = 0;
    uStack_308 = 0;
    uStack_310 = 0;
    uStack_318 = 0;
    uStack_320 = 0;
    uStack_328 = 0;
    uStack_348 = puVar8[1];
    uStack_350 = *puVar8;
    uStack_338 = puVar8[3];
    uStack_340 = puVar8[2];
    auStack_368[0] = 0;
    uVar12 = puVar8[1];
    uStack_418 = puVar8[3];
    uStack_428 = (undefined4)uVar12;
    uStack_424 = (undefined2)((ulong)uVar12 >> 0x20);
    uStack_422 = (undefined2)((ulong)uVar12 >> 0x30);
    uStack_430 = (undefined4)*puVar8;
    uStack_42c = (undefined4)((ulong)*puVar8 >> 0x20);
    uStack_420 = (undefined6)puVar8[2];
    uStack_41a = (undefined2)((ulong)puVar8[2] >> 0x30);
    uVar12 = func_0x000198106680(&uStack_430);
    iVar2 = func_0x000198106720(uVar12,0,auStack_368,4,&uStack_350);
    uStack_330 = _AXPerAppSigningToken(iVar2 == 0,auStack_368[0]);
    uStack_428 = (undefined4)uStack_348;
    uStack_424 = (undefined2)((ulong)uStack_348 >> 0x20);
    uStack_422 = (undefined2)((ulong)uStack_348 >> 0x30);
    uStack_430 = (undefined4)uStack_350;
    uStack_42c = (undefined4)((ulong)uStack_350 >> 0x20);
    uStack_418 = uStack_338;
    uStack_420 = (undefined6)uStack_340;
    uStack_41a = (undefined2)((ulong)uStack_340 >> 0x30);
    lVar13 = func_0x000198106530(0,&uStack_430);
    if (lVar13 == 0) {
      lVar14 = 0;
      lVar15 = 0;
    }
    else {
      lVar14 = func_0x000198106520(lVar13,0);
      lVar15 = func_0x00019810d720(lVar13,0);
    }
    uStack_328 = CONCAT71(uStack_328._1_7_,lVar15 != 0);
    _copyIdentifierOrDash(lVar14,(long)&uStack_328 + 1,0x100);
    _copyIdentifierOrDash(lVar15,(long)&uStack_228 + 1,0x40);
    if (lVar14 != 0) {
      func_0x000198102b80(lVar14);
    }
    if (lVar15 != 0) {
      func_0x000198102b80(lVar15);
    }
    if (lVar13 != 0) {
      func_0x000198102b80(lVar13);
    }
    iVar2 = _ourResponsiblePid();
    pcVar27 = "-";
    if ((int)param_3 == 4) {
      pcVar27 = "-";
      if (*(char *)((long)puVar23 + 0x2d) != '\0') {
        pcVar27 = (char *)((long)puVar23 + 0x2d);
      }
    }
    uVar12 = _AXPerAppLogServer();
    iVar3 = _AXPerAppSkipIsFailure(puVar23[6]);
    uVar26 = 0;
    if (iVar3 != 0) {
      uVar26 = 0x10;
    }
    uVar6 = func_0x0001981048b0(uVar12,uVar26);
    if ((int)uVar6 != 0) {
      uVar16 = _AXPerAppRequestIDToken(puVar23 + 7);
      uVar10 = _AXPerAppProcessToken(uVar10,uVar11,&uStack_350);
      iVar4 = func_0x000198104560();
      iVar3 = 0;
      if (iVar2 != iVar4) {
        iVar3 = iVar2;
      }
      uVar11 = _AXPerAppProcessToken(iVar3,0xffffffff,auStack_368);
      uVar17 = _AXPerAppBranchToken(*puVar23);
      uVar18 = _AXPerAppTriStateToken(puVar23[1]);
      uVar19 = _AXPerAppRightToken((char)puVar23[2],*(undefined8 *)(puVar23 + 4),auStack_378);
      uVar20 = _AXPerAppDecisionToken(param_3);
      uVar21 = _AXPerAppApprovalToken(iVar24);
      uVar22 = _AXPerAppTriStateToken(lVar25);
      uVar5 = _AXTCCChangeObserverIsObserving();
      uStack_3c2 = _AXPerAppSkipToken(puVar23[6]);
      uStack_430 = (undefined4)DAT_192a43a20;
      uStack_42c = (undefined4)uVar16;
      uStack_428 = (undefined4)((ulong)uVar16 >> 0x20);
      uStack_424 = 0x822;
      uStack_422 = (undefined2)uVar10;
      uStack_420 = (undefined6)((ulong)uVar10 >> 0x10);
      uStack_41a = 0x822;
      uStack_410 = 0x822;
      uStack_406 = 0x822;
      uStack_3fc = 0x822;
      uStack_3f2 = 0x822;
      uStack_3e8 = 0x822;
      uStack_3de = 0x822;
      uStack_3d4 = 0x400;
      uStack_3ce = 0x800;
      uStack_3c4 = 0x822;
      uStack_3ba = 0x822;
      uStack_3b8 = uStack_330;
      uStack_3b0 = 0x400;
      uStack_3ae = (uint)(byte)uStack_328;
      uStack_3aa = 0x400;
      uStack_3a8 = uStack_37c;
      uStack_3a4 = 0x821;
      uStack_39a = 0x821;
      uStack_390 = 0x821;
      uStack_418 = uVar11;
      uStack_40e = uVar17;
      uStack_404 = uVar18;
      uStack_3fa = uVar19;
      uStack_3f0 = uVar20;
      uStack_3e6 = uVar21;
      uStack_3dc = uVar22;
      uStack_3d2 = uVar5;
      uStack_3cc = uVar9;
      lStack_3a2 = (long)&uStack_328 + 1;
      lStack_398 = (long)&uStack_228 + 1;
      pcStack_38e = pcVar27;
      uVar6 = func_0x000198104360(&MACH_HEADER,uVar12,uVar26,
                                  "event=decision v=1 req=%{public}s src=%{public}s host=%{public}s branch=%{public}s globalOK=%{public}s right=%{public}s decision=%{public}s approval=%{public}s denialCached=%{public}s observing=%d gen=%llu skip=%{public}s signing=%{public}s hasTeam=%d repeats=%u | srcSigningID=%{private}s srcTeam=%{private}s srcPath=%{private}s"
                                  ,&uStack_430,0xaa);
    }
  }
  if (*_DAT_1e01eb5c8 == lStack_1d8) {
    return uVar6;
  }
  func_0x000198104320();
  return (ulong)_gRequestServicedBySecondaryThread;
}

