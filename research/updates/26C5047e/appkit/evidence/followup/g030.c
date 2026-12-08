
void g030(long param_1)

{
  undefined8 *puVar1;
  code *pcVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long lVar5;
  long unaff_x20;
  ulong unaff_x30;
  undefined1 auVar6 [16];
  undefined1 auStack_88 [24];
  undefined8 uStack_70;
  undefined8 uStack_68;
  undefined8 uStack_60;
  long lStack_58;
  long lStack_50;
  undefined1 auStack_48 [16];
  undefined8 uStack_38;
  
  lVar5 = lRam00000001eb4fac78;
  if (param_1 == 0) {
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18b2748b8);
      (*pcVar2)();
    }
    uVar3 = 0;
    if (*(long *)(unaff_x20 + lRam00000001eb4fac78) != 0) {
      func_0x00019005dc90();
      uVar3 = *(undefined8 *)(unaff_x20 + lVar5);
    }
    *(undefined8 *)(unaff_x20 + lVar5) = 0;
    func_0x000190108fb0(uVar3);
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
      func_0x00018b235058(&uStack_70,&lStack_50);
      uVar3 = func_0x000190108f90(uRam00000001e078f7b0);
      uVar4 = func_0x00018b242820(&lStack_50,uStack_38);
      auVar6 = func_0x0001900fdfd0(uVar4,uStack_38);
      func_0x00019006de50(uVar3,auVar6._8_8_,auVar6._0_8_);
      func_0x000190109cd0(auVar6._0_8_);
      func_0x00018b2350bc(&lStack_50);
    }
    lVar5 = *(long *)(unaff_x20 + lRam00000001eb4fac88);
    *(undefined8 *)(unaff_x20 + lRam00000001eb4fac88) = 0;
    if (lVar5 != 0) {
      func_0x00018b2750c0();
      func_0x000190109ba0(lVar5);
    }
    return;
  }
  lVar5 = unaff_x20 + lRam00000001eb4fac80;
  func_0x000190109680(lVar5,auStack_48,0,0);
  func_0x00018b2748f4(lVar5,&uStack_68);
  func_0x00018b247140(&uStack_68);
  lVar5 = *(long *)(unaff_x20 + lRam00000001eb4fac88);
  if (lStack_50 == 0) {
    if (lVar5 == 0) {
      f021();
      return;
    }
  }
  else if (lVar5 == 0) {
    return;
  }
  func_0x000190109bc0(lVar5);
  func_0x00018b274ad8();
  func_0x000190109ba0(lVar5);
  return;
}

