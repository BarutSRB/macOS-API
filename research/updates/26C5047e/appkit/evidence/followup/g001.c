
/* WARNING: Removing unreachable block (ram,0x00018b2723c4) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long g001(undefined8 param_1,undefined8 param_2)

{
  undefined1 uVar1;
  int iVar2;
  long lVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  long lVar7;
  undefined4 *puVar8;
  undefined8 *puVar9;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  undefined8 extraout_x1_02;
  long lVar10;
  long extraout_x8;
  long unaff_x20;
  undefined1 *puVar11;
  undefined1 auVar12 [16];
  undefined1 auStack_80 [8];
  undefined8 uStack_78;
  
  func_0x000190109a20();
  lVar3 = func_0x0001900f9580(0);
  lVar10 = *(long *)(lVar3 + -8);
  (*pcRam00000001e212bf60)(*(undefined8 *)(lVar10 + 0x40));
  puVar11 = auStack_80 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0);
  uVar4 = func_0x000190109d80(unaff_x20 + lRam00000001eb4faba8,0);
  *(undefined1 *)(unaff_x20 + lRam00000001eb4fabb0) = 0;
  func_0x000190109d60(uVar4,param_1);
  *(undefined8 *)(unaff_x20 + lRam00000001eb4faba0) = param_2;
  uVar4 = func_0x000190108fc0(param_2);
  uVar5 = func_0x000190108f40(0,0,0,0,auStack_80 + 0x10,0x1f590f528,0,2,0);
  uVar6 = func_0x000190108f90(uRam00000001e078f518);
  lVar7 = func_0x000190108fc0(uVar5);
  func_0x000190047d20(uVar6);
  auVar12 = func_0x000190108ff0();
  func_0x000190074510(lVar7,auVar12._8_8_,auVar12._0_8_);
  func_0x000190108fb0(auVar12._0_8_);
  func_0x0001900791e0(lVar7,extraout_x1,0);
  func_0x000190072d00(lVar7,extraout_x1_00,1);
  func_0x000190108fb0(lVar7);
  func_0x000190075c70(lVar7,extraout_x1_01,*(undefined8 *)(lVar7 + lRam00000001eb4faba0));
  func_0x000190030990(lVar7,extraout_x1_02,1);
  if (lRam00000001eb501508 != -1) {
    func_0x000190109b70(0x1eb501508,&DAT_18b474220);
  }
  uVar5 = func_0x00018b23ecf8(lVar3,0x1eb501510);
  (**(code **)(lVar10 + 0x10))(puVar11,uVar5,lVar3);
  uVar5 = func_0x000190108fc0(param_1);
  uVar6 = func_0x0001900f9560();
  uVar1 = func_0x0001900fd0f0();
  iVar2 = func_0x0001900f60d0(uVar6,uVar1);
  if (iVar2 == 0) {
    (**(code **)(lVar10 + 8))(puVar11,lVar3);
    func_0x000190108fb0(uVar5);
    func_0x000190108fb0(uVar5);
    func_0x000190108fb0(uVar4);
    func_0x000190108fb0(uVar6);
  }
  else {
    puVar8 = (undefined4 *)func_0x000190109c10(0xc,0xffffffffffffffff);
    puVar9 = (undefined8 *)func_0x000190109c10(8,0xffffffffffffffff);
    *puVar8 = (int)_UNK_18b825108;
    *(undefined8 *)(puVar8 + 1) = uVar5;
    *puVar9 = param_1;
    uStack_78 = uVar4;
    func_0x0001900f5b80(&MACH_HEADER,uVar6,uVar1,"Using a new custom item window to host %@.",puVar8
                        ,0xc);
    func_0x00018b22a1b8(puVar9,0x1eb4ea960,&UNK_18b7feb70);
    func_0x000190109c20(puVar9,0xffffffffffffffff,0xffffffffffffffff);
    func_0x000190109c20(puVar8,0xffffffffffffffff,0xffffffffffffffff);
    func_0x000190108fb0(uVar5);
    func_0x000190108fb0(uStack_78);
    func_0x000190108fb0(uVar6);
    (**(code **)(lVar10 + 8))(puVar11,lVar3);
  }
  return lVar7;
}

