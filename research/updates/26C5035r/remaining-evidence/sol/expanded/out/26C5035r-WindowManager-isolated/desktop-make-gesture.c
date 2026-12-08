
/* WARNING: Removing unreachable block (ram,0x0001d3105d34) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 desktop_make_gesture(undefined8 *param_1)

{
  long lVar1;
  char cVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long lVar5;
  undefined8 uVar6;
  long extraout_x8;
  ulong uVar7;
  long extraout_x16;
  undefined8 *unaff_x20;
  long lVar8;
  ulong uVar9;
  code *pcVar10;
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  undefined8 uStack_a0;
  undefined8 uStack_98;
  undefined4 uStack_90;
  undefined1 auStack_80 [16];
  undefined1 uStack_70;
  char cStack_6f;
  undefined8 uStack_68;
  undefined8 uStack_60;
  undefined1 uStack_58;
  
  uStack_90 = *(undefined4 *)(param_1 + 2);
  uStack_70 = *(undefined1 *)(unaff_x20 + 2);
  cVar2 = *(char *)((long)unaff_x20 + 0x11);
  uStack_58 = *(undefined1 *)(unaff_x20 + 5);
  auStack_80._8_8_ = unaff_x20[1];
  auStack_80._0_8_ = *unaff_x20;
  uStack_60 = unaff_x20[4];
  uStack_68 = unaff_x20[3];
  uStack_98 = param_1[1];
  uStack_a0 = *param_1;
  cStack_6f = cVar2;
  uVar3 = func_0x0001d3105e78(&uStack_a0);
  auVar11 = func_0x0001d81004a0(0xd000000000000030,0x80000001d3218dc0);
  auStack_80._0_8_ = 0;
  auStack_80._8_8_ = 0xe000000000000000;
  uVar6 = 0x74697865;
  if (cVar2 != '\x01') {
    uVar6 = 0x7265746e65;
  }
  uVar4 = 0xe400000000000000;
  if (cVar2 != '\x01') {
    uVar4 = 0xe500000000000000;
  }
  func_0x0001d80eb580(uVar6,uVar4);
  func_0x0001d80ea220(uVar4);
  uVar4 = auStack_80._8_8_;
  uVar6 = auStack_80._0_8_;
  auStack_80 = auVar11;
  func_0x0001d80ea230(auVar11._8_8_);
  func_0x0001d80eb580(0x2e,0xe100000000000000);
  func_0x0001d80eb580(uVar6,uVar4);
  auVar12 = func_0x0001d81004a0(auStack_80._0_8_,auStack_80._8_8_);
  func_0x0001d80ea220(auVar11._8_8_);
  func_0x0001d80ea220(uVar4);
  func_0x0001d81009c0(auVar12._0_8_,auVar12._8_8_);
  uVar6 = func_0x0001d8100cb0();
  func_0x0001d81009a0();
  func_0x0001d80ea220(uVar6);
  uVar6 = func_0x0001d30ebb40(0x1ed255bd0,&UNK_1d3202200);
  uVar4 = func_0x0001d81004e0(0);
  func_0x0001d30eca84();
  lVar8 = *(long *)(extraout_x8 + 0x48);
  uVar7 = (ulong)*(byte *)(extraout_x16 + 0x50);
  uVar9 = uVar7 + 0x20 & (uVar7 ^ 0xffffffffffffffff);
  lVar5 = func_0x0001d80ea210(uVar6,uVar9 + lVar8 * 3,uVar7 | 7);
  uVar6 = _UNK_1d3201970;
  *(undefined8 *)(lVar5 + 0x18) = _UNK_1d3201978;
  *(undefined8 *)(lVar5 + 0x10) = uVar6;
  lVar1 = lVar5 + uVar9;
  if (lRam00000001ed256c70 != -1) {
    func_0x0001d80ea300(0x1ed256c70,&DAT_1d314dc60);
  }
  uVar6 = func_0x0001d30ebc20(uVar4,0x1ed256c78);
  pcVar10 = *(code **)(extraout_x16 + 0x10);
  (*pcVar10)(lVar1,uVar6,uVar4);
  if (lRam00000001ed256c50 != -1) {
    func_0x0001d80ea300(0x1ed256c50,&DAT_1d314dbac);
  }
  uVar6 = func_0x0001d30ebc20(uVar4,0x1ed256c58);
  (*pcVar10)(lVar1 + lVar8,uVar6,uVar4);
  func_0x0001d81004b0(lVar1 + lVar8 * 2);
  func_0x0001d31ead78(lVar5);
  func_0x0001d80ec2d0(lVar5);
  func_0x0001d30efdb8();
  return uVar3;
}

