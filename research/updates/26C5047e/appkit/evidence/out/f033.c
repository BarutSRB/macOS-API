
void f033(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 uVar1;
  long lVar2;
  long lVar3;
  long lVar4;
  undefined1 auVar5 [16];
  undefined8 uStack_40;
  undefined8 uStack_38;
  
  uStack_38 = func_0x000190109a20();
  uVar1 = uRam00000001e0776908;
  uStack_40 = param_1;
  lVar2 = func_0x000190108fc0(param_3);
  lVar3 = func_0x000190108fc0(param_1);
  func_0x000190108f40(&uStack_40,uVar1,lVar2);
  auVar5 = func_0x000190085fa0(lVar3);
  if (auVar5._0_8_ == 0) {
    func_0x00019007f760(lVar3,auVar5._8_8_,5);
    (**(code **)(lVar3 + lRam00000001eb4fad60))();
    lVar4 = lVar3;
  }
  else {
    lVar4 = lVar2;
    lVar2 = lVar3;
  }
  func_0x000190108fb0(lVar4);
  func_0x000190108fb0(lVar2);
  return;
}

