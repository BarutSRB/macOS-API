
/* WARNING: Removing unreachable block (ram,0x0001d2a121a8) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 desktop_make_gesture(undefined8 *param_1)

{
  undefined4 uVar1;
  char cVar2;
  long lVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  long lVar6;
  long extraout_x8;
  long extraout_x8_00;
  ulong uVar7;
  long extraout_x16;
  undefined8 *unaff_x20;
  undefined8 uVar8;
  long lVar9;
  ulong uVar10;
  code *pcVar11;
  undefined8 uVar12;
  undefined8 uVar13;
  undefined1 auVar14 [16];
  undefined1 auVar15 [16];
  char cStack_b0;
  undefined7 uStack_af;
  undefined1 uStack_a8;
  undefined7 uStack_a7;
  undefined1 uStack_a0;
  undefined8 uStack_9f;
  undefined8 uStack_80;
  undefined8 uStack_78;
  undefined8 uStack_70;
  undefined1 uStack_68;
  undefined7 uStack_67;
  undefined1 uStack_60;
  undefined8 uStack_5f;
  
  lVar3 = func_0x0001d811df90(0);
  (*pcRam00000001e2125200)(*(undefined8 *)(*(long *)(lVar3 + -8) + 0x40));
  uVar1 = *(undefined4 *)(param_1 + 2);
  uStack_78 = unaff_x20[1];
  uStack_80 = *unaff_x20;
  uStack_70 = unaff_x20[2];
  uStack_68 = (undefined1)unaff_x20[3];
  uStack_5f = *(undefined8 *)((long)unaff_x20 + 0x21);
  uStack_67 = (undefined7)*(undefined8 *)((long)unaff_x20 + 0x19);
  uStack_60 = (undefined1)((ulong)*(undefined8 *)((long)unaff_x20 + 0x19) >> 0x38);
  func_0x0001d29fb904(0x1ed1821f0,&UNK_1d2b16750);
  cVar2 = (char)uStack_70;
  cStack_b0 = (char)uStack_70;
  uStack_a7 = (undefined7)*(undefined8 *)((long)unaff_x20 + 0x19);
  uStack_a0 = (undefined1)((ulong)*(undefined8 *)((long)unaff_x20 + 0x19) >> 0x38);
  uStack_af = (undefined7)*(undefined8 *)((long)unaff_x20 + 0x11);
  uStack_a8 = (undefined1)((ulong)*(undefined8 *)((long)unaff_x20 + 0x11) >> 0x38);
  uStack_9f = *(undefined8 *)((long)unaff_x20 + 0x21);
  func_0x0001d2a12e2c(&cStack_b0 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0),&cStack_b0);
  lVar3 = func_0x0001d810a2f0(&UNK_1e827f608,0x51,7);
  uVar8 = param_1[1];
  uVar4 = *param_1;
  *(undefined8 *)(lVar3 + 0x18) = param_1[1];
  *(undefined8 *)(lVar3 + 0x10) = uVar4;
  *(undefined4 *)(lVar3 + 0x20) = uVar1;
  uVar5 = *unaff_x20;
  uVar13 = unaff_x20[3];
  uVar12 = unaff_x20[2];
  *(undefined8 *)(lVar3 + 0x30) = unaff_x20[1];
  *(undefined8 *)(lVar3 + 0x28) = uVar5;
  *(undefined8 *)(lVar3 + 0x40) = uVar13;
  *(undefined8 *)(lVar3 + 0x38) = uVar12;
  uVar5 = *(undefined8 *)((long)unaff_x20 + 0x19);
  *(undefined8 *)(lVar3 + 0x49) = *(undefined8 *)((long)unaff_x20 + 0x21);
  *(undefined8 *)(lVar3 + 0x41) = uVar5;
  func_0x0001d8113770(uVar4,2);
  func_0x0001d2a136fc(&uStack_80,&cStack_b0);
  uVar4 = func_0x0001d811dcc0(&cStack_b0 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0),uVar4,uVar8,
                              &DAT_1d2a136ec,lVar3);
  auVar14 = func_0x0001d811d970(0xd000000000000030,0x80000001d2b2bad0);
  cStack_b0 = '\0';
  uStack_af = 0;
  uStack_a8 = 0;
  uStack_a7 = 0xe0000000000000;
  uVar8 = 0x74697865;
  if (cVar2 != '\x01') {
    uVar8 = 0x7265746e65;
  }
  uVar5 = 0xe400000000000000;
  if (cVar2 != '\x01') {
    uVar5 = 0xe500000000000000;
  }
  func_0x0001d8109450(uVar8,uVar5);
  func_0x0001d810a350(uVar5);
  uVar8 = CONCAT71(uStack_af,cStack_b0);
  uVar5 = CONCAT71(uStack_a7,uStack_a8);
  cStack_b0 = auVar14[0];
  uStack_af = auVar14._1_7_;
  uStack_a8 = auVar14[8];
  uStack_a7 = auVar14._9_7_;
  func_0x0001d810a370(auVar14._8_8_);
  func_0x0001d8109450(0x2e,0xe100000000000000);
  func_0x0001d8109450(uVar8,uVar5);
  auVar15 = func_0x0001d811d970(CONCAT71(uStack_af,cStack_b0),CONCAT71(uStack_a7,uStack_a8));
  func_0x0001d810a350(auVar14._8_8_);
  func_0x0001d810a350(uVar5);
  func_0x0001d811de30(auVar15._0_8_,auVar15._8_8_);
  uVar8 = func_0x0001d811e0f0();
  func_0x0001d811de10();
  func_0x0001d810a350(uVar8);
  uVar8 = func_0x0001d29fb904(0x1ed1821f8,&UNK_1d2b14820);
  uVar5 = func_0x0001d811d9b0(0);
  func_0x0001d29fc6bc();
  lVar9 = *(long *)(extraout_x8_00 + 0x48);
  uVar7 = (ulong)*(byte *)(extraout_x16 + 0x50);
  uVar10 = uVar7 + 0x20 & (uVar7 ^ 0xffffffffffffffff);
  lVar6 = func_0x0001d810a2f0(uVar8,uVar10 + lVar9 * 3,uVar7 | 7);
  uVar8 = _UNK_1d2b147f0;
  *(undefined8 *)(lVar6 + 0x18) = _UNK_1d2b147f8;
  *(undefined8 *)(lVar6 + 0x10) = uVar8;
  lVar3 = lVar6 + uVar10;
  if (lRam00000001ed1831a0 != -1) {
    func_0x0001d810a670(0x1ed1831a0,&DAT_1d2a550fc);
  }
  uVar8 = func_0x0001d29fba6c(uVar5,0x1ed1831a8);
  pcVar11 = *(code **)(extraout_x16 + 0x10);
  (*pcVar11)(lVar3,uVar8,uVar5);
  if (lRam00000001ed183180 != -1) {
    func_0x0001d810a670(0x1ed183180,&DAT_1d2a55048);
  }
  uVar8 = func_0x0001d29fba6c(uVar5,0x1ed183188);
  (*pcVar11)(lVar3 + lVar9,uVar8,uVar5);
  func_0x0001d811d980(lVar3 + lVar9 * 2);
  func_0x0001d2af2684(lVar6);
  func_0x0001d810a6c0(lVar6);
  func_0x0001d29fb800();
  return uVar4;
}

