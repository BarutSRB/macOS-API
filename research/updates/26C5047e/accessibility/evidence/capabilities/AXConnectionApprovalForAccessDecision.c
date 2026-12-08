
undefined1 _AXConnectionApprovalForAccessDecision(int param_1,int param_2,int param_3)

{
  undefined1 uVar1;
  undefined1 uVar2;
  
  uVar2 = 2;
  if (param_3 == 0 || param_2 == 0) {
    uVar2 = 0;
  }
  uVar1 = 0;
  if (param_1 == 2) {
    uVar1 = uVar2;
  }
  uVar2 = param_2 != 0;
  if (param_1 != 3) {
    uVar2 = uVar1;
  }
  uVar1 = 2;
  if (param_1 != 1) {
    uVar1 = uVar2;
  }
  return uVar1;
}

