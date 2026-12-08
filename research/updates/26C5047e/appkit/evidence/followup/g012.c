
void g012(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  long lVar1;
  long lVar2;
  long lVar3;
  long lVar4;
  undefined8 extraout_x1;
  undefined8 uStack_40;
  undefined8 uStack_38;
  
  uStack_38 = func_0x000190109a20();
  uStack_40 = param_1;
  lVar1 = func_0x000190108fc0(param_3);
  lVar2 = func_0x000190108fc0(param_1);
  func_0x000190108f40(&uStack_40,0x1f4bc8ff0,lVar1);
  lVar3 = func_0x000190109d90(lVar2 + lRam00000001eb4faba8);
  if (lVar3 != 0) {
    func_0x00019008dbf0();
    lVar4 = func_0x000190108ff0();
    func_0x000190108fb0(lVar3);
    if (lVar4 != 0) {
      func_0x00019007b7c0(lVar4,extraout_x1,1);
      func_0x000190108fb0(lVar1);
      lVar1 = lVar2;
      lVar2 = lVar4;
    }
  }
  func_0x000190108fb0(lVar1);
  func_0x000190108fb0(lVar2);
  return;
}

