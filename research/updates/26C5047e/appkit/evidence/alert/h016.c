
void h016(long param_1,long param_2)

{
  int iVar1;
  long lVar2;
  long lVar3;
  ulong uVar4;
  undefined1 auStack_48 [24];
  
  func_0x000190109680(param_1 + 0x10,auStack_48,0,0);
  lVar2 = func_0x000190109d90(param_1 + 0x10);
  if (lVar2 == 0) {
    return;
  }
  if (*(long *)(lVar2 + lRam00000001eb505aa8) == 0) {
    if (param_2 != 0) goto LAB_18b6070d4;
  }
  else if (*(long *)(lVar2 + lRam00000001eb505aa8) != param_2) goto LAB_18b6070d4;
  lVar3 = (**(code **)(lVar2 + lRam00000001eb505a98))();
  if (lVar3 != 0) {
    uVar4 = func_0x00019005f750();
    func_0x000190108fb0(lVar3);
    if ((uVar4 & 1) != 0) {
      if ((param_2 != 0) && (iVar1 = func_0x000190060210(param_2), iVar1 != 0)) {
        func_0x000190048150(param_2);
      }
      goto LAB_18b6070d4;
    }
  }
  h011(1);
LAB_18b6070d4:
  func_0x000190108fb0(lVar2);
  return;
}

