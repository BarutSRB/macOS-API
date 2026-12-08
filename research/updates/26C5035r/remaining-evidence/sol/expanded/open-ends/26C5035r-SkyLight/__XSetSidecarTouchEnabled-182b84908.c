
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __XSetSidecarTouchEnabled(int *param_1,long param_2)

{
  char cVar1;
  undefined8 uVar2;
  int iVar3;
  ulong uVar4;
  undefined4 uVar5;
  undefined4 local_50;
  char *local_4c;
  undefined2 local_40 [8];
  
  if ((*param_1 < 0) || (param_1[1] != 0x24)) {
    *(undefined4 *)(param_2 + 0x20) = 0xfffffed0;
    *(undefined8 *)(param_2 + 0x18) = *_DAT_1e01cbf70;
  }
  else {
    cVar1 = (char)param_1[8];
    uVar4 = _WSCallerHasAccessibilityUIEntitlement();
    uVar2 = _touch_log;
    if ((uVar4 & 1) == 0) {
      _SLSLogBreak();
      uVar2 = _default_log;
      iVar3 = func_0x0001880770b0(_default_log,0x10);
      if (iVar3 != 0) {
        local_40[0] = 0;
        func_0x000188075f50(&MACH_HEADER,uVar2,0x10,"Not entitled to control touch enablement.",
                            local_40,2);
      }
      uVar5 = 0x3ea;
    }
    else {
      iVar3 = func_0x0001880770b0(_touch_log,0);
      if (iVar3 != 0) {
        local_4c = "enabled";
        if (cVar1 == '\0') {
          local_4c = "disabled";
        }
        local_50 = (undefined4)DAT_182c556f8;
        func_0x000188075f70(&MACH_HEADER,uVar2,0,"AX wants touch %{public}s",&local_50,0xc);
      }
      __ZL13sTouchEnabled_0 = cVar1;
      if (cVar1 != '\0') {
        _WSEventReportDisplayHostState();
      }
      uVar5 = 0;
    }
    *(undefined4 *)(param_2 + 0x20) = uVar5;
  }
  return;
}

