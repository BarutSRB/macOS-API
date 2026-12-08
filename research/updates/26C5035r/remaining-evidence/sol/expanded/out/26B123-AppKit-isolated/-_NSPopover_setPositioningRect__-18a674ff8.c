
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __NSPopover_setPositioningRect___18a674ff8
               (undefined1 param_1 [16],undefined8 param_2,undefined8 param_3,undefined8 param_4,
               long param_5)

{
  undefined8 *puVar1;
  double dVar2;
  double dVar3;
  double dVar4;
  code *pcVar5;
  bool bVar6;
  uint uVar7;
  int iVar9;
  undefined8 uVar10;
  long lVar11;
  uint uVar8;
  long lVar12;
  ulong uVar13;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  undefined8 uVar14;
  undefined8 extraout_x1_02;
  uint uVar15;
  ulong unaff_x30;
  undefined4 uVar16;
  undefined8 uVar17;
  undefined8 uVar18;
  double dVar19;
  undefined8 uVar20;
  undefined8 uVar21;
  undefined8 uVar22;
  double dVar23;
  double dVar24;
  undefined1 auVar25 [16];
  double dStack_b0;
  double dStack_a8;
  long lStack_98;
  
  puVar1 = (undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRect);
  *puVar1 = param_1._0_8_;
  puVar1[1] = param_2;
  puVar1[2] = param_3;
  puVar1[3] = param_4;
  if (*(long *)(param_5 + __OBJC_IVAR___NSPopover__positioningView) == 0) {
    uVar7 = 0;
  }
  else {
    uVar20 = param_2;
    uVar14 = param_3;
    uVar17 = param_4;
    uVar22 = func_0x0001900455b0();
    iVar9 = func_0x000190108de0(param_1._0_4_,param_2,param_3,param_4,uVar22,uVar20,uVar14,uVar17);
    uVar7 = 2;
    if (iVar9 == 0) {
      uVar7 = 0;
    }
  }
  *(uint *)(param_5 + __OBJC_IVAR___NSPopover__flags) =
       *(uint *)(param_5 + __OBJC_IVAR___NSPopover__flags) & 0xfffffffd | uVar7;
  uVar16 = (undefined4)*puRam00000001e0171970;
  uVar20 = puRam00000001e0171970[1];
  uVar22 = puRam00000001e0171970[2];
  dVar24 = (double)puRam00000001e0171970[3];
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar5 = (code *)SoftwareBreakpoint(0xc471,0x18a6750d8);
    (*pcVar5)();
  }
  if (param_5 == 0) {
    return;
  }
  if ((*(byte *)(param_5 + __OBJC_IVAR___NSPopover__flags + 1) >> 6 & 1) != 0) {
    return;
  }
  uVar10 = func_0x0001900239f0(param_5);
  uVar17 = uVar20;
  uVar21 = uVar22;
  dVar23 = dVar24;
  iVar9 = func_0x000190108f70(uVar16);
  uVar14 = extraout_x1;
  if (iVar9 != 0) {
    uVar16 = func_0x000190054450(uVar10);
    uVar14 = extraout_x1_00;
    dVar24 = dVar23;
    uVar22 = uVar21;
    uVar20 = uVar17;
  }
  if ((*(byte *)(param_5 + __OBJC_IVAR___NSPopover__flags) >> 1 & 1) != 0) {
    lVar11 = func_0x00019008e700(*(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningView)
                                );
    auVar25 = func_0x0001900239f0(param_5);
    uVar14 = auVar25._8_8_;
    if (lVar11 == auVar25._0_8_) {
      puVar1 = (undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRect);
      uVar14 = func_0x0001900455b0(*(undefined8 *)
                                    (param_5 + __OBJC_IVAR___NSPopover__positioningView));
      *puVar1 = uVar14;
      puVar1[1] = uVar17;
      puVar1[2] = uVar21;
      puVar1[3] = dVar23;
      uVar14 = extraout_x1_01;
    }
  }
  lStack_98 = 0;
  uVar18 = ((undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__contentSize))[1];
  uVar17 = func_0x00019000d050((int)*(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__contentSize),
                               uVar18,param_5,uVar14,&lStack_98);
  dStack_a8 = pdRam00000001e0171968[1];
  dStack_b0 = *pdRam00000001e0171968;
  func_0x00018a674c6c((int)uVar17,param_5,lStack_98,&dStack_b0);
  dVar19 = dVar24;
  uVar7 = func_0x000190108df0((int)uVar22,dVar24,uVar21,dVar23);
  func_0x0001900239f0(param_5);
  dVar2 = (double)func_0x000190042370();
  dVar4 = dStack_a8;
  dVar3 = dStack_b0;
  uVar8 = func_0x000190108dd0();
  auVar25 = func_0x000190042340(param_5);
  lVar11 = lStack_98;
  uVar14 = auVar25._8_8_;
  lVar12 = auVar25._0_8_;
  if (lVar12 == lStack_98) {
    if ((uVar8 & 1) != 0) {
      uVar15 = 0;
      goto LAB_18a67414c;
    }
  }
  else {
    if (lStack_98 == -1) {
      uVar15 = 1;
      goto LAB_18a67414c;
    }
    auVar25 = func_0x000190042340(param_5);
    uVar14 = auVar25._8_8_;
    bVar6 = auVar25._0_8_ == -1;
    uVar15 = (uint)bVar6;
    if (bVar6 || (uVar8 & 1) != 0) goto LAB_18a67414c;
  }
  auVar25._4_4_ = -(uint)(dVar4 == 1.7976931348623157e+308);
  auVar25._0_4_ = -(uint)(dVar3 == 1.7976931348623157e+308);
  auVar25._8_4_ = -(uint)(dVar2 == 1.7976931348623157e+308);
  auVar25._12_4_ = -(uint)(dVar19 == 1.7976931348623157e+308);
  uVar15 = NEON_umaxv(auVar25,4);
  uVar15 = uVar15 & 1;
LAB_18a67414c:
  func_0x000190077bb0((int)uVar17,uVar18,uVar21,dVar23,uVar10,uVar14,0);
  if ((lVar12 != lVar11) || ((uVar7 & uVar8) == 0)) {
    func_0x0001900732f0(param_5,extraout_x1_02,lStack_98);
    func_0x0001900239f0(param_5);
    func_0x000190073310(SUB84(dVar3,0),dVar4);
    uVar8 = 0;
    if (lVar12 == lVar11) {
      uVar8 = uVar7;
    }
    if ((uVar8 & 1) == 0) {
      auVar25 = func_0x000190006b10(uVar10);
      func_0x000190088b70(auVar25._0_8_,auVar25._8_8_,0);
    }
  }
  if (uVar15 != 0) {
    func_0x0001900239f0(param_5);
    func_0x000190039c70();
  }
  uVar13 = func_0x000190108de0(uVar16,uVar20,uVar22,dVar24,uVar17,uVar18,uVar21,dVar23);
  if (((uVar13 & 1) == 0) && (lVar11 = func_0x000190044db0(param_5), lVar11 == 2)) {
    __NSPopoverOverrideSemitransientPopoverClosing = 1;
  }
  func_0x00018afe79c8(uVar10);
  return;
}

