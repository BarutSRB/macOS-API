
undefined8 f051(undefined8 param_1,long param_2)

{
  long lVar1;
  long lVar2;
  ulong uVar3;
  undefined1 auStack_48 [24];
  
  func_0x000190109680(param_2 + 0x10,auStack_48,0,0);
  lVar1 = func_0x000190109d90(param_2 + 0x10);
  if (lVar1 != 0) {
    func_0x00019008efe0(param_1);
    lVar2 = func_0x000190108ff0();
    if (lVar2 != 0) {
      uVar3 = f019();
      if ((uVar3 & 1) != 0) {
        f017();
      }
      func_0x000190108fb0(lVar1);
      lVar1 = lVar2;
    }
    func_0x000190108fb0(lVar1);
  }
  return param_1;
}

