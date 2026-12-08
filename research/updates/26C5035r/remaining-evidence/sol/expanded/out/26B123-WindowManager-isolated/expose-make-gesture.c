
/* WARNING: Removing unreachable block (ram,0x0001d2a0793c) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 expose_make_gesture(undefined8 *param_1)

{
  undefined4 uVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long lVar5;
  long extraout_x8;
  long extraout_x8_00;
  long extraout_x16;
  undefined8 *unaff_x20;
  ulong uVar6;
  long lVar7;
  undefined8 uVar8;
  ulong uVar9;
  code *pcVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  undefined1 auVar13 [16];
  undefined1 uStack_d0;
  undefined7 uStack_cf;
  undefined1 uStack_c8;
  undefined7 uStack_c7;
  undefined1 uStack_c0;
  undefined8 uStack_bf;
  undefined8 uStack_b7;
  undefined8 uStack_af;
  undefined8 uStack_90;
  undefined8 uStack_88;
  ulong uStack_80;
  undefined8 uStack_78;
  undefined8 uStack_70;
  undefined1 uStack_68;
  undefined7 uStack_67;
  undefined1 uStack_60;
  undefined8 uStack_5f;
  
  lVar2 = func_0x0001d811df90(0);
  (*pcRam00000001e2125200)(*(undefined8 *)(*(long *)(lVar2 + -8) + 0x40));
  uVar1 = *(undefined4 *)(param_1 + 2);
  uStack_88 = unaff_x20[1];
  uStack_90 = *unaff_x20;
  uStack_78 = unaff_x20[3];
  uStack_80 = unaff_x20[2];
  uStack_70 = unaff_x20[4];
  uStack_68 = (undefined1)unaff_x20[5];
  uStack_5f = *(undefined8 *)((long)unaff_x20 + 0x31);
  uStack_67 = (undefined7)*(undefined8 *)((long)unaff_x20 + 0x29);
  uStack_60 = (undefined1)((ulong)*(undefined8 *)((long)unaff_x20 + 0x29) >> 0x38);
  func_0x0001d29fb904(0x1ed1821f0,&UNK_1d2b16750);
  uVar6 = uStack_80 & 0xff;
  uStack_d0 = (undefined1)uStack_80;
  uStack_c7 = (undefined7)*(undefined8 *)((long)unaff_x20 + 0x19);
  uStack_c0 = (undefined1)((ulong)*(undefined8 *)((long)unaff_x20 + 0x19) >> 0x38);
  uStack_cf = (undefined7)*(undefined8 *)((long)unaff_x20 + 0x11);
  uStack_c8 = (undefined1)((ulong)*(undefined8 *)((long)unaff_x20 + 0x11) >> 0x38);
  uStack_b7 = *(undefined8 *)((long)unaff_x20 + 0x29);
  uStack_bf = *(undefined8 *)((long)unaff_x20 + 0x21);
  uStack_af = *(undefined8 *)((long)unaff_x20 + 0x31);
  func_0x0001d2a087e0(&uStack_d0 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0),&uStack_d0);
  lVar2 = func_0x0001d810a2f0(&UNK_1e827e4d8,0x61,7);
  uVar8 = param_1[1];
  uVar4 = *param_1;
  *(undefined8 *)(lVar2 + 0x18) = param_1[1];
  *(undefined8 *)(lVar2 + 0x10) = uVar4;
  *(undefined4 *)(lVar2 + 0x20) = uVar1;
  uVar3 = *unaff_x20;
  uVar12 = unaff_x20[3];
  uVar11 = unaff_x20[2];
  *(undefined8 *)(lVar2 + 0x30) = unaff_x20[1];
  *(undefined8 *)(lVar2 + 0x28) = uVar3;
  *(undefined8 *)(lVar2 + 0x40) = uVar12;
  *(undefined8 *)(lVar2 + 0x38) = uVar11;
  uVar3 = unaff_x20[4];
  *(undefined8 *)(lVar2 + 0x50) = unaff_x20[5];
  *(undefined8 *)(lVar2 + 0x48) = uVar3;
  uVar3 = *(undefined8 *)((long)unaff_x20 + 0x29);
  *(undefined8 *)(lVar2 + 0x59) = *(undefined8 *)((long)unaff_x20 + 0x31);
  *(undefined8 *)(lVar2 + 0x51) = uVar3;
  func_0x0001d8113770(uVar4,2);
  func_0x0001d2a0919c(&uStack_90,&uStack_d0);
  uVar3 = func_0x0001d811dcc0(&uStack_d0 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0),uVar4,uVar8,
                              &DAT_1d2a0918c,lVar2);
  auVar13 = func_0x0001d811d970(0xd00000000000002b,0x80000001d2b2b960);
  uStack_d0 = 0;
  uStack_cf = 0;
  uStack_c8 = 0;
  uStack_c7 = 0xe0000000000000;
  func_0x0001d2a06a78(uVar6);
  uVar8 = CONCAT71(uStack_cf,uStack_d0);
  uVar4 = CONCAT71(uStack_c7,uStack_c8);
  uStack_d0 = auVar13[0];
  uStack_cf = auVar13._1_7_;
  uStack_c8 = auVar13[8];
  uStack_c7 = auVar13._9_7_;
  func_0x0001d810a370(auVar13._8_8_);
  func_0x0001d8109450(0x2e,0xe100000000000000);
  func_0x0001d8109450(uVar8,uVar4);
  uVar8 = func_0x0001d811d970(CONCAT71(uStack_cf,uStack_d0),CONCAT71(uStack_c7,uStack_c8));
  func_0x0001d810a350(auVar13._8_8_);
  func_0x0001d810a350(uVar4);
  func_0x0001d2a098cc(uVar8);
  func_0x0001d811de30();
  uVar8 = func_0x0001d811e0f0();
  func_0x0001d811de10();
  func_0x0001d810a350(uVar8);
  uVar8 = func_0x0001d29fb904(0x1ed1821f8,&UNK_1d2b14820);
  uVar4 = func_0x0001d811d9b0(0);
  func_0x0001d29fc6bc();
  lVar7 = *(long *)(extraout_x8_00 + 0x48);
  uVar6 = (ulong)*(byte *)(extraout_x16 + 0x50);
  uVar9 = uVar6 + 0x20 & (uVar6 ^ 0xffffffffffffffff);
  lVar5 = func_0x0001d810a2f0(uVar8,uVar9 + lVar7 * 3,uVar6 | 7);
  uVar8 = _UNK_1d2b147f0;
  *(undefined8 *)(lVar5 + 0x18) = _UNK_1d2b147f8;
  *(undefined8 *)(lVar5 + 0x10) = uVar8;
  lVar2 = lVar5 + uVar9;
  if (lRam00000001ed1831a0 != -1) {
    func_0x0001d810a670(0x1ed1831a0,&DAT_1d2a550fc);
  }
  uVar8 = func_0x0001d29fba6c(uVar4,0x1ed1831a8);
  pcVar10 = *(code **)(extraout_x16 + 0x10);
  (*pcVar10)(lVar2,uVar8,uVar4);
  if (lRam00000001ed183180 != -1) {
    func_0x0001d810a670(0x1ed183180,&DAT_1d2a55048);
  }
  uVar8 = func_0x0001d29fba6c(uVar4,0x1ed183188);
  (*pcVar10)(lVar2 + lVar7,uVar8,uVar4);
  func_0x0001d811d980(lVar2 + lVar7 * 2);
  func_0x0001d2af2684(lVar5);
  func_0x0001d810a6c0(lVar5);
  func_0x0001d29fb800();
  return uVar3;
}

