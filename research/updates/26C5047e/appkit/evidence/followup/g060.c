
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void g060(char param_1)

{
  long lVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  long unaff_x20;
  undefined8 uVar6;
  undefined8 uVar7;
  double dVar8;
  undefined8 uStack_98;
  undefined8 uStack_90;
  undefined *puStack_88;
  undefined *puStack_80;
  undefined *puStack_78;
  long lStack_70;
  undefined1 auStack_68 [24];
  
  if (param_1 != '\0') {
    return;
  }
  func_0x000190109680(unaff_x20 + 0x10,auStack_68,0,0);
  lVar1 = func_0x000190109d90(unaff_x20 + 0x10);
  if (lVar1 != 0) {
    uVar6 = *(undefined8 *)(lVar1 + lRam00000001eb505aa8);
    lVar2 = func_0x000190109620(&UNK_1e28530a0,0x18,7);
    func_0x000190109d80(lVar2 + 0x10,lVar1);
    lStack_70 = func_0x000190109620(&UNK_1e28530c8,0x20,7);
    *(long *)(lStack_70 + 0x10) = lVar2;
    *(undefined8 *)(lStack_70 + 0x18) = uVar6;
    puStack_78 = &DAT_18b60742c;
    uStack_98 = uRam00000001e01eb5a8;
    uStack_90 = _UNK_18b7fcce0;
    puStack_88 = &DAT_18b32278c;
    puStack_80 = &_block_descriptor;
    uVar3 = func_0x0001901070d0(&uStack_98);
    lVar2 = lStack_70;
    func_0x000190108fc0(uVar6);
    uVar6 = func_0x000190108fc0();
    func_0x000190109ba0(lVar2);
    uVar7 = *puRam00000001e01841c0;
    dVar8 = (double)func_0x0001900feeb0();
    uStack_98 = uRam00000001e01eb5a8;
    uStack_90 = _UNK_18b825100;
    puStack_88 = &____NSMainRunLoopPerformBlockInModesAfterDelay_block_invoke;
    puStack_80 = &___block_descriptor_40_e8_32bs_e27_v16__0____CFRunLoopTimer__8l;
    puStack_78 = (undefined *)uVar3;
    uVar4 = func_0x0001900ff810(dVar8 + 5.0,0,0,0,0,&uStack_98);
    uVar5 = func_0x0001900ff720();
    func_0x0001900ff6e0(uVar5,uVar4,uVar7);
    func_0x0001900f4380(uVar4);
    func_0x000190107100(uVar3);
    func_0x000190108fb0(lVar1);
    func_0x000190108fb0(uVar6);
  }
  func_0x000190109680(unaff_x20 + 0x10,&uStack_98,0,0);
  lVar1 = func_0x000190109d90(unaff_x20 + 0x10);
  if (lVar1 != 0) {
    func_0x00018b6061b4();
    func_0x000190108fb0(lVar1);
  }
  return;
}

