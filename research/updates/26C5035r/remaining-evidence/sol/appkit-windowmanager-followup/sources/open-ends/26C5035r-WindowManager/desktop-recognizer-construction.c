
/* WARNING: Removing unreachable block (ram,0x0001d3105f8c) */
/* WARNING: Removing unreachable block (ram,0x0001d3105ec8) */

void desktop_recognizer_construction(undefined8 *param_1)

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
  undefined1 auStack_f0 [8];
  undefined8 uStack_e8;
  undefined4 uStack_dc;
  undefined8 uStack_d8;
  undefined8 uStack_d0;
  undefined8 uStack_c8;
  ulong uStack_c0;
  undefined8 uStack_b8;
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined8 uStack_80;
  undefined1 uStack_78;
  undefined7 uStack_77;
  undefined1 uStack_70;
  undefined8 uStack_6f;
  
  lVar2 = func_0x0001d8100b40(0);
  func_0x0001d30eca84();
  (*pcRam00000001e2111118)(*(undefined8 *)(extraout_x8 + 0x40));
  puVar12 = auStack_f0 + -(extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  lVar3 = func_0x0001d30ebb40(0x1ed2562c0,&UNK_1d3204648);
  (*pcRam00000001e2111118)(*(long *)(*(long *)(lVar3 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  puVar10 = puVar12 + -extraout_x8_01;
  uVar4 = func_0x0001d30ebb40(0x1ed2562c8,&UNK_1d3204650);
  func_0x0001d30eca84();
  (*pcRam00000001e2111118)(*(long *)(extraout_x8_02 + 0x40) + 0xfU & 0xfffffffffffffff0);
  puVar11 = puVar10 + -extraout_x8_03;
  uVar9 = param_1[1];
  uStack_c8 = param_1[1];
  uStack_d0 = *param_1;
  uVar1 = *(undefined4 *)(param_1 + 2);
  uStack_88 = unaff_x20[1];
  uStack_90 = *unaff_x20;
  uStack_80 = unaff_x20[2];
  uStack_78 = (undefined1)unaff_x20[3];
  uStack_6f = *(undefined8 *)((long)unaff_x20 + 0x21);
  uStack_77 = (undefined7)*(undefined8 *)((long)unaff_x20 + 0x19);
  uStack_70 = (undefined1)((ulong)*(undefined8 *)((long)unaff_x20 + 0x19) >> 0x38);
  if ((char)uStack_80 == '\0') {
    func_0x0001d30ebb40(0x1ed2562e0,&UNK_1d3204670);
    uStack_c0 = uStack_c0 & 0xffffffffffffff00;
    func_0x0001d3108afc();
    func_0x0001d3106e58(puVar11);
    uVar4 = uStack_d0;
    func_0x0001d31038dc(&UNK_1e8331968);
    lVar2 = func_0x0001d80ea210();
    *(undefined8 *)(lVar2 + 0x18) = uStack_c8;
    *(undefined8 *)(lVar2 + 0x10) = uStack_d0;
    *(undefined4 *)(lVar2 + 0x20) = uVar1;
    func_0x0001d3108b14();
    func_0x0001d310886c(&uStack_90,&uStack_c0);
    puVar8 = &DAT_1d31088f0;
    puVar10 = puVar11;
  }
  else if ((char)uStack_80 == '\x01') {
    func_0x0001d30ebb40(0x1ed255c70,&UNK_1d3201e10);
    uStack_c0 = CONCAT71(uStack_c0._1_7_,1);
    func_0x0001d3108afc();
    func_0x0001d31075d0(puVar12);
    uVar4 = uStack_d0;
    func_0x0001d31038dc(&UNK_1e8331918);
    func_0x0001d80ea210();
    lVar3 = func_0x0001d3108b40();
    *(undefined4 *)(lVar3 + 0x20) = uVar1;
    func_0x0001d3108b14();
    func_0x0001d310886c(&uStack_90,&uStack_c0);
    puVar8 = &DAT_1d310885c;
    puVar10 = puVar12;
  }
  else {
    uStack_d8 = func_0x0001d30ebb40(0x1ed2562d0,&UNK_1d3204660);
    uStack_c0._0_1_ = 2;
    uStack_dc = uVar1;
    func_0x0001d3108afc();
    func_0x0001d31075d0(puVar12);
    uStack_c0 = CONCAT71(uStack_c0._1_7_,2);
    func_0x0001d3108afc();
    func_0x0001d3106e58(puVar11);
    uStack_e8 = func_0x0001d30fadfc(0x1ed255c80,uRam00000001e019ddb0,uRam00000001e019dda8);
    uVar5 = func_0x0001d30ec3c0(0x1ed2562d8,&UNK_1d3204668);
    uVar6 = func_0x0001d81008c0(0xff);
    uStack_b8 = func_0x0001d30fadfc(0x1ed255c90,uRam00000001e019dcb8,uRam00000001e019dcb0);
    uStack_c0 = uVar6;
    uStack_b8 = func_0x0001d80f7710(&uStack_c0,uRam00000001e019db98,1);
    uStack_c0 = uVar5;
    uVar7 = func_0x0001d80f7710(&uStack_c0,uRam00000001e019dba8,1);
    func_0x0001d8100be0(puVar10,puVar12,puVar11,lVar2,uVar4,uStack_e8,uVar7);
    (**(code **)(extraout_x16_00 + 8))(puVar11,uVar4);
    (**(code **)(extraout_x16 + 8))(puVar12,lVar2);
    uVar4 = uStack_d0;
    func_0x0001d31038dc(&UNK_1e8331940);
    func_0x0001d80ea210();
    lVar3 = func_0x0001d3108b40();
    *(undefined4 *)(lVar3 + 0x20) = uStack_dc;
    func_0x0001d3108b14();
    func_0x0001d310886c(&uStack_90,&uStack_c0);
    puVar8 = &DAT_1d31088a4;
  }
  func_0x0001d8100830(puVar10,uVar4,uVar9,puVar8,lVar2);
  return;
}

