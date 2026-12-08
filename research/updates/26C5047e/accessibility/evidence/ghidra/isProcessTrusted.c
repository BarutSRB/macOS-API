
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _isProcessTrusted(void)

{
  code *pcVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined8 uVar6;
  long lVar7;
  ulong uVar8;
  long lVar9;
  undefined8 uVar10;
  ulong unaff_x30;
  undefined8 local_90;
  undefined8 uStack_88;
  char *local_80;
  undefined8 local_78;
  char *local_70;
  undefined8 local_60;
  undefined8 uStack_58;
  char *pcStack_50;
  undefined8 uStack_48;
  
  iVar2 = _AXPerAppPermissionsFeatureEnabled();
  if ((iVar2 == 0) || (iVar2 = __AXAnyTargetAccessAvailable(), iVar2 == 0)) {
    uVar6 = _myResponsiblePid();
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x1929fbbcc);
      (*pcVar1)();
    }
    uVar8 = _hasAuthorizationForControlComputer(uVar6,0,1);
    return uVar8;
  }
  uStack_58 = _UNK_192a439f8;
  local_60 = _DAT_192a439f0;
  uStack_48 = _UNK_192a43a08;
  pcStack_50 = _DAT_192a43a00;
  uVar6 = _myResponsiblePid();
  iVar2 = _hasAuthorizationForControlComputer(uVar6,0,0);
  if (iVar2 != 0) {
    uVar6 = _AXTCCChangeGeneration();
    _logTrustedCheck(4,&DAT_192a439f0,0xffffffff,uVar6);
    return 1;
  }
  _AXTCCChangeObserverStart();
  __AXPerAppLogEnvironmentOnce(1);
  lVar7 = _AXTCCChangeGeneration();
  uVar8 = func_0x00019810a450(8);
  func_0x00019810dc70(&_gControlComputerLock);
  iVar2 = DAT_1eb95b11c;
  if (((_gAnyTargetAccessCache == '\0') || (DAT_1eb95b120 != lVar7)) || (DAT_1eb95b128 <= uVar8)) {
    func_0x00019810dc80(&_gControlComputerLock);
    __AXAnyTargetAccessForSelf(&local_60);
    iVar2 = (int)local_60;
    uVar6 = _AXTCCChangeObserverIsObserving();
    uStack_88 = uStack_58;
    local_90 = local_60;
    local_78 = uStack_48;
    local_80 = pcStack_50;
    uVar8 = _AXAnyTargetAccessCacheLifetime(&local_90,uVar6);
    if (uVar8 != 0xffffffffffffffff) {
      uVar6 = 0;
      if (uVar8 == 0) goto LAB_1929fbcc4;
      lVar9 = func_0x00019810a450(8);
      uVar8 = lVar9 + uVar8;
    }
    func_0x00019810dc70(&_gControlComputerLock);
    _gAnyTargetAccessCache = '\x01';
    DAT_1eb95b119 = 0;
    DAT_1eb95b11b = 0;
    DAT_1eb95b11c = iVar2;
    DAT_1eb95b120 = lVar7;
    DAT_1eb95b128 = uVar8;
    func_0x00019810dc80(&_gControlComputerLock);
    uVar6 = 0;
  }
  else {
    local_60 = CONCAT44(local_60._4_4_,DAT_1eb95b11c);
    func_0x00019810dc80(&_gControlComputerLock);
    uVar6 = 1;
  }
LAB_1929fbcc4:
  uVar10 = _AXPerAppTrustedAccessForAnyTargetRight(iVar2);
  _logTrustedCheck(uVar10,&local_60,uVar6,lVar7);
  iVar3 = _AXShouldRegisterTrustCheck((ulong)(iVar2 != 0),uVar6);
  if (iVar3 != 0) {
    _registerControlComputerAccessWithMessageKeys(0,2,"IsProcessTrusted",0);
    iVar3 = func_0x000198107bb0(&cfstringStruct_1e32c28c0,&cfstringStruct_1e32c28e0,0);
    if (iVar3 != 0) {
      if (__axLogTCC_onceToken != -1) goto LAB_1929fbdf0;
      while( true ) {
        uVar6 = __axLogTCC_log;
        iVar3 = func_0x0001981048b0(__axLogTCC_log,0);
        if (iVar3 != 0) {
          uVar4 = func_0x000198104560();
          func_0x000198104560();
          uVar5 = func_0x00019810de90();
          local_90 = CONCAT44(uVar4,(int)DAT_192a439a0);
          uStack_88 = CONCAT26(0x820,CONCAT42(uVar5,0x400));
          local_80 = 
          "/AppleInternal/Library/BuildRoots/4~CcsVugCcSSfqqohJJOYSRMsV-cOAx1mNdLDqFs4/Library/Caches/com.apple.xbs/TemporaryDirectory.BFudlZ/Sources/HIServices/Accessibility.subproj/Accessibility.c"
          ;
          local_78 = 0x82000000e430400;
          local_70 = "isProcessTrusted";
          func_0x000198104360(&MACH_HEADER,uVar6,0,
                              "HIServicesAXDebug: Making request to show TCC dialog Pid:%i ResponsiblePid:%i File:%s Line:%i Function:%s\n"
                              ,&local_90,0x28);
        }
        iVar3 = func_0x000198107bb0(&cfstringStruct_1e32c2900,&cfstringStruct_1e32c28e0,0);
        if (iVar3 == 0) break;
        func_0x0001981043c0();
LAB_1929fbdf0:
        _AXIsProcessTrustedWithOptions_cold_2();
      }
    }
  }
  return (ulong)(iVar2 != 0);
}

