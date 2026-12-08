
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void f014(double param_1)

{
  undefined8 uVar1;
  long lVar2;
  undefined8 uVar3;
  long lVar4;
  undefined8 extraout_x1;
  long unaff_x20;
  undefined1 auVar5 [16];
  undefined1 auStack_118 [128];
  undefined1 auStack_68 [24];
  
  func_0x000190109a20();
  lVar4 = lRam00000001eb4fac78;
  uVar1 = 0;
  if (*(long *)(unaff_x20 + lRam00000001eb4fac78) != 0) {
    func_0x00019005dc90();
    uVar1 = *(undefined8 *)(unaff_x20 + lVar4);
  }
  *(undefined8 *)(unaff_x20 + lVar4) = 0;
  func_0x000190108fb0(uVar1);
  if (param_1 <= 0.0) {
    if ((*(byte *)(unaff_x20 + lRam00000001eb4fac68) & 1) == 0) {
      *(undefined1 *)(unaff_x20 + lRam00000001eb4fac68) = 1;
      func_0x000190109680(0x1eb4fb409,auStack_68,0x20,0);
      lVar4 = func_0x000190108fc0();
      lVar2 = func_0x00018b27cd5c(auStack_118 + 0x80,0x1eb4fb409);
      func_0x0001901098d0(auStack_68);
      func_0x00018b2350bc(auStack_118 + 0x80);
      if (lVar2 != 0) {
        func_0x000190108fb0(lVar2);
        (**(code **)(lVar4 + lRam00000001eb4fac60))(1);
      }
    }
  }
  else {
    lVar2 = func_0x000190109620(&UNK_1e2838538,0x18,7);
    func_0x000190109d80(lVar2 + 0x10);
    uVar1 = func_0x0001901070d0(auStack_118 + 0x80);
    uVar3 = func_0x000190108f90(uRam00000001e0183748);
    func_0x000190109bc0(lVar2);
    func_0x000190089610(param_1,uVar3,extraout_x1,0,uVar1);
    uVar3 = func_0x000190108ff0();
    func_0x000190107100(uVar1);
    func_0x000190109ba0(lVar2);
    func_0x000190109ba0(lVar2);
    func_0x000190108f90(uRam00000001e0183720);
    func_0x000190063180();
    auVar5 = func_0x000190108ff0();
    func_0x000190041430(auVar5._0_8_,auVar5._8_8_,uVar3,*puRam00000001e01830c8);
    func_0x000190108fb0(auVar5._0_8_);
    uVar1 = *(undefined8 *)(unaff_x20 + lVar4);
    *(undefined8 *)(unaff_x20 + lVar4) = uVar3;
    func_0x000190108fb0(uVar1);
  }
  return;
}

