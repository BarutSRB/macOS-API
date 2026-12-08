
void f022(void)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  long lVar4;
  long unaff_x20;
  undefined1 auVar5 [16];
  undefined1 auStack_88 [24];
  undefined8 uStack_70;
  undefined8 uStack_68;
  undefined8 uStack_60;
  long lStack_58;
  undefined1 auStack_50 [24];
  undefined8 uStack_38;
  
  lVar4 = lRam00000001eb4fac78;
  uVar2 = 0;
  if (*(long *)(unaff_x20 + lRam00000001eb4fac78) != 0) {
    func_0x00019005dc90();
    uVar2 = *(undefined8 *)(unaff_x20 + lVar4);
  }
  *(undefined8 *)(unaff_x20 + lVar4) = 0;
  func_0x000190108fb0(uVar2);
  puVar1 = (undefined8 *)(unaff_x20 + lRam00000001eb4fac80);
  func_0x000190109680(puVar1,auStack_88,1,0);
  uStack_68 = puVar1[1];
  uStack_70 = *puVar1;
  lStack_58 = puVar1[3];
  uStack_60 = puVar1[2];
  puVar1[1] = 0;
  *puVar1 = 0;
  puVar1[3] = 0;
  puVar1[2] = 0;
  if (lStack_58 == 0) {
    func_0x00018b247140(&uStack_70);
  }
  else {
    func_0x00018b235058(&uStack_70,auStack_50);
    uVar2 = func_0x000190108f90(uRam00000001e078f7b0);
    uVar3 = func_0x00018b242820(auStack_50,uStack_38);
    auVar5 = func_0x0001900fdfd0(uVar3,uStack_38);
    func_0x00019006de50(uVar2,auVar5._8_8_,auVar5._0_8_);
    func_0x000190109cd0(auVar5._0_8_);
    func_0x00018b2350bc(auStack_50);
  }
  lVar4 = *(long *)(unaff_x20 + lRam00000001eb4fac88);
  *(undefined8 *)(unaff_x20 + lRam00000001eb4fac88) = 0;
  if (lVar4 != 0) {
    func_0x00018b2750c0();
    func_0x000190109ba0(lVar4);
  }
  return;
}

