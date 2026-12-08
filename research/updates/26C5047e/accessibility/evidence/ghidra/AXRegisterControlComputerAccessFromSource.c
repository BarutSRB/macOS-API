
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
__AXRegisterControlComputerAccessFromSource
          (undefined8 *param_1,undefined8 param_2,undefined8 param_3,undefined1 *param_4)

{
  int iVar1;
  int iVar2;
  undefined8 uVar3;
  int *piVar4;
  undefined1 auVar5 [16];
  undefined8 uStack_8a8;
  undefined8 uStack_8a0;
  undefined1 *puStack_898;
  undefined1 *puStack_890;
  code *pcStack_888;
  undefined8 local_880;
  undefined8 uStack_878;
  undefined8 uStack_870;
  undefined8 uStack_868;
  undefined8 local_860;
  undefined8 uStack_858;
  undefined8 uStack_850;
  undefined8 uStack_848;
  undefined8 local_840;
  undefined8 uStack_838;
  undefined8 uStack_830;
  undefined8 uStack_828;
  undefined8 local_820;
  undefined8 uStack_818;
  undefined8 uStack_810;
  undefined8 uStack_808;
  undefined8 local_800;
  undefined8 uStack_7f8;
  undefined8 uStack_7f0;
  undefined8 uStack_7e8;
  undefined8 local_7e0;
  undefined8 uStack_7d8;
  undefined8 uStack_7d0;
  undefined8 uStack_7c8;
  undefined8 local_7c0;
  undefined8 uStack_7b8;
  undefined8 uStack_7b0;
  undefined8 uStack_7a8;
  undefined8 local_7a0;
  undefined8 uStack_798;
  undefined8 uStack_790;
  undefined8 uStack_788;
  undefined8 local_780;
  undefined8 uStack_778;
  undefined8 uStack_770;
  undefined8 uStack_768;
  undefined8 local_760;
  undefined8 uStack_758;
  undefined8 uStack_750;
  undefined8 uStack_748;
  undefined8 local_740;
  undefined8 uStack_738;
  undefined8 uStack_730;
  undefined8 uStack_728;
  undefined8 local_720;
  undefined8 uStack_718;
  undefined8 uStack_710;
  undefined8 uStack_708;
  undefined8 local_700;
  undefined8 uStack_6f8;
  undefined8 uStack_6f0;
  undefined8 uStack_6e8;
  undefined8 local_6e0;
  undefined8 uStack_6d8;
  undefined8 uStack_6d0;
  undefined8 uStack_6c8;
  undefined8 local_6c0;
  undefined8 uStack_6b8;
  undefined8 uStack_6b0;
  undefined8 uStack_6a8;
  undefined8 local_6a0;
  undefined8 uStack_698;
  undefined8 uStack_690;
  undefined8 uStack_688;
  undefined4 local_460 [2];
  long local_458;
  undefined4 local_450;
  undefined1 auStack_44c [1028];
  undefined8 local_48;
  
  local_48 = *_DAT_1e01eb5c8;
  *param_4 = 0;
  uVar3 = _AXPerAppPermissionsFeatureEnabled();
  if ((int)uVar3 != 0) {
    func_0x0001981043f0(local_460,0x418);
    uStack_878 = param_1[1];
    local_880 = *param_1;
    uStack_868 = param_1[3];
    uStack_870 = param_1[2];
    local_460[0] = func_0x000198106680(&local_880);
    uStack_878 = param_1[1];
    local_880 = *param_1;
    uStack_868 = param_1[3];
    uStack_870 = param_1[2];
    iVar1 = func_0x00019810dca0(&local_880);
    local_458 = (long)iVar1;
    uStack_878 = param_1[1];
    local_880 = *param_1;
    uStack_868 = param_1[3];
    uStack_870 = param_1[2];
    local_450 = func_0x00019810dca0(&local_880);
    func_0x0001981065c0(auStack_44c,param_2,0x400,0x400);
    uStack_698 = 0;
    local_6a0 = 0;
    uStack_688 = 0;
    uStack_690 = 0;
    uStack_6b8 = 0;
    local_6c0 = 0;
    uStack_6a8 = 0;
    uStack_6b0 = 0;
    uStack_6d8 = 0;
    local_6e0 = 0;
    uStack_6c8 = 0;
    uStack_6d0 = 0;
    uStack_6f8 = 0;
    local_700 = 0;
    uStack_6e8 = 0;
    uStack_6f0 = 0;
    uStack_718 = 0;
    local_720 = 0;
    uStack_708 = 0;
    uStack_710 = 0;
    uStack_738 = 0;
    local_740 = 0;
    uStack_728 = 0;
    uStack_730 = 0;
    uStack_758 = 0;
    local_760 = 0;
    uStack_748 = 0;
    uStack_750 = 0;
    uStack_778 = 0;
    local_780 = 0;
    uStack_768 = 0;
    uStack_770 = 0;
    uStack_798 = 0;
    local_7a0 = 0;
    uStack_788 = 0;
    uStack_790 = 0;
    uStack_7b8 = 0;
    local_7c0 = 0;
    uStack_7a8 = 0;
    uStack_7b0 = 0;
    uStack_7d8 = 0;
    local_7e0 = 0;
    uStack_7c8 = 0;
    uStack_7d0 = 0;
    uStack_7f8 = 0;
    local_800 = 0;
    uStack_7e8 = 0;
    uStack_7f0 = 0;
    uStack_818 = 0;
    local_820 = 0;
    uStack_808 = 0;
    uStack_810 = 0;
    uStack_838 = 0;
    local_840 = 0;
    uStack_828 = 0;
    uStack_830 = 0;
    uStack_858 = 0;
    local_860 = 0;
    uStack_848 = 0;
    uStack_850 = 0;
    uStack_878 = 0;
    local_880 = 0;
    uStack_868 = 0;
    uStack_870 = 0;
    uVar3 = func_0x000198104560();
    iVar1 = _getResponsibleProcessForPid(uVar3,&local_880);
    if (iVar1 == 0) {
      uVar3 = _logDestinationLookupFailed(local_460[0],local_450);
    }
    else {
      uVar3 = _notifySystemOfAttemptToControlDestination
                        (local_460,&local_880,param_3,1,0,0,0,param_4);
    }
  }
  if (*_DAT_1e01eb5c8 == local_48) {
    return uVar3;
  }
  auVar5 = func_0x000198104320();
  piVar4 = auVar5._8_8_;
  pcStack_888 = _getResponsibleProcessForPid;
  uStack_8a8 = 0x400;
  uStack_8a0 = param_3;
  puStack_898 = param_4;
  puStack_890 = auStack_44c + 0x43c;
  iVar1 = func_0x00019810deb0(auVar5._0_8_,piVar4,piVar4 + 2,&uStack_8a8,piVar4 + 5);
  if (iVar1 == 0) {
    iVar1 = *piVar4;
    iVar2 = func_0x000198104560();
    if (iVar1 == iVar2) {
      if (_selfPidversion_onceToken != -1) {
        _registerControlComputerAccessForDestination_cold_1();
      }
      iVar1 = _selfPidversion_pidversion;
    }
    else {
      iVar1 = -1;
    }
    piVar4[4] = iVar1;
    uVar3 = 1;
  }
  else {
    uVar3 = 0;
  }
  return uVar3;
}

