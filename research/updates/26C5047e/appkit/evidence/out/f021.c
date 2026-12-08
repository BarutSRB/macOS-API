
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void f021(void)

{
  double *pdVar1;
  char cVar2;
  undefined8 uVar3;
  long lVar4;
  undefined8 uVar5;
  long lVar6;
  undefined8 extraout_x1;
  long unaff_x20;
  long lVar7;
  double dVar8;
  double dVar9;
  undefined1 auStack_88 [24];
  undefined8 uStack_70;
  undefined8 uStack_68;
  undefined *puStack_60;
  undefined *puStack_58;
  undefined *puStack_50;
  long lStack_48;
  
  func_0x00018b273ec4();
  if ((*(byte *)(unaff_x20 + lRam00000001eb4fac68) & 1) == 0) {
    pdVar1 = (double *)(unaff_x20 + lRam00000001eb4fac70);
    dVar8 = *pdVar1;
    cVar2 = *(char *)(pdVar1 + 1);
    *pdVar1 = 0.0;
    *(undefined1 *)(pdVar1 + 1) = 1;
    dVar9 = 5.0;
    if (cVar2 != '\x01') {
      dVar9 = 5.0 - dVar8;
    }
    f014(dVar9);
  }
  lVar7 = *(long *)(unaff_x20 + lRam00000001eb4fac58);
  if (lVar7 != 0) {
    uVar3 = func_0x000190108f90(uRam00000001e078f7b0);
    lVar4 = func_0x000190109620(&UNK_1e2838538,0x18,7);
    func_0x000190109d80(lVar4 + 0x10);
    puStack_50 = &DAT_18b274994;
    uStack_70 = uRam00000001e01eb5a8;
    uStack_68 = _UNK_18b7fcce0;
    puStack_60 = &DAT_18b5375a4;
    puStack_58 = &_block_descriptor;
    lStack_48 = lVar4;
    uVar5 = func_0x0001901070d0(&uStack_70);
    func_0x000190109ba0(lStack_48);
    func_0x000190040c70(uVar3,extraout_x1,lVar7,uVar5);
    lVar7 = func_0x000190108ff0();
    func_0x000190107100(uVar5);
    if (lVar7 == 0) {
      uStack_68 = 0;
      uStack_70 = 0;
      puStack_58 = (undefined *)0x0;
      puStack_60 = (undefined *)0x0;
    }
    else {
      func_0x0001900fd5a0(&uStack_70,lVar7);
      func_0x000190109cd0(lVar7);
    }
    lVar7 = unaff_x20 + lRam00000001eb4fac80;
    func_0x000190109680(lVar7,auStack_88,0x21,0);
    func_0x00018b2749e0(&uStack_70,lVar7);
    func_0x0001901098d0(auStack_88);
  }
  lVar7 = func_0x000190109620(&UNK_1e2838538,0x18,7);
  func_0x000190109d80(lVar7 + 0x10);
  lVar4 = func_0x000190109620(&UNK_1e2838538,0x18,7);
  func_0x000190109d80(lVar4 + 0x10);
  uVar3 = func_0x00018b275308(0);
  lVar6 = func_0x000190109620(uVar3,0x39,7);
  uVar3 = func_0x000190108f90(uRam00000001e0191870);
  func_0x000190109bc0(lVar7);
  func_0x000190109bc0(lVar4);
  func_0x00019008eba0(uVar3);
  uVar3 = func_0x000190108ff0();
  *(long *)(lVar6 + 0x28) = lVar4;
  *(undefined8 *)(lVar6 + 0x30) = uVar3;
  *(undefined1 *)(lVar6 + 0x38) = 0;
  *(undefined **)(lVar6 + 0x10) = &DAT_18b274a48;
  *(long *)(lVar6 + 0x18) = lVar7;
  *(undefined **)(lVar6 + 0x20) = &DAT_18b274a50;
  func_0x00018b274ad8();
  func_0x000190109ba0(lVar7);
  func_0x000190109ba0(lVar4);
  uVar3 = *(undefined8 *)(unaff_x20 + lRam00000001eb4fac88);
  *(long *)(unaff_x20 + lRam00000001eb4fac88) = lVar6;
  func_0x000190109ba0(uVar3);
  return;
}

