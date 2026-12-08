
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool __NSDirectTouchSystemGestureMenuItem_validateMenuItem___18a8a7984
               (undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 uVar1;
  long lVar2;
  undefined8 uVar3;
  ulong uVar4;
  undefined1 auVar5 [16];
  
  uVar1 = func_0x000190108f20(param_3);
  func_0x000190062ec0(__NSApp);
  auVar5 = func_0x000190108d50();
  uVar3 = auVar5._8_8_;
  lVar2 = auVar5._0_8_;
  if (lVar2 == 0) {
    uVar4 = 0;
  }
  else {
    auVar5 = func_0x00019004ec30(lVar2);
    uVar3 = auVar5._8_8_;
    uVar4 = auVar5._0_8_ & 0xffffffff;
  }
  func_0x00019007f330(uVar1,uVar3,uVar4);
  func_0x000190108f10(lVar2);
  func_0x000190108f10(uVar1);
  return lVar2 != 0;
}

