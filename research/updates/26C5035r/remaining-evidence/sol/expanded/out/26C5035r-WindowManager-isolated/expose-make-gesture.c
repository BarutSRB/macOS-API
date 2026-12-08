
/* WARNING: Removing unreachable block (ram,0x0001d30f7f18) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 expose_make_gesture(undefined8 *param_1)

{
  long lVar1;
  undefined1 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  long lVar6;
  long extraout_x8;
  ulong uVar7;
  long extraout_x16;
  undefined8 *unaff_x20;
  long lVar8;
  ulong uVar9;
  code *pcVar10;
  undefined1 auVar11 [16];
  undefined8 uStack_b0;
  undefined8 uStack_a8;
  undefined4 uStack_a0;
  undefined1 auStack_90 [16];
  undefined1 uStack_80;
  undefined1 uStack_7f;
  undefined8 uStack_7e;
  undefined8 uStack_76;
  undefined8 uStack_6e;
  undefined7 uStack_66;
  undefined1 uStack_5f;
  undefined7 uStack_5e;
  
  uStack_a0 = *(undefined4 *)(param_1 + 2);
  auStack_90._8_8_ = unaff_x20[1];
  auStack_90._0_8_ = *unaff_x20;
  uStack_80 = *(undefined1 *)(unaff_x20 + 2);
  uStack_76 = *(undefined8 *)((long)unaff_x20 + 0x1a);
  uStack_7e = *(undefined8 *)((long)unaff_x20 + 0x12);
  uStack_6e = *(undefined8 *)((long)unaff_x20 + 0x22);
  uStack_66 = (undefined7)*(undefined8 *)((long)unaff_x20 + 0x2a);
  uStack_5f = (undefined1)*(undefined8 *)((long)unaff_x20 + 0x31);
  uStack_5e = (undefined7)((ulong)*(undefined8 *)((long)unaff_x20 + 0x31) >> 8);
  uVar2 = *(undefined1 *)((long)unaff_x20 + 0x11);
  uStack_a8 = param_1[1];
  uStack_b0 = *param_1;
  uStack_7f = uVar2;
  uVar3 = func_0x0001d30f805c(&uStack_b0);
  auVar11 = func_0x0001d81004a0(0xd00000000000002b,0x80000001d3218bd0);
  auStack_90._0_8_ = 0;
  auStack_90._8_8_ = 0xe000000000000000;
  func_0x0001d30f709c(uVar2);
  uVar5 = auStack_90._8_8_;
  uVar4 = auStack_90._0_8_;
  auStack_90 = auVar11;
  func_0x0001d80ea230(auVar11._8_8_);
  func_0x0001d80eb580(0x2e,0xe100000000000000);
  func_0x0001d80eb580(uVar4,uVar5);
  uVar4 = func_0x0001d81004a0(auStack_90._0_8_,auStack_90._8_8_);
  func_0x0001d80ea220(auVar11._8_8_);
  func_0x0001d80ea220(uVar5);
  func_0x0001d30fb080(uVar4);
  func_0x0001d81009c0();
  uVar4 = func_0x0001d8100cb0();
  func_0x0001d81009a0();
  func_0x0001d80ea220(uVar4);
  uVar4 = func_0x0001d30ebb40(0x1ed255bd0,&UNK_1d3202200);
  uVar5 = func_0x0001d81004e0(0);
  func_0x0001d30eca84();
  lVar8 = *(long *)(extraout_x8 + 0x48);
  uVar7 = (ulong)*(byte *)(extraout_x16 + 0x50);
  uVar9 = uVar7 + 0x20 & (uVar7 ^ 0xffffffffffffffff);
  lVar6 = func_0x0001d80ea210(uVar4,uVar9 + lVar8 * 3,uVar7 | 7);
  uVar4 = _UNK_1d3201970;
  *(undefined8 *)(lVar6 + 0x18) = _UNK_1d3201978;
  *(undefined8 *)(lVar6 + 0x10) = uVar4;
  lVar1 = lVar6 + uVar9;
  if (lRam00000001ed256c70 != -1) {
    func_0x0001d80ea300(0x1ed256c70,&DAT_1d314dc60);
  }
  uVar4 = func_0x0001d30ebc20(uVar5,0x1ed256c78);
  pcVar10 = *(code **)(extraout_x16 + 0x10);
  (*pcVar10)(lVar1,uVar4,uVar5);
  if (lRam00000001ed256c50 != -1) {
    func_0x0001d80ea300(0x1ed256c50,&DAT_1d314dbac);
  }
  uVar4 = func_0x0001d30ebc20(uVar5,0x1ed256c58);
  (*pcVar10)(lVar1 + lVar8,uVar4,uVar5);
  func_0x0001d81004b0(lVar1 + lVar8 * 2);
  func_0x0001d31ead78(lVar6);
  func_0x0001d80ec2d0(lVar6);
  func_0x0001d30efdb8();
  return uVar3;
}

