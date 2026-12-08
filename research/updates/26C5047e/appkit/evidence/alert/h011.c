
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void h011(ulong param_1)

{
  double *pdVar1;
  undefined8 *puVar2;
  uint uVar3;
  long lVar4;
  long lVar5;
  undefined8 uVar6;
  long lVar7;
  undefined8 uVar8;
  long unaff_x20;
  double dVar9;
  undefined1 auVar10 [16];
  long lStack_80;
  undefined8 uStack_78;
  
  h002();
  uVar3 = 1;
  if (((param_1 & 1) == 0) &&
     (lVar4 = (**(code **)(unaff_x20 + lRam00000001eb505a98))(), lVar4 != 0)) {
    uVar3 = func_0x00019005f750();
    func_0x000190108fb0(lVar4);
    uVar3 = uVar3 ^ 1;
  }
  lVar5 = func_0x000190109620(&UNK_1e28530a0,0x18,7);
  func_0x000190109d80(lVar5 + 0x10);
  uVar6 = f031(0);
  lVar7 = func_0x000190108d70();
  pdVar1 = (double *)(lVar7 + lRam00000001eb4fac70);
  *pdVar1 = 0.0;
  *(undefined1 *)(pdVar1 + 1) = 1;
  *(undefined8 *)(lVar7 + lRam00000001eb4fac78) = 0;
  puVar2 = (undefined8 *)(lVar7 + lRam00000001eb4fac80);
  puVar2[1] = 0;
  *puVar2 = 0;
  puVar2[3] = 0;
  puVar2[2] = 0;
  *(undefined8 *)(lVar7 + lRam00000001eb4fac88) = 0;
  lVar4 = lRam00000001eb4fac90;
  uVar8 = func_0x000190108f90(uRam00000001e01917d0);
  func_0x000190109bc0(lVar5);
  func_0x00019008eb80(uVar8);
  uVar8 = func_0x000190108ff0();
  *(undefined8 *)(lVar7 + lVar4) = uVar8;
  *(undefined8 *)(lVar7 + lRam00000001eb4fac50) = 0x4014000000000000;
  *(undefined8 *)(lVar7 + lRam00000001eb4fac58) = 0xbc014ca;
  puVar2 = (undefined8 *)(lVar7 + lRam00000001eb4fac60);
  *puVar2 = g060;
  puVar2[1] = lVar5;
  func_0x000190109bc0(lVar5);
  dVar9 = 5.0;
  if ((uVar3 & 1) == 0) {
    dVar9 = (double)func_0x000190102880(0xffffffff);
  }
  *(bool *)(lVar7 + lRam00000001eb4fac68) = 5.0 <= dVar9;
  *pdVar1 = dVar9;
  *(undefined1 *)(pdVar1 + 1) = 0;
  lStack_80 = lVar7;
  uStack_78 = uVar6;
  uVar6 = func_0x000190108f40(&lStack_80,uRam00000001e075dcc8);
  func_0x000190109bb0(lVar5,2);
  lVar4 = (**(code **)(unaff_x20 + lRam00000001eb505a98))();
  if (lVar4 == 0) {
    lVar5 = lRam00000001e01e9ba8;
  }
  else {
    uVar8 = func_0x00018b229eac(0x1ed9c2160,&UNK_18b7fcd00);
    lVar5 = func_0x000190109620(uVar8,0x28,7);
    uVar8 = _UNK_18b7fccf0;
    *(undefined8 *)(lVar5 + 0x18) = _UNK_18b7fccf8;
    *(undefined8 *)(lVar5 + 0x10) = uVar8;
    *(long *)(lVar5 + 0x20) = lVar4;
  }
  f018(lVar5);
  uVar8 = *(undefined8 *)(unaff_x20 + lRam00000001eb505aa0);
  *(undefined8 *)(unaff_x20 + lRam00000001eb505aa0) = uVar6;
  uVar6 = func_0x000190108fc0(uVar6);
  func_0x000190108fb0(uVar8);
  auVar10 = func_0x000190109d90(unaff_x20 + lRam00000001eb505a90);
  lVar4 = auVar10._0_8_;
  if (lVar4 != 0) {
    func_0x000190002f90(lVar4,auVar10._8_8_,uVar6);
    func_0x000190108fb0(lVar4);
  }
  func_0x000190108fb0(uVar6);
  return;
}

