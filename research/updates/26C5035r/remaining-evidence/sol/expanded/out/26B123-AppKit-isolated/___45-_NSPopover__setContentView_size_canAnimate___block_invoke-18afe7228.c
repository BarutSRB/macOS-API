
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018afe7298: Changing call to branch */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void ___45__NSPopover__setContentView_size_canAnimate___block_invoke_18afe7228(long param_1)

{
  undefined8 *puVar1;
  code *pcVar2;
  bool bVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  undefined8 uVar7;
  long lVar8;
  long lVar9;
  ulong uVar10;
  long lVar11;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  undefined8 extraout_x1_02;
  undefined8 extraout_x1_03;
  long lVar12;
  uint uVar13;
  ulong unaff_x30;
  undefined4 uVar14;
  undefined8 uVar15;
  undefined8 uVar16;
  undefined8 uVar17;
  double dVar18;
  undefined8 uVar19;
  long lVar20;
  double dVar21;
  double dVar22;
  double dVar23;
  double dVar24;
  double dVar25;
  double dVar26;
  double dVar27;
  undefined1 auVar28 [16];
  double dStack_b0;
  double dStack_a8;
  long alStack_98 [7];
  
  lVar12 = *(long *)(param_1 + 0x20);
  auVar28 = func_0x00019004a1a0(*(undefined8 *)(param_1 + 0x28));
  uVar19 = auVar28._8_8_;
  if (lVar12 != auVar28._0_8_) {
    if ((_sNSPopoverSetWindowsContentViewControllerComputedValue != '\x02') &&
       ((_sNSPopoverSetWindowsContentViewControllerComputedValue != '\0' ||
        (iVar4 = func_0x00018a3c7bd8(0x1e28f13a0,1,
                                     &_sNSPopoverSetWindowsContentViewControllerComputedValue,
                                     &_NSPopoverSetWindowsContentViewControllerDefaultValueFunction)
        , uVar19 = extraout_x1_03, iVar4 != 0)))) {
      lVar12 = *(long *)(param_1 + 0x20);
      func_0x00019004a1c0(*(undefined8 *)(param_1 + 0x30));
      auVar28 = func_0x00019008d340();
      uVar19 = auVar28._8_8_;
      if (lVar12 == auVar28._0_8_) {
        uVar19 = *(undefined8 *)(param_1 + 0x28);
        auVar28 = func_0x00019004a1c0(*(undefined8 *)(param_1 + 0x30));
        func_0x0001900755a0(uVar19,auVar28._8_8_,auVar28._0_8_);
        if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
          pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18afe74b4);
          (*pcVar2)();
        }
        halt_baddata();
      }
    }
    func_0x000190075590(*(undefined8 *)(param_1 + 0x28),uVar19,*(undefined8 *)(param_1 + 0x20));
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
  dVar21 = *(double *)(param_1 + 0x38);
  dVar23 = *(double *)(param_1 + 0x40);
  dVar18 = 0.0;
  func_0x000190054630(0,*(undefined8 *)(param_1 + 0x28));
  dVar22 = dVar21;
  dVar24 = dVar23;
  dVar26 = (double)func_0x000190054450(*(undefined8 *)(param_1 + 0x28));
  func_0x000190054450(*(undefined8 *)(param_1 + 0x28));
  func_0x000190054450(*(undefined8 *)(param_1 + 0x28));
  func_0x00019004a1a0(*(undefined8 *)(param_1 + 0x28));
  dVar27 = dVar23 - dVar24;
  dVar25 = (double)func_0x00019004ae40(SUB84(dVar21 - dVar22,0));
  dVar27 = (double)(long)(dVar27 * 0.5);
  func_0x00019004a1a0(*(undefined8 *)(param_1 + 0x28));
  dVar25 = (double)func_0x00019004ae20((int)(long)(dVar25 * 0.5));
  lVar12 = *(long *)(*(long *)(param_1 + 0x30) + (long)__OBJC_IVAR___NSPopover__preferredEdge);
  if (lVar12 < 2) {
    if (lVar12 == 0) {
      dVar18 = dVar18 - dVar27;
    }
    else if (lVar12 == 1) {
LAB_18afe735c:
      dVar26 = dVar26 - dVar25;
    }
  }
  else if (lVar12 == 2) {
    dVar18 = dVar18 - dVar27;
    dVar26 = dVar26 - (dVar21 - dVar22);
  }
  else if (lVar12 == 3) {
    dVar18 = dVar18 - (dVar23 - dVar24);
    goto LAB_18afe735c;
  }
  dVar25 = 0.125;
  lVar12 = (long)dVar18;
  uVar19 = *(undefined8 *)(param_1 + 0x40);
  func_0x00019002c480((int)*(undefined8 *)(param_1 + 0x38));
  uVar16 = func_0x000190054450(*(undefined8 *)(param_1 + 0x28));
  uVar14 = (undefined4)uVar16;
  auVar28 = func_0x000190108de0((int)(long)dVar26,(long)dVar18,dVar21,dVar23,uVar16,uVar19,lVar12,
                                dVar25);
  if ((auVar28._0_8_ & 1) != 0) {
    return;
  }
  func_0x000190077bb0((int)(long)dVar26,(long)dVar18,dVar21,dVar23,*(undefined8 *)(param_1 + 0x28),
                      auVar28._8_8_,0);
  lVar11 = *(long *)(param_1 + 0x30);
  if (*(long *)(lVar11 + __OBJC_IVAR___NSPopover__positioningView) == 0) {
    return;
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18afe7454);
    (*pcVar2)();
  }
  if (lVar11 == 0) {
    return;
  }
  if ((*(byte *)(lVar11 + __OBJC_IVAR___NSPopover__flags + 1) >> 6 & 1) != 0) {
    return;
  }
  uVar7 = func_0x0001900239f0(lVar11);
  uVar15 = uVar19;
  lVar20 = lVar12;
  dVar26 = dVar25;
  iVar4 = func_0x000190108f70(uVar14);
  uVar16 = extraout_x1;
  if (iVar4 != 0) {
    uVar14 = func_0x000190054450(uVar7);
    uVar16 = extraout_x1_00;
    dVar25 = dVar26;
    lVar12 = lVar20;
    uVar19 = uVar15;
  }
  if ((*(byte *)(lVar11 + __OBJC_IVAR___NSPopover__flags) >> 1 & 1) != 0) {
    lVar8 = func_0x00019008e700(*(undefined8 *)(lVar11 + __OBJC_IVAR___NSPopover__positioningView));
    auVar28 = func_0x0001900239f0(lVar11);
    uVar16 = auVar28._8_8_;
    if (lVar8 == auVar28._0_8_) {
      puVar1 = (undefined8 *)(lVar11 + __OBJC_IVAR___NSPopover__positioningRect);
      uVar16 = func_0x0001900455b0(*(undefined8 *)
                                    (lVar11 + __OBJC_IVAR___NSPopover__positioningView));
      *puVar1 = uVar16;
      puVar1[1] = uVar15;
      puVar1[2] = lVar20;
      puVar1[3] = dVar26;
      uVar16 = extraout_x1_01;
    }
  }
  alStack_98[0] = 0;
  uVar17 = ((undefined8 *)(lVar11 + __OBJC_IVAR___NSPopover__contentSize))[1];
  uVar15 = func_0x00019000d050((int)*(undefined8 *)(lVar11 + __OBJC_IVAR___NSPopover__contentSize),
                               uVar17,lVar11,uVar16,alStack_98);
  dStack_a8 = pdRam00000001e0171968[1];
  dStack_b0 = *pdRam00000001e0171968;
  func_0x00018a674c6c((int)uVar15,lVar11,alStack_98[0],&dStack_b0);
  dVar18 = dVar25;
  uVar5 = func_0x000190108df0((int)lVar12,dVar25,lVar20,dVar26);
  func_0x0001900239f0(lVar11);
  dVar27 = (double)func_0x000190042370();
  dVar24 = dStack_a8;
  dVar22 = dStack_b0;
  uVar6 = func_0x000190108dd0();
  auVar28 = func_0x000190042340(lVar11);
  lVar8 = alStack_98[0];
  uVar16 = auVar28._8_8_;
  lVar9 = auVar28._0_8_;
  if (lVar9 == alStack_98[0]) {
    if ((uVar6 & 1) != 0) {
      uVar13 = 0;
      goto LAB_18a67414c;
    }
  }
  else {
    if (alStack_98[0] == -1) {
      uVar13 = 1;
      goto LAB_18a67414c;
    }
    auVar28 = func_0x000190042340(lVar11);
    uVar16 = auVar28._8_8_;
    bVar3 = auVar28._0_8_ == -1;
    uVar13 = (uint)bVar3;
    if (bVar3 || (uVar6 & 1) != 0) goto LAB_18a67414c;
  }
  auVar28._4_4_ = -(uint)(dVar24 == 1.7976931348623157e+308);
  auVar28._0_4_ = -(uint)(dVar22 == 1.7976931348623157e+308);
  auVar28._8_4_ = -(uint)(dVar27 == 1.7976931348623157e+308);
  auVar28._12_4_ = -(uint)(dVar18 == 1.7976931348623157e+308);
  uVar13 = NEON_umaxv(auVar28,4);
  uVar13 = uVar13 & 1;
LAB_18a67414c:
  func_0x000190077bb0((int)uVar15,uVar17,lVar20,dVar26,uVar7,uVar16,0);
  if ((lVar9 != lVar8) || ((uVar5 & uVar6) == 0)) {
    func_0x0001900732f0(lVar11,extraout_x1_02,alStack_98[0]);
    func_0x0001900239f0(lVar11);
    func_0x000190073310(SUB84(dVar22,0),dVar24);
    uVar6 = 0;
    if (lVar9 == lVar8) {
      uVar6 = uVar5;
    }
    if ((uVar6 & 1) == 0) {
      auVar28 = func_0x000190006b10(uVar7);
      func_0x000190088b70(auVar28._0_8_,auVar28._8_8_,0);
    }
  }
  if (uVar13 != 0) {
    func_0x0001900239f0(lVar11);
    func_0x000190039c70();
  }
  uVar10 = func_0x000190108de0(uVar14,uVar19,lVar12,dVar25,uVar15,uVar17,lVar20,dVar26);
  if (((uVar10 & 1) == 0) && (lVar12 = func_0x000190044db0(lVar11), lVar12 == 2)) {
    __NSPopoverOverrideSemitransientPopoverClosing = 1;
  }
  func_0x00018afe79c8(uVar7);
  return;
}

