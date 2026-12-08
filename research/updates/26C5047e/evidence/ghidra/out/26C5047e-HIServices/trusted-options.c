
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _AXIsProcessTrustedWithOptions(uint *param_1)

{
  char cVar1;
  code *pcVar2;
  bool bVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  uint uVar8;
  uint *puVar9;
  uint *puVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  long lVar13;
  undefined8 uVar14;
  undefined8 uVar15;
  undefined8 uVar16;
  undefined8 uVar17;
  long lVar18;
  undefined1 **ppuVar19;
  ulong uVar20;
  uint *unaff_x19;
  ulong unaff_x20;
  uint *unaff_x21;
  long unaff_x28;
  ulong unaff_x30;
  undefined2 local_5e6;
  undefined4 local_5e4;
  undefined1 *local_5e0;
  long lStack_5d8;
  undefined4 uStack_5d0;
  undefined8 local_5cc;
  undefined4 local_5c4;
  undefined8 local_5c0;
  undefined8 uStack_5b8;
  char *local_5b0;
  undefined1 auStack_5a1 [17];
  undefined1 *local_590;
  undefined8 local_588;
  undefined4 local_580;
  undefined4 uStack_57c;
  undefined4 uStack_578;
  undefined4 local_574;
  undefined8 local_570;
  undefined8 uStack_568;
  char *local_560;
  uint local_490;
  undefined4 uStack_48c;
  undefined2 uStack_488;
  undefined2 uStack_486;
  undefined2 uStack_484;
  undefined2 uStack_482;
  undefined4 uStack_480;
  undefined2 uStack_47c;
  undefined2 uStack_47a;
  undefined8 local_478;
  char *local_470;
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
  undefined8 local_2b0;
  undefined8 uStack_2a8;
  undefined8 uStack_2a0;
  undefined8 uStack_298;
  long local_78;
  
  local_78 = *_DAT_1e01eb5c8;
  if (param_1 == (uint *)0x0) {
    param_1 = unaff_x21;
    if (*_DAT_1e01eb5c8 != local_78) goto LAB_1929fbafc;
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x1929fb344);
      (*pcVar2)();
    }
    uVar20 = _isProcessTrusted();
    return uVar20;
  }
  puVar9 = (uint *)func_0x000198102b60();
  puVar10 = (uint *)func_0x000198105ec0();
  if ((puVar9 == puVar10) && (iVar4 = _AXPerAppPermissionsFeatureEnabled(), iVar4 != 0)) {
    uVar11 = func_0x000198102b40(param_1,&cfstringStruct_1e32c2880);
    local_5e6 = 0;
    unaff_x19 = (uint *)_AXTrustedCheckCopyTargetBundleIdentifiers
                                  (uVar11,(long)&local_5e6 + 1,&local_5e6);
    if (unaff_x19 != (uint *)0x0) {
      func_0x000198102b40(param_1,_kAXTrustedCheckOptionPrompt);
      iVar4 = _AXTrustedCheckBooleanOption();
      puVar9 = unaff_x19;
      if ((char)local_5e6 == '\0') {
        cVar1 = local_5e6._1_1_;
        uVar11 = _myResponsiblePid();
        iVar5 = _hasAuthorizationForControlComputer(uVar11,0,0);
        if (iVar5 != 0) {
          unaff_x20 = 1;
          goto LAB_1929fb93c;
        }
        unaff_x20 = (ulong)(cVar1 == '\0');
        uVar12 = *_DAT_1e0183d18;
        unaff_x28 = func_0x000198102ad0(uVar12,0,_DAT_1e01842c0);
        lVar13 = func_0x000198105e10(unaff_x19);
        uVar11 = DAT_192a439a8;
        if (0 < lVar13) {
          lVar13 = 0;
          do {
            uVar14 = func_0x000198105e40(unaff_x19,lVar13);
            uVar15 = __AXPerTargetDecisionForThisProcessToBundleIdentifier();
            uVar16 = _AXPerAppLogClient();
            iVar5 = func_0x0001981048b0(uVar16,1);
            if (iVar5 != 0) {
              _AXAccessDecisionForPerTargetDecision(uVar15);
              uVar17 = _AXPerAppDecisionToken();
              local_490 = (uint)uVar11;
              uStack_48c = (undefined4)uVar14;
              uStack_488 = (undefined2)((ulong)uVar14 >> 0x20);
              uStack_486 = (undefined2)((ulong)uVar14 >> 0x30);
              uStack_484 = 0x822;
              uStack_482 = (undefined2)uVar17;
              uStack_480 = (undefined4)((ulong)uVar17 >> 0x10);
              uStack_47c = (undefined2)((ulong)uVar17 >> 0x30);
              func_0x000198104360(&MACH_HEADER,uVar16,1,
                                  "Per-app accessibility access from this process to %{private}@: %{public}s"
                                  ,&local_490,0x16);
            }
            iVar5 = _AXTrustedCheckIsTrustedForPerTargetDecision(uVar15);
            uVar8 = 0;
            if (iVar5 != 0) {
              uVar8 = (uint)unaff_x20;
            }
            unaff_x20 = (ulong)uVar8;
            if (((int)uVar15 == 3) && (unaff_x28 != 0)) {
              func_0x000198102ac0(unaff_x28,uVar14);
            }
            lVar13 = lVar13 + 1;
            lVar18 = func_0x000198105e10(unaff_x19);
          } while (lVar13 < lVar18);
        }
        iVar5 = _AXShouldRegisterTrustCheck(unaff_x20,0);
        param_1 = &local_490;
        if (iVar5 != 0) {
          _registerControlComputerAccessWithMessageKeys(0,2,"IsProcessTrustedForTargets",0);
          iVar5 = func_0x000198107bb0(&cfstringStruct_1e32c28c0,&cfstringStruct_1e32c28e0,0);
          if (iVar5 != 0) {
            if (__axLogTCC_onceToken != -1) {
              _AXIsProcessTrustedWithOptions_cold_2();
            }
            puVar9 = __axLogTCC_log;
            iVar5 = func_0x0001981048b0(__axLogTCC_log,0);
            if (iVar5 != 0) {
              uVar6 = func_0x000198104560();
              func_0x000198104560();
              uVar7 = func_0x00019810de90();
              local_490 = (uint)DAT_192a439a0;
              uStack_488 = 0x400;
              uStack_486 = (undefined2)uVar7;
              uStack_484 = (undefined2)((uint)uVar7 >> 0x10);
              uStack_482 = 0x820;
              uStack_480 = 0x92a44e55;
              uStack_47c = 1;
              uStack_47a = 0;
              local_478 = 0x82000000e680400;
              local_470 = "isProcessTrustedForTargets";
              uStack_48c = uVar6;
              func_0x000198104360(&MACH_HEADER,puVar9,0,
                                  "HIServicesAXDebug: Making request to show TCC dialog Pid:%i ResponsiblePid:%i File:%s Line:%i Function:%s\n"
                                  ,&local_490,0x28);
            }
            iVar5 = func_0x000198107bb0(&cfstringStruct_1e32c2900,&cfstringStruct_1e32c28e0,0);
            if (iVar5 != 0) goto LAB_1929fbb08;
          }
        }
        if (unaff_x28 == 0) {
          uVar11 = 0;
        }
        else {
          uVar11 = func_0x000198105e10(unaff_x28);
        }
        iVar4 = _AXTrustedCheckPromptForTargets(iVar4,uVar11,unaff_x20);
        if (iVar4 != 2) {
          if (iVar4 != 1) goto LAB_1929fb930;
          _registerControlComputerAccessWithMessageKeys(0,1,"IsProcessTrustedForTargets",0);
          iVar4 = func_0x000198107bb0(&cfstringStruct_1e32c28c0,&cfstringStruct_1e32c28e0,0);
          if (iVar4 == 0) goto LAB_1929fb930;
          if (__axLogTCC_onceToken != -1) {
            _AXIsProcessTrustedWithOptions_cold_2();
          }
          puVar9 = __axLogTCC_log;
          iVar4 = func_0x0001981048b0(__axLogTCC_log,0);
          if (iVar4 == 0) goto LAB_1929fb914;
          uVar6 = func_0x000198104560();
          func_0x000198104560();
          uVar7 = func_0x00019810de90();
          local_490 = (uint)DAT_192a439a0;
          uStack_486 = (undefined2)uVar7;
          uStack_484 = (undefined2)((uint)uVar7 >> 0x10);
          uStack_480 = 0x92a44e55;
          uStack_47c = 1;
          uStack_47a = 0;
          local_478 = 0x82000000e700400;
          local_470 = "isProcessTrustedForTargets";
          uStack_48c = uVar6;
          goto LAB_1929fb900;
        }
        iVar4 = _AXPerAppPermissionsFeatureEnabled();
        if (unaff_x28 == 0) goto LAB_1929fb850;
        if (iVar4 == 0) goto LAB_1929fb850;
        lVar13 = func_0x000198105e10(unaff_x28);
        if (lVar13 == 0) goto LAB_1929fb850;
        uStack_2a8 = 0;
        local_2b0 = 0;
        uStack_298 = 0;
        uStack_2a0 = 0;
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
        local_470 = (char *)0x0;
        uStack_458 = 0;
        uStack_460 = 0;
        uStack_488 = 0;
        uStack_486 = 0;
        uStack_484 = 0;
        uStack_482 = 0;
        local_490 = 0;
        uStack_48c = 0;
        local_478 = 0;
        uStack_480 = 0;
        uStack_47c = 0;
        uStack_47a = 0;
        uVar11 = func_0x000198104560();
        iVar4 = _getResponsibleProcessForPid(uVar11,&local_490);
        if ((iVar4 == 0) || ((int)local_490 < 1)) {
          local_590 = (undefined1 *)0x0;
          local_588 = 0;
          uVar6 = func_0x000198104560();
          local_588 = CONCAT44(uVar6,(undefined4)local_588);
          if (_selfPidversion_onceToken != -1) goto LAB_1929fbb00;
          goto LAB_1929fb7c8;
        }
        local_5e0 = (undefined1 *)0x0;
        lStack_5d8 = (ulong)local_490 << 0x20;
        uStack_5d0 = uStack_480;
        local_5cc = 0xffffffff00000000;
        local_5c4 = 0;
        uStack_5b8 = _UNK_192a439e8;
        local_5c0 = _DAT_192a439e0;
        local_5b0 = "IsProcessTrustedForTargets";
        _AXTCCChangeObserverStart();
        __AXPerAppLogEnvironmentOnce(1);
        _clearDidNotifySystemOfAttemptToControlDestinationCacheIfTCCChanged();
        lVar13 = func_0x00019810c800(uVar12,unaff_x28,&cfstringStruct_1e32c2ea0);
        if (lVar13 != 0) {
          lVar18 = func_0x0001981064b0(0,0,&cfstringStruct_1e32c2ec0);
          func_0x000198102b80(lVar13);
          uVar8 = local_490;
          if (lVar18 != 0) {
            uVar20 = _runningAsRoot();
            if ((uVar20 & 1) == 0) {
              iVar4 = _hasAuthorizationForControlComputer(uVar8,0,0);
              if (iVar4 == 0) {
                func_0x000198102b80(lVar18);
                uVar11 = func_0x000198107540(0,0);
                lVar13 = func_0x000198105e10(unaff_x28);
                if (0 < lVar13) {
                  lVar13 = 0;
                  do {
                    uVar12 = func_0x000198105e40(unaff_x28,lVar13);
                    iVar4 = func_0x000198105f40(uVar12,&local_590,0x100,0x8000100);
                    if (iVar4 != 0) {
                      func_0x0001981099f0(uVar11,0xffffffffffffffff,&local_590);
                    }
                    lVar13 = lVar13 + 1;
                    lVar18 = func_0x000198105e10(unaff_x28);
                  } while (lVar13 < lVar18);
                }
                lVar13 = func_0x000198105d10(uVar11);
                if (lVar13 == 0) {
                  bVar3 = false;
                  uVar12 = 6;
                  local_5e4 = 0;
                }
                else {
                  _AXPerAppRequestIDGenerate(auStack_5a1);
                  local_590 = _DAT_1e01eb5a8;
                  local_588 = DAT_192a439b0;
                  local_580 = 0x92a04414;
                  uStack_57c = 1;
                  uStack_578 = 0xe0b307a8;
                  local_574 = 1;
                  local_5e0 = auStack_5a1;
                  local_570 = uVar11;
                  uVar12 = _notifySystemOfAttemptToControlComputerWithMessageKeys
                                     (local_490,local_490,&uStack_47c,0,1,auStack_5a1,&local_5e4,
                                      &local_590);
                  bVar3 = (int)uVar12 == 0;
                  if ((int)uVar12 != 0) {
                    local_5e0 = (undefined1 *)0x0;
                  }
                }
                _logRequest(&local_5e0,bVar3,uVar12,local_5e4);
                func_0x0001981076f0(uVar11);
                param_1 = &local_490;
                goto LAB_1929fb850;
              }
              uVar11 = 2;
            }
            else {
              uVar11 = 1;
            }
            func_0x000198102b80(lVar18);
            ppuVar19 = &local_5e0;
            goto LAB_1929fb848;
          }
        }
        ppuVar19 = &local_5e0;
        uVar11 = 6;
        goto LAB_1929fb848;
      }
      uVar11 = _myResponsiblePid();
      unaff_x20 = _hasAuthorizationForControlComputer(uVar11,0,0);
      iVar5 = _AXShouldRegisterTrustCheck(unaff_x20,0);
      if (iVar5 != 0) {
        _registerControlComputerAccessWithMessageKeys(0,2,"IsProcessTrustedForAllApplications",0);
        iVar5 = func_0x000198107bb0(&cfstringStruct_1e32c28c0,&cfstringStruct_1e32c28e0,0);
        if (iVar5 != 0) {
          if (__axLogTCC_onceToken != -1) {
            _AXIsProcessTrustedWithOptions_cold_2();
          }
          param_1 = __axLogTCC_log;
          iVar5 = func_0x0001981048b0(__axLogTCC_log,0);
          if (iVar5 != 0) {
            uVar6 = func_0x000198104560();
            func_0x000198104560();
            uVar7 = func_0x00019810de90();
            local_490 = (uint)DAT_192a439a0;
            uStack_488 = 0x400;
            uStack_486 = (undefined2)uVar7;
            uStack_484 = (undefined2)((uint)uVar7 >> 0x10);
            uStack_482 = 0x820;
            uStack_480 = 0x92a44e55;
            uStack_47c = 1;
            uStack_47a = 0;
            local_478 = 0x82000000e840400;
            local_470 = "isProcessTrustedForAllApplications";
            uStack_48c = uVar6;
            func_0x000198104360(&MACH_HEADER,param_1,0,
                                "HIServicesAXDebug: Making request to show TCC dialog Pid:%i ResponsiblePid:%i File:%s Line:%i Function:%s\n"
                                ,&local_490,0x28);
          }
          iVar5 = func_0x000198107bb0(&cfstringStruct_1e32c2900,&cfstringStruct_1e32c28e0,0);
          if (iVar5 != 0) goto LAB_1929fbb08;
        }
      }
      if (iVar4 == 0) goto LAB_1929fb93c;
      if ((int)unaff_x20 != 0) goto LAB_1929fb93c;
      _registerControlComputerAccessWithMessageKeys
                (0,1,"IsProcessTrustedForAllApplications",&___block_literal_global_215);
      iVar4 = func_0x000198107bb0(&cfstringStruct_1e32c28c0,&cfstringStruct_1e32c28e0,0);
      if (iVar4 == 0) {
LAB_1929fb1bc:
        unaff_x20 = 0;
        goto LAB_1929fb93c;
      }
      if (__axLogTCC_onceToken != -1) {
        _AXIsProcessTrustedWithOptions_cold_2();
      }
      puVar10 = __axLogTCC_log;
      iVar4 = func_0x0001981048b0(__axLogTCC_log,0);
      if (iVar4 != 0) {
        param_1 = (uint *)func_0x000198104560();
        func_0x000198104560();
        uVar6 = func_0x00019810de90();
        local_490 = (uint)DAT_192a439a0;
        uStack_48c = SUB84(param_1,0);
        uStack_488 = 0x400;
        uStack_486 = (undefined2)uVar6;
        uStack_484 = (undefined2)((uint)uVar6 >> 0x10);
        uStack_482 = 0x820;
        uStack_480 = 0x92a44e55;
        uStack_47c = 1;
        uStack_47a = 0;
        local_478 = 0x82000000e8b0400;
        local_470 = "isProcessTrustedForAllApplications";
        func_0x000198104360(&MACH_HEADER,puVar10,0,
                            "HIServicesAXDebug: Making request to show TCC dialog Pid:%i ResponsiblePid:%i File:%s Line:%i Function:%s\n"
                            ,&local_490,0x28);
      }
      iVar4 = func_0x000198107bb0(&cfstringStruct_1e32c2900,&cfstringStruct_1e32c28e0,0);
      if (iVar4 == 0) goto LAB_1929fb1bc;
      goto LAB_1929fbb08;
    }
  }
  unaff_x20 = _isProcessTrusted();
  if ((int)unaff_x20 == 0) {
    puVar9 = (uint *)func_0x000198102b60(param_1);
    puVar10 = (uint *)func_0x000198105ec0();
    if (puVar9 == puVar10) {
      func_0x000198102b40(param_1,_kAXTrustedCheckOptionPrompt);
      iVar4 = _AXTrustedCheckBooleanOption();
      if (iVar4 != 0) {
        _registerControlComputerAccessWithMessageKeys(0,1,"IsProcessTrusted",0);
        iVar4 = func_0x000198107bb0(&cfstringStruct_1e32c28c0,&cfstringStruct_1e32c28e0,0);
        if (iVar4 != 0) {
          if (__axLogTCC_onceToken != -1) {
            _AXIsProcessTrustedWithOptions_cold_2();
          }
          puVar9 = __axLogTCC_log;
          iVar4 = func_0x0001981048b0(__axLogTCC_log,0);
          if (iVar4 != 0) {
            uVar6 = func_0x000198104560();
            func_0x000198104560();
            uVar7 = func_0x00019810de90();
            local_490 = (uint)DAT_192a439a0;
            uStack_488 = 0x400;
            uStack_486 = (undefined2)uVar7;
            uStack_484 = (undefined2)((uint)uVar7 >> 0x10);
            uStack_482 = 0x820;
            uStack_480 = 0x92a44e55;
            uStack_47c = 1;
            uStack_47a = 0;
            local_478 = 0x820000000c50400;
            local_470 = "AXIsProcessTrustedWithOptions";
            uStack_48c = uVar6;
            func_0x000198104360(&MACH_HEADER,puVar9,0,
                                "HIServicesAXDebug: Making request to show TCC dialog Pid:%i ResponsiblePid:%i File:%s Line:%i Function:%s\n"
                                ,&local_490,0x28);
          }
          iVar4 = func_0x000198107bb0(&cfstringStruct_1e32c2900,&cfstringStruct_1e32c28e0,0);
          if (iVar4 != 0) {
LAB_1929fbb08:
            func_0x0001981043c0();
            uVar20 = func_0x0001981055b0("TCC","AX_PER_APP_PERMISSIONS");
            return uVar20;
          }
        }
      }
    }
    unaff_x20 = 0;
  }
  do {
    unaff_x19 = puVar9;
    if (*_DAT_1e01eb5c8 == local_78) {
      return (ulong)((uint)unaff_x20 & 0xff);
    }
LAB_1929fbafc:
    func_0x000198104320();
LAB_1929fbb00:
    _registerControlComputerAccessForDestination_cold_1();
LAB_1929fb7c8:
    local_580 = _selfPidversion_pidversion;
    uStack_57c = 0;
    uStack_578 = 0xffffffff;
    local_574 = 0;
    uStack_568 = _UNK_192a439e8;
    local_570 = _DAT_192a439e0;
    local_560 = "IsProcessTrustedForTargets";
    ppuVar19 = &local_590;
    uVar11 = 4;
LAB_1929fb848:
    _logRequest(ppuVar19,0,uVar11,0);
LAB_1929fb850:
    iVar4 = func_0x000198107bb0(&cfstringStruct_1e32c28c0,&cfstringStruct_1e32c28e0,0);
    if (iVar4 != 0) {
      if (__axLogTCC_onceToken != -1) {
        _AXIsProcessTrustedWithOptions_cold_2();
      }
      puVar9 = __axLogTCC_log;
      iVar4 = func_0x0001981048b0(__axLogTCC_log,0);
      if (iVar4 != 0) {
        uVar8 = func_0x000198104560();
        func_0x000198104560();
        uVar6 = func_0x00019810de90();
        *param_1 = (uint)DAT_192a439a0;
        param_1[1] = uVar8;
        *(undefined4 *)((long)param_1 + 10) = uVar6;
        *(char **)(param_1 + 4) =
             "/AppleInternal/Library/BuildRoots/4~CcsVugCcSSfqqohJJOYSRMsV-cOAx1mNdLDqFs4/Library/Caches/com.apple.xbs/TemporaryDirectory.BFudlZ/Sources/HIServices/Accessibility.subproj/Accessibility.c"
        ;
        local_478 = CONCAT62(local_478._2_6_,0x400);
        *(undefined4 *)((long)param_1 + 0x1a) = 0xe75;
        local_478 = CONCAT26(0x820,(undefined6)local_478);
        *(char **)(param_1 + 8) = "isProcessTrustedForTargets";
LAB_1929fb900:
        uStack_482 = 0x820;
        uStack_488 = 0x400;
        func_0x000198104360(&MACH_HEADER,puVar9,0,
                            "HIServicesAXDebug: Making request to show TCC dialog Pid:%i ResponsiblePid:%i File:%s Line:%i Function:%s\n"
                            ,&local_490,0x28);
      }
LAB_1929fb914:
      iVar4 = func_0x000198107bb0(&cfstringStruct_1e32c2900,&cfstringStruct_1e32c28e0,0);
      if (iVar4 != 0) goto LAB_1929fbb08;
    }
LAB_1929fb930:
    puVar9 = unaff_x19;
    if (unaff_x28 != 0) {
      func_0x000198102b80(unaff_x28);
    }
LAB_1929fb93c:
    func_0x000198102b80(puVar9);
  } while( true );
}

