
undefined4 _AXTrustedCheckPromptForTargets(int param_1,long param_2,int param_3)

{
  undefined4 uVar1;
  undefined4 uVar2;
  
  uVar2 = 1;
  if (0 < param_2) {
    uVar2 = 2;
  }
  uVar1 = 0;
  if (param_3 == 0 && param_1 != 0) {
    uVar1 = uVar2;
  }
  return uVar1;
}

