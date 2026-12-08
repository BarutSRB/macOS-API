
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 _AXIsProcessTrustedWithOptions(long param_1)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined8 uVar5;
  long lVar6;
  long lVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  long lVar10;
  long lVar11;
  long lVar12;
  undefined1 auVar13 [16];
  int iStack_4ec;
  undefined8 uStack_4e8;
  ulong uStack_4e0;
  undefined8 uStack_4d8;
  undefined *puStack_4d0;
  undefined *puStack_4c8;
  undefined8 uStack_4c0;
  undefined1 auStack_4b8 [1024];
  long lStack_b8;
  int local_60;
  undefined4 local_5c;
  undefined2 local_58;
  undefined4 local_56;
  undefined2 local_52;
  char *local_50;
  undefined2 local_48;
  undefined4 local_46;
  undefined2 local_42;
  char *local_40;
  
  uVar5 = _myResponsiblePid();
  uVar5 = _hasAuthorizationForControlComputer(uVar5,0,1);
  if ((param_1 == 0) || ((int)uVar5 != 0)) {
    return uVar5;
  }
  lVar6 = func_0x000198102b60(param_1);
  lVar7 = func_0x000198106770();
  if (lVar6 != lVar7) {
    return uVar5;
  }
  uVar8 = func_0x000198102b40(param_1,_kAXTrustedCheckOptionPrompt);
  lVar6 = func_0x000198102b60();
  lVar7 = func_0x000198106620();
  if (lVar6 == lVar7) {
    iVar1 = func_0x000198107c20(uVar8);
    if (iVar1 == 0) {
      return uVar5;
    }
  }
  else {
    lVar6 = func_0x000198102b60(uVar8);
    lVar7 = func_0x0001981067f0();
    if (lVar6 != lVar7) {
      return uVar5;
    }
    local_60 = 0;
    iVar1 = func_0x000198106800(uVar8,3,&local_60);
    if (iVar1 == 0) {
      return uVar5;
    }
    if (local_60 != 1) {
      return uVar5;
    }
  }
  __AXRegisterControlComputerAccess(0,1);
  iVar1 = func_0x0001981080f0(&cfstringStruct_1e328eb30,&cfstringStruct_1e328eb50,0);
  if (iVar1 == 0) {
    return uVar5;
  }
  if (__axLogTCC_onceToken != -1) {
    _AXUIElementCopyAttributeNames_cold_1();
  }
  uVar8 = __axLogTCC_log;
  iVar1 = func_0x0001981048b0(__axLogTCC_log,0);
  if (iVar1 != 0) {
    uVar2 = func_0x000198104560();
    func_0x000198104560();
    local_56 = func_0x00019810e090();
    local_60 = (int)DAT_192909be0;
    local_58 = 0x400;
    local_52 = 0x820;
    local_50 = 
    "/AppleInternal/Library/BuildRoots/4~CbztugCP2nDsbL6Opcy2jatMALlowQr8M2r1inc/Library/Caches/com.apple.xbs/TemporaryDirectory.WUbXox/Sources/HIServices/Accessibility.subproj/Accessibility.c"
    ;
    local_48 = 0x400;
    local_46 = 0xb3;
    local_42 = 0x820;
    local_40 = "AXIsProcessTrustedWithOptions";
    local_5c = uVar2;
    func_0x000198104360(&MACH_HEADER,uVar8,0,
                        "HIServicesAXDebug: Making request to show TCC dialog Pid:%i ResponsiblePid:%i File:%s Line:%i Function:%s\n"
                        ,&local_60,0x28);
  }
  iVar1 = func_0x0001981080f0(&cfstringStruct_1e328eb70,&cfstringStruct_1e328eb50,0);
  if (iVar1 == 0) {
    return uVar5;
  }
  auVar13 = func_0x0001981043c0();
  lVar6 = auVar13._8_8_;
  lStack_b8 = *_DAT_1e01cbd68;
  uVar5 = func_0x000198104560();
  func_0x0001981043f0(auStack_4b8,0x400);
  uStack_4e8 = 0x400;
  iStack_4ec = 0;
  func_0x00019810e0b0(uVar5,&iStack_4ec,0,&uStack_4e8,auStack_4b8);
  iVar1 = iStack_4ec;
  iVar3 = func_0x000198106460();
  if (iVar3 == 0) {
    lVar7 = func_0x00019810d4b0();
    uVar8 = 0;
    if (lVar7 == 0) goto LAB_1928c810c;
    lVar11 = func_0x000198102b40(lVar7,&cfstringStruct_1e328f110);
    if (lVar11 != 0) {
      lVar12 = func_0x000198102b60();
      lVar10 = func_0x0001981067f0();
      if (lVar12 == lVar10) {
        uStack_4e0 = uStack_4e0 & 0xffffffff00000000;
        iVar4 = func_0x000198106800(lVar11,3,&uStack_4e0);
        iVar3 = (int)uStack_4e0;
        uVar8 = func_0x000198102b80(lVar7);
        if (iVar3 == 0 || iVar4 == 0) goto LAB_1928c810c;
        goto LAB_1928c7e1c;
      }
    }
    uVar8 = func_0x000198102b80(lVar7);
  }
  else {
LAB_1928c7e1c:
    uVar8 = _hasAuthorizationForControlComputer(iVar1,auVar13._0_8_,0);
    if ((int)uVar8 == 0) {
      if (lVar6 != 1) {
        lVar7 = func_0x000198106850(0,0,&cfstringStruct_1e328f0b0);
        if (lVar7 != 0) {
          iVar1 = _controlComputerCacheContainsValue
                            (_gDidNotifySystemOfAttemptToControlComputerCache,lVar7);
          uVar8 = func_0x000198102b80(lVar7);
          if (iVar1 != 0) goto LAB_1928c810c;
        }
        lVar7 = func_0x000198106850(0,0,&cfstringStruct_1e328f0b0);
        if (lVar7 != 0) {
          iVar1 = _controlComputerCacheContainsValue(_gControlComputerWasOnceTrustedCache,lVar7);
          uVar8 = func_0x000198102b80(lVar7);
          if (iVar1 != 0) goto LAB_1928c810c;
        }
      }
      lVar7 = func_0x000198106850(0,0,&cfstringStruct_1e328f0b0);
      if (lVar7 != 0) {
        _controlComputerCacheAddValue(&_gDidNotifySystemOfAttemptToControlComputerCache,lVar7);
        func_0x000198102b80(lVar7);
      }
      lVar7 = (long)iStack_4ec;
      uVar9 = func_0x000198106460();
      if (lVar6 == 1) {
        uVar8 = func_0x000198106420(0,0);
      }
      else {
        uVar8 = _DAT_1e01cbbb8;
      }
      lVar11 = func_0x000198107970("com.apple.universalaccessAuthWarn",uVar8,0);
      uVar8 = 0;
      if (lVar11 != 0) {
        func_0x0001981065a0(lVar11,uVar9);
        func_0x000198107a00(lVar11,&___block_literal_global_165);
        func_0x0001981079a0(lVar11);
        lVar12 = func_0x000198107a70(0,0,0);
        if (lVar12 != 0) {
          func_0x000198107b60(lVar12,"pid",(long)(int)uVar5);
          func_0x000198107b60(lVar12,"responsiblePid",lVar7);
          func_0x000198107b60(lVar12,"accessType",auVar13._0_8_);
          func_0x000198107b60(lVar12,"displayType",lVar6);
          func_0x000198107b80(lVar12,"responsiblePidPath",auStack_4b8);
          if (lVar6 == 1) {
            uVar5 = func_0x000198106b80(0);
            uVar8 = func_0x000198104490(0,5000000000);
            func_0x0001981079c0(lVar11,lVar12);
            uStack_4e0 = _DAT_1e01cbd48;
            uStack_4d8 = DAT_192909be8;
            puStack_4d0 = &___notifySystemOfAttemptToControlComputer_block_invoke_2;
            puStack_4c8 = &___block_descriptor_tmp_171;
            uStack_4c0 = uVar5;
            func_0x0001981079b0(lVar11,&uStack_4e0);
            func_0x000198106ba0(uVar5,uVar8);
            func_0x000198106b50(uVar5);
          }
          else {
            func_0x0001981079c0(lVar11,lVar12);
          }
          func_0x000198107bc0(lVar12);
        }
        uVar8 = func_0x000198107bc0(lVar11);
      }
    }
  }
LAB_1928c810c:
  if (*_DAT_1e01cbd68 == lStack_b8) {
    return uVar8;
  }
  func_0x000198104320();
  return 0xffff9d90;
}

