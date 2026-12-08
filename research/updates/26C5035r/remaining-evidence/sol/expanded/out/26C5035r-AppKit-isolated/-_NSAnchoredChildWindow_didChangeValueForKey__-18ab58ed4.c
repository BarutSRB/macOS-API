
void __NSAnchoredChildWindow_didChangeValueForKey___18ab58ed4
               (undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  int iVar1;
  undefined8 uVar2;
  ulong uVar3;
  undefined1 auVar4 [16];
  undefined8 uStack_30;
  undefined8 uStack_28;
  
  auVar4 = func_0x000190108f20(param_3);
  uVar2 = auVar4._0_8_;
  iVar1 = func_0x00019005ece0(uVar2,auVar4._8_8_,0x1e2846360);
  if ((iVar1 != 0) && (uVar3 = func_0x0001900605a0(param_1), (uVar3 & 1) == 0)) {
    func_0x00019000f990(param_1);
  }
  uStack_28 = uRam00000001e0767348;
  uStack_30 = param_1;
  func_0x000190108ea0(&uStack_30,0x1f4a1fcb0,uVar2);
  func_0x000190108f10(uVar2);
  return;
}

