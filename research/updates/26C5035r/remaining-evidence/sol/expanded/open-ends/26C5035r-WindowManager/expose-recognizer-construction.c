
/* WARNING: Removing unreachable block (ram,0x0001d30f8170) */
/* WARNING: Removing unreachable block (ram,0x0001d30f80ac) */

void expose_recognizer_construction(undefined8 *param_1)

{
  undefined4 uVar1;
  long lVar2;
  long lVar3;
  undefined8 uVar4;
  ulong uVar5;
  ulong uVar6;
  undefined8 uVar7;
  undefined *puVar8;
  long extraout_x8;
  long extraout_x8_00;
  long extraout_x8_01;
  long extraout_x8_02;
  long extraout_x8_03;
  long extraout_x16;
  long extraout_x16_00;
  undefined8 uVar9;
  undefined8 *unaff_x20;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined1 *puVar12;
  undefined1 auStack_120 [8];
  undefined8 uStack_118;
  undefined4 uStack_10c;
  undefined8 uStack_108;
  undefined8 uStack_100;
  undefined8 uStack_f8;
  ulong uStack_f0;
  undefined8 uStack_e8;
  undefined8 uStack_b0;
  undefined8 uStack_a8;
  undefined8 uStack_a0;
  undefined8 uStack_98;
  undefined8 uStack_90;
  undefined1 uStack_88;
  undefined7 uStack_87;
  undefined1 uStack_80;
  undefined8 uStack_7f;
  
  lVar2 = func_0x0001d8100b40(0);
  func_0x0001d30eca84();
  (*pcRam00000001e2111118)(*(undefined8 *)(extraout_x8 + 0x40));
  puVar12 = auStack_120 + -(extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  lVar3 = func_0x0001d30ebb40(0x1ed255c60,&UNK_1d3201e00);
  (*pcRam00000001e2111118)(*(long *)(*(long *)(lVar3 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  puVar10 = puVar12 + -extraout_x8_01;
  uVar4 = func_0x0001d30ebb40(0x1ed255c68,&UNK_1d32032d0);
  func_0x0001d30eca84();
  (*pcRam00000001e2111118)(*(long *)(extraout_x8_02 + 0x40) + 0xfU & 0xfffffffffffffff0);
  puVar11 = puVar10 + -extraout_x8_03;
  uVar9 = param_1[1];
  uStack_f8 = param_1[1];
  uStack_100 = *param_1;
  uVar1 = *(undefined4 *)(param_1 + 2);
  uStack_a8 = unaff_x20[1];
  uStack_b0 = *unaff_x20;
  uStack_98 = unaff_x20[3];
  uStack_a0 = unaff_x20[2];
  uStack_90 = unaff_x20[4];
  uStack_88 = (undefined1)unaff_x20[5];
  uStack_7f = *(undefined8 *)((long)unaff_x20 + 0x31);
  uStack_87 = (undefined7)*(undefined8 *)((long)unaff_x20 + 0x29);
  uStack_80 = (undefined1)((ulong)*(undefined8 *)((long)unaff_x20 + 0x29) >> 0x38);
  if ((char)uStack_a0 == '\0') {
    func_0x0001d30ebb40(0x1ed255c98,&UNK_1d32032f0);
    uStack_f0 = uStack_f0 & 0xffffffffffffff00;
    func_0x0001d30eca64();
    func_0x0001d30f9278(puVar11);
    uVar4 = uStack_100;
    func_0x0001d30ecbd0(&UNK_1e8330720);
    lVar2 = func_0x0001d80ea210();
    *(undefined8 *)(lVar2 + 0x18) = uStack_f8;
    *(undefined8 *)(lVar2 + 0x10) = uStack_100;
    *(undefined4 *)(lVar2 + 0x20) = uVar1;
    func_0x0001d30eca98();
    func_0x0001d30fad9c(&uStack_b0,&uStack_f0);
    puVar8 = &DAT_1d30fade4;
    puVar10 = puVar11;
  }
  else if ((char)uStack_a0 == '\x01') {
    func_0x0001d30ebb40(0x1ed255c70,&UNK_1d3201e10);
    uStack_f0 = CONCAT71(uStack_f0._1_7_,1);
    func_0x0001d30eca64();
    func_0x0001d30f9994(puVar12);
    uVar4 = uStack_100;
    func_0x0001d30ecbd0(&UNK_1e83306d0);
    func_0x0001d80ea210();
    lVar3 = func_0x0001d30ecbbc();
    *(undefined4 *)(lVar3 + 0x20) = uVar1;
    func_0x0001d30eca98();
    func_0x0001d30fad9c(&uStack_b0,&uStack_f0);
    puVar8 = &DAT_1d30fad8c;
    puVar10 = puVar12;
  }
  else {
    uStack_108 = func_0x0001d30ebb40(0x1ed255c78,&UNK_1d32032e0);
    uStack_f0._0_1_ = 2;
    uStack_10c = uVar1;
    func_0x0001d30eca64();
    func_0x0001d30f9994(puVar12);
    uStack_f0 = CONCAT71(uStack_f0._1_7_,2);
    func_0x0001d30eca64();
    func_0x0001d30f9278(puVar11);
    uStack_118 = func_0x0001d30fadfc(0x1ed255c80,uRam00000001e019ddb0,uRam00000001e019dda8);
    uVar5 = func_0x0001d30ec3c0(0x1ed255c88,&UNK_1d3201e20);
    uVar6 = func_0x0001d81008c0(0xff);
    uStack_e8 = func_0x0001d30fadfc(0x1ed255c90,uRam00000001e019dcb8,uRam00000001e019dcb0);
    uStack_f0 = uVar6;
    uStack_e8 = func_0x0001d80f7710(&uStack_f0,uRam00000001e019dba0,1);
    uStack_f0 = uVar5;
    uVar7 = func_0x0001d80f7710(&uStack_f0,uRam00000001e019dba8,1);
    func_0x0001d8100be0(puVar10,puVar12,puVar11,lVar2,uVar4,uStack_118,uVar7);
    (**(code **)(extraout_x16_00 + 8))(puVar11,uVar4);
    (**(code **)(extraout_x16 + 8))(puVar12,lVar2);
    uVar4 = uStack_100;
    func_0x0001d30ecbd0(&UNK_1e83306f8);
    func_0x0001d80ea210();
    lVar3 = func_0x0001d30ecbbc();
    *(undefined4 *)(lVar3 + 0x20) = uStack_10c;
    func_0x0001d30eca98();
    func_0x0001d30fad9c(&uStack_b0,&uStack_f0);
    puVar8 = &DAT_1d30fadd4;
  }
  func_0x0001d8100830(puVar10,uVar4,uVar9,puVar8,lVar2);
  return;
}

