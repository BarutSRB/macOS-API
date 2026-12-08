
void __NSAnchoredChildWindow_observeValueForKeyPath_ofObject_change_context___18ab58f6c
               (undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
               undefined8 param_5,undefined8 param_6)

{
  int iVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined1 auVar4 [16];
  undefined8 uStack_50;
  undefined8 uStack_48;
  
  uVar2 = func_0x000190108f20(param_3);
  uVar3 = func_0x000190108f20(param_4);
  auVar4 = func_0x000190108f20(param_5);
  iVar1 = func_0x00019005ece0(uVar2,auVar4._8_8_,0x1e2846360);
  if (iVar1 == 0) {
    uStack_48 = uRam00000001e0767348;
    uStack_50 = param_1;
    func_0x000190108ea0(&uStack_50,0x1f55124b0,uVar2,uVar3,auVar4._0_8_,param_6);
  }
  else {
    func_0x00019000f990(param_1);
  }
  func_0x000190108f10(auVar4._0_8_);
  func_0x000190108f10(uVar3);
  func_0x000190108f10(uVar2);
  return;
}

