
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void focused_18ad8217c(undefined8 param_1,double param_2,double param_3,double param_4,long param_5,
                      undefined8 param_6,ulong param_7,long param_8,long param_9)

{
  code *pcVar1;
  bool bVar2;
  ulong uVar3;
  undefined *puVar4;
  long lVar5;
  ulong uVar6;
  ulong uVar7;
  ulong unaff_x30;
  double dVar8;
  double dVar9;
  double dVar10;
  undefined8 uVar11;
  double dVar12;
  double dVar13;
  double dVar14;
  double dVar15;
  undefined1 auStack_150 [8];
  ulong uStack_148;
  double dStack_140;
  double dStack_138;
  double dStack_130;
  double dStack_128;
  undefined1 uStack_120;
  undefined1 uStack_11f;
  undefined1 auStack_118 [8];
  undefined8 uStack_110;
  undefined8 *puStack_108;
  undefined8 uStack_100;
  undefined8 uStack_f8;
  undefined8 uStack_f0;
  undefined8 *puStack_e8;
  undefined8 uStack_e0;
  char *pcStack_d8;
  undefined8 uStack_d0;
  double dStack_c8;
  double dStack_c0;
  double dStack_b8;
  double dStack_b0;
  double dStack_a8;
  
  func_0x00018ad71d1c();
  uVar3 = param_7;
  func_0x000190054ad0();
  dStack_a8 = pdRam00000001e0160e28[1];
  dVar9 = *pdRam00000001e0160e28;
  dStack_b0 = dVar9;
  if (uVar3 == 2) {
    func_0x000190084110(param_7);
    dStack_b0 = dVar9;
    dStack_a8 = param_2;
    func_0x00019000b0f0(param_5);
    func_0x000190054430(param_5);
    bVar2 = false;
    uVar7 = 0;
    uVar6 = 0;
    dVar8 = dVar9;
    dVar10 = param_2;
    dVar14 = dStack_a8;
    dVar15 = dStack_b0;
    goto LAB_18ad82310;
  }
  if (uVar3 != 1) {
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ad825fc);
      (*pcVar1)();
    }
                    /* WARNING: Could not recover jumptable at 0x00018ad825fc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (**(code **)(param_9 + 0x10))(param_9,1);
    return;
  }
  func_0x000190054430(param_7);
  dStack_b0 = param_3;
  dStack_a8 = param_4;
  func_0x00019000b0f0(param_5);
  uVar6 = param_7;
  func_0x00019010ce90(param_7,0x1f58d5c0a);
  uVar7 = 0;
  dVar10 = param_2;
  if ((uVar6 & 1) != 0) {
    uVar7 = param_7;
    func_0x00019004e860();
    dVar10 = param_2;
  }
  uVar6 = param_7;
  func_0x00019004a280();
  uVar11 = uRam00000001e076e708;
  func_0x000190054430(param_7);
  func_0x00019004ad50(uVar11);
  bVar2 = false;
  if ((param_3 == dStack_b0) && (bVar2 = false, !NAN(param_4) && !NAN(dStack_a8))) {
    bVar2 = param_4 == dStack_a8;
  }
  dVar8 = dStack_b0;
  param_2 = dStack_a8;
  dVar14 = param_4;
  dVar15 = param_3;
  if ((bVar2) || (9 < uVar6)) {
LAB_18ad822cc:
    bVar2 = true;
  }
  else {
    param_2 = dVar10;
    switch(uVar6) {
    default:
      dVar8 = dVar9;
      func_0x000190105b80(dVar9,dVar10,param_3);
      param_2 = 0.5;
      dVar8 = (dVar8 - dStack_a8) * 0.5;
      dVar10 = dVar10 + dVar8;
      param_3 = dStack_a8;
      dVar14 = dStack_a8;
      dVar15 = dStack_b0;
      goto LAB_18ad822cc;
    case 1:
      dVar8 = dVar9;
      func_0x000190105ba0(dVar9,dVar10,param_3,param_4);
      dVar10 = dVar8 - dStack_a8;
      dVar8 = dVar9;
      func_0x000190105bf0(dVar9,dVar10);
      param_2 = 0.5;
      dVar8 = (dVar8 - dStack_b0) * 0.5;
      dVar9 = dVar9 + dVar8;
      bVar2 = true;
      uVar6 = 1;
      dVar14 = dStack_a8;
      dVar15 = dStack_b0;
      break;
    case 3:
      dVar8 = dVar9;
      func_0x000190105bf0(dVar9,dVar10);
      param_2 = 0.5;
      dVar8 = (dVar8 - dStack_b0) * 0.5;
      dVar9 = dVar9 + dVar8;
      bVar2 = true;
      uVar6 = 3;
      dVar14 = dStack_a8;
      dVar15 = dStack_b0;
      break;
    case 4:
      func_0x000190105b90(dVar9,dVar10,param_3,param_4);
      dVar9 = dVar9 - dStack_b0;
      dVar8 = dVar9;
      func_0x000190105b80(dVar9,dVar10,param_3);
      param_2 = 0.5;
      dVar8 = (dVar8 - dStack_a8) * 0.5;
      dVar10 = dVar10 + dVar8;
      bVar2 = true;
      uVar6 = 4;
      param_3 = dStack_a8;
      dVar14 = dStack_a8;
      dVar15 = dStack_b0;
      break;
    case 5:
      dVar8 = dVar9;
      func_0x000190105bf0(dVar9,dVar10,param_3,param_4);
      dVar9 = dVar9 + (dVar8 - dStack_b0) * 0.5;
      dVar8 = dVar9;
      func_0x000190105b80(dVar9,dVar10,param_3);
      bVar2 = true;
      dVar8 = (dVar8 - dStack_a8) * 0.5;
      dVar10 = dVar10 + dVar8;
      uVar6 = 5;
      param_3 = dStack_a8;
      dVar14 = dStack_a8;
      dVar15 = dStack_b0;
      break;
    case 6:
      dVar8 = dVar9;
      func_0x000190105ba0(dVar9,dVar10);
      bVar2 = true;
      dVar10 = dVar8 - dStack_a8;
      uVar6 = 6;
      param_2 = dStack_a8;
      dVar14 = dStack_a8;
      dVar15 = dStack_b0;
      break;
    case 7:
      func_0x000190105b90(dVar9,dVar10,param_3,param_4);
      dVar9 = dVar9 - dStack_b0;
      dVar8 = dVar9;
      func_0x000190105ba0(dVar9,dVar10);
      bVar2 = true;
      dVar10 = dVar8 - dStack_a8;
      uVar6 = 7;
      param_2 = dStack_a8;
      dVar14 = dStack_a8;
      dVar15 = dStack_b0;
      break;
    case 8:
      bVar2 = true;
      param_2 = dStack_a8;
      dVar14 = dStack_a8;
      dVar15 = dStack_b0;
      break;
    case 9:
      func_0x000190105b90();
      bVar2 = true;
      uVar6 = 9;
      dVar8 = dVar9;
      dVar9 = dVar9 - dStack_b0;
      dVar14 = dStack_a8;
      dVar15 = dStack_b0;
    }
  }
LAB_18ad82310:
  lVar5 = param_5;
  func_0x000190070640();
  if ((lVar5 != 0) && ((uVar7 & 1) == 0)) {
    func_0x00019008d870();
    dVar12 = dVar8;
    if (dVar8 <= dVar9) {
      dVar12 = dVar9;
    }
    dVar13 = param_2;
    if (param_2 <= dVar10) {
      dVar13 = dVar10;
    }
    dVar9 = dVar12;
    func_0x000190105b90(dVar12,dVar13,dVar15,dVar14);
    dVar10 = dVar8;
    func_0x000190105b90(dVar8,param_2,param_3,param_4);
    dVar9 = dVar9 - dVar10;
    if (dVar9 <= 0.0) {
      dVar9 = 0.0;
    }
    dVar9 = dVar12 - dVar9;
    dVar10 = dVar9;
    func_0x000190105ba0(dVar9,dVar13,dVar15,dVar14);
    func_0x000190105ba0(dVar8,param_2);
    dVar10 = dVar10 - dVar8;
    param_2 = 0.0;
    if (dVar10 <= 0.0) {
      dVar10 = 0.0;
    }
    dVar10 = dVar13 - dVar10;
  }
  if (param_8 == 0) {
    func_0x00019002d160(dVar9,dVar10,dVar15,dVar14,param_5);
    (**(code **)(param_9 + 0x10))(param_9,1);
  }
  else {
    puVar4 = &_OBJC_CLASS___NSSpringAnimation;
    func_0x00019010cc70(&_OBJC_CLASS___NSSpringAnimation);
    func_0x000190059b80(0x3ff0000000000000);
    func_0x000190073430();
    func_0x000190063240(param_8);
    func_0x00019007a610(puVar4);
    func_0x000190085800(param_8);
    func_0x00019007f000(puVar4);
    func_0x00019004c440(param_8);
    func_0x000190075e30(puVar4);
    func_0x00019005c7a0(param_8);
    func_0x000190081040(puVar4);
    func_0x0001900520e0(param_8);
    func_0x0001900509c0(puVar4);
    func_0x000190076ce0(puVar4);
    func_0x00019002f4d0(puVar4);
    func_0x0001900733e0(puVar4);
    puStack_e8 = &uStack_f0;
    uStack_f0 = 0;
    uStack_e0 = _UNK_18b7e8b38;
    pcStack_d8 = "";
    uVar11 = 0;
    dStack_c8 = 0.0;
    uStack_d0 = 0;
    dStack_b8 = 0.0;
    dStack_c0 = 0.0;
    func_0x000190054430(param_5);
    puStack_108 = &uStack_110;
    uStack_110 = 0;
    uStack_100 = _UNK_18b7e8748;
    uStack_f8 = 0;
    uStack_d0 = uVar11;
    dStack_c8 = param_2;
    dStack_c0 = param_3;
    dStack_b8 = param_4;
    func_0x0001900338e0(param_5);
    func_0x00019010cdd0(auStack_118,puVar4);
    func_0x00019010cd30(auStack_150,auStack_118);
    uStack_148 = uVar3;
    dStack_140 = dVar9;
    dStack_138 = dVar10;
    dStack_130 = dVar15;
    dStack_128 = dVar14;
    uStack_120 = bVar2 && (uVar6 == 2 || uVar6 == 4);
    uStack_11f = uVar6 == 4;
    func_0x00019002eec0(puVar4);
    func_0x0001900851d0(puVar4);
    lVar5 = (long)__OBJC_IVAR___NSWindow__auxiliaryStorage;
    func_0x000190081630(*(undefined8 *)(param_5 + lVar5));
    func_0x000190081640(*(undefined8 *)(param_5 + lVar5));
    func_0x00019010cec0(puVar4);
    func_0x00019010cd40(auStack_150);
    func_0x00019010cd40(auStack_118);
    func_0x00019010b000(&uStack_110,8);
    func_0x00019010b000(&uStack_f0,8);
  }
  return;
}

