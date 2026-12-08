
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __XSetSidecarTouchEnabled(int *param_1,long param_2)

{
  undefined8 uVar1;
  int iVar2;
  ulong uVar3;
  undefined4 uVar4;
  undefined2 local_30 [8];
  
  if ((*param_1 < 0) || (param_1[1] != 0x24)) {
    *(undefined4 *)(param_2 + 0x20) = 0xfffffed0;
    *(undefined8 *)(param_2 + 0x18) = *_DAT_1e01cc9f8;
  }
  else {
    uVar3 = _WSCallerHasAccessibilityUIEntitlement();
    if ((uVar3 & 1) == 0) {
      _SLSLogBreak();
      uVar1 = _default_log;
      iVar2 = func_0x0001880770a0(_default_log,0x10);
      if (iVar2 != 0) {
        local_30[0] = 0;
        func_0x000188075f50(&MACH_HEADER,uVar1,0x10,"Not entitled to control touch enablement.",
                            local_30,2);
      }
      uVar4 = 0x3ea;
    }
    else {
      uVar4 = 1000;
    }
    *(undefined4 *)(param_2 + 0x20) = uVar4;
  }
  return;
}

