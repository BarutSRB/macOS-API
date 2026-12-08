
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __NSPopover_setPositioningRect___18a680244
               (undefined1 param_1 [16],undefined8 param_2,undefined8 param_3,undefined8 param_4,
               long param_5)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  double dVar3;
  double dVar4;
  double dVar5;
  code *pcVar6;
  bool bVar7;
  uint uVar8;
  int iVar10;
  undefined8 uVar11;
  uint uVar9;
  long lVar12;
  ulong uVar13;
  long lVar14;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  uint uVar15;
  ulong unaff_x30;
  undefined4 uVar16;
  undefined8 uVar17;
  double dVar18;
  undefined8 uVar19;
  undefined8 uVar20;
  undefined8 uVar21;
  double dVar22;
  undefined8 uVar23;
  undefined8 uVar24;
  double dVar25;
  undefined1 auVar26 [16];
  double dStack_b0;
  double dStack_a8;
  long lStack_98;
  
  puVar1 = (undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRect);
  *puVar1 = param_1._0_8_;
  puVar1[1] = param_2;
  puVar1[2] = param_3;
  puVar1[3] = param_4;
  iVar10 = __OBJC_IVAR___NSPopover__positioningView;
  if ((*(byte *)(param_5 + __OBJC_IVAR___NSPopover__flags) >> 1 & 1) == 0) {
    if (*(long *)(param_5 + __OBJC_IVAR___NSPopover__positioningView) == 0) {
      uVar21 = 0;
    }
    else {
      uVar20 = param_2;
      uVar19 = param_3;
      uVar24 = param_4;
      uVar21 = func_0x0001900457e0();
      iVar10 = func_0x000190104e10(param_1._0_4_,param_2,param_3,param_4,uVar21,uVar20,uVar19,uVar24
                                  );
      uVar21 = 0x12;
      if (iVar10 == 0) {
        uVar21 = 0;
      }
    }
    iVar10 = __OBJC_IVAR___NSPopover__positioningView;
    *(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRectAutoresizingMask) = uVar21;
  }
  puVar2 = (undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRectReferenceRect);
  uVar19 = *puVar1;
  uVar20 = puVar1[3];
  uVar21 = puVar1[2];
  puVar2[1] = puVar1[1];
  *puVar2 = uVar19;
  puVar2[3] = uVar20;
  puVar2[2] = uVar21;
  puVar1 = (undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRectReferenceBounds);
  uVar21 = func_0x0001900457e0(*(undefined8 *)(param_5 + iVar10));
  *puVar1 = uVar21;
  puVar1[1] = uVar19;
  puVar1[2] = param_3;
  puVar1[3] = param_4;
  uVar16 = (undefined4)*puRam00000001e0171970;
  uVar20 = puRam00000001e0171970[1];
  uVar21 = puRam00000001e0171970[2];
  dVar22 = (double)puRam00000001e0171970[3];
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar6 = (code *)SoftwareBreakpoint(0xc471,0x18a680364);
    (*pcVar6)();
  }
  if (param_5 == 0) {
    return;
  }
  if ((*(byte *)(param_5 + __OBJC_IVAR___NSPopover__flags + 1) >> 6 & 1) != 0) {
    return;
  }
  uVar11 = func_0x000190023ae0(param_5);
  uVar19 = uVar20;
  uVar24 = uVar21;
  dVar25 = dVar22;
  iVar10 = func_0x000190104fa0(uVar16);
  if (iVar10 != 0) {
    uVar16 = func_0x000190054710(uVar11);
    dVar22 = dVar25;
    uVar21 = uVar24;
    uVar20 = uVar19;
  }
  auVar26 = func_0x00019008eb40(*(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningView))
  ;
  uVar19 = auVar26._8_8_;
  if (auVar26._0_8_ == *(long *)(param_5 + __OBJC_IVAR___NSPopover__positioningWindow)) {
    puVar1 = (undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRect);
    puVar2 = (undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRectReferenceRect);
    func_0x0001900457e0(*(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningView));
    uVar23 = puVar2[1];
    uVar24 = puVar2[2];
    dVar25 = (double)puVar2[3];
    uVar19 = func_0x00018b0f357c((int)*puVar2,
                                 *(undefined8 *)
                                  (param_5 +
                                  __OBJC_IVAR___NSPopover__positioningRectAutoresizingMask));
    *puVar1 = uVar19;
    puVar1[1] = uVar23;
    puVar1[2] = uVar24;
    puVar1[3] = dVar25;
    uVar19 = extraout_x1;
  }
  lStack_98 = 0;
  uVar17 = ((undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__contentSize))[1];
  uVar23 = func_0x00019000d0c0((int)*(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__contentSize),
                               uVar17,param_5,uVar19,&lStack_98);
  dStack_a8 = pdRam00000001e0171968[1];
  dStack_b0 = *pdRam00000001e0171968;
  func_0x00018a67feb8((int)uVar23,param_5,lStack_98,&dStack_b0);
  dVar18 = dVar22;
  uVar8 = func_0x000190104e20((int)uVar21,dVar22,uVar24,dVar25);
  func_0x000190023ae0(param_5);
  dVar3 = (double)func_0x0001900425a0();
  dVar5 = dStack_a8;
  dVar4 = dStack_b0;
  uVar9 = func_0x000190104e00();
  auVar26 = func_0x000190042570(param_5);
  lVar14 = lStack_98;
  uVar19 = auVar26._8_8_;
  lVar12 = auVar26._0_8_;
  if (lVar12 == lStack_98) {
    if ((uVar9 & 1) != 0) {
      uVar15 = 0;
      goto LAB_18a67f388;
    }
  }
  else {
    if (lStack_98 == -1) {
      uVar15 = 1;
      goto LAB_18a67f388;
    }
    auVar26 = func_0x000190042570(param_5);
    uVar19 = auVar26._8_8_;
    bVar7 = auVar26._0_8_ == -1;
    uVar15 = (uint)bVar7;
    if (bVar7 || (uVar9 & 1) != 0) goto LAB_18a67f388;
  }
  auVar26._4_4_ = -(uint)(dVar5 == 1.7976931348623157e+308);
  auVar26._0_4_ = -(uint)(dVar4 == 1.7976931348623157e+308);
  auVar26._8_4_ = -(uint)(dVar3 == 1.7976931348623157e+308);
  auVar26._12_4_ = -(uint)(dVar18 == 1.7976931348623157e+308);
  uVar15 = NEON_umaxv(auVar26,4);
  uVar15 = uVar15 & 1;
LAB_18a67f388:
  func_0x000190077ef0((int)uVar23,uVar17,uVar24,dVar25,uVar11,uVar19,0);
  if ((lVar12 != lVar14) || ((uVar8 & uVar9) == 0)) {
    func_0x000190073600(param_5,extraout_x1_00,lStack_98);
    func_0x000190023ae0(param_5);
    func_0x000190073620(SUB84(dVar4,0),dVar5);
    uVar9 = 0;
    if (lVar12 == lVar14) {
      uVar9 = uVar8;
    }
    if ((uVar9 & 1) == 0) {
      auVar26 = func_0x000190006b40(uVar11);
      func_0x000190088f90(auVar26._0_8_,auVar26._8_8_,0);
    }
  }
  if (uVar15 != 0) {
    func_0x000190023ae0(param_5);
    func_0x000190039e80();
  }
  uVar13 = func_0x000190104e10(uVar16,uVar20,uVar21,dVar22,uVar23,uVar17,uVar24,dVar25);
  if (((uVar13 & 1) == 0) && (lVar14 = func_0x000190044fe0(param_5), lVar14 == 2)) {
    __NSPopoverOverrideSemitransientPopoverClosing = 1;
  }
  func_0x00018b0dfadc(uVar11);
  return;
}

