
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b0df2e4: Changing call to branch */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void ___45__NSPopover__setContentView_size_canAnimate___block_invoke_18b0df270(long param_1)

{
  undefined8 *puVar1;
  ulong *puVar2;
  undefined1 auVar3 [16];
  long lVar4;
  code *pcVar5;
  bool bVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  undefined8 uVar10;
  long lVar11;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  long lVar12;
  uint uVar13;
  ulong unaff_x30;
  undefined8 uVar14;
  double dVar15;
  ulong uVar16;
  undefined8 extraout_d0;
  undefined1 auVar17 [16];
  undefined1 auVar18 [16];
  undefined1 auVar19 [16];
  undefined1 auVar20 [16];
  undefined1 auVar21 [16];
  undefined1 auVar22 [16];
  undefined1 auVar23 [16];
  undefined1 auVar24 [16];
  undefined1 auVar25 [16];
  undefined1 auVar26 [16];
  undefined8 extraout_var;
  undefined1 auVar27 [16];
  undefined1 auVar28 [16];
  undefined1 auVar29 [16];
  undefined1 auVar30 [16];
  undefined1 auVar31 [16];
  undefined1 auVar32 [16];
  undefined1 auVar33 [16];
  undefined1 auVar34 [16];
  undefined1 auVar35 [16];
  undefined1 auVar36 [16];
  undefined1 auVar37 [16];
  undefined1 auVar38 [16];
  undefined1 auVar39 [16];
  double dVar40;
  ulong uVar41;
  undefined8 uVar42;
  double dVar43;
  double dVar44;
  undefined8 uVar45;
  double dVar46;
  undefined8 uVar47;
  double dVar48;
  undefined8 uVar49;
  undefined8 uVar50;
  ulong uVar51;
  ulong uVar52;
  undefined1 auVar53 [16];
  double dStack_b0;
  double dStack_a8;
  long alStack_98 [3];
  double dStack_80;
  undefined8 uStack_78;
  double dStack_70;
  undefined8 uStack_68;
  
  lVar12 = *(long *)(param_1 + 0x20);
  auVar53 = func_0x00019004a410(*(undefined8 *)(param_1 + 0x28));
  uVar49 = auVar53._8_8_;
  if (lVar12 != auVar53._0_8_) {
    if ((_sNSPopoverSetWindowsContentViewControllerComputedValue != '\x02') &&
       ((_sNSPopoverSetWindowsContentViewControllerComputedValue != '\0' ||
        (iVar7 = func_0x00018a3d2c00(0x1e28d2200,1,
                                     &_sNSPopoverSetWindowsContentViewControllerComputedValue,
                                     &_NSPopoverSetWindowsContentViewControllerDefaultValueFunction)
        , uVar49 = extraout_x1_01, iVar7 != 0)))) {
      lVar12 = *(long *)(param_1 + 0x20);
      func_0x00019004a430(*(undefined8 *)(param_1 + 0x30));
      auVar53 = func_0x00019008d750();
      uVar49 = auVar53._8_8_;
      if (lVar12 == auVar53._0_8_) {
        uVar49 = *(undefined8 *)(param_1 + 0x28);
        auVar53 = func_0x00019004a430(*(undefined8 *)(param_1 + 0x30));
        func_0x0001900758c0(uVar49,auVar53._8_8_,auVar53._0_8_);
        if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
          pcVar5 = (code *)SoftwareBreakpoint(0xc471,0x18b0df528);
          (*pcVar5)();
        }
        halt_baddata();
      }
    }
    func_0x0001900758b0(*(undefined8 *)(param_1 + 0x28),uVar49,*(undefined8 *)(param_1 + 0x20));
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
  dVar40 = *(double *)(param_1 + 0x38);
  dVar43 = *(double *)(param_1 + 0x40);
  auVar18 = ZEXT816(0);
  func_0x0001900548f0(ZEXT816(0),*(undefined8 *)(param_1 + 0x28));
  dVar15 = dVar40;
  dVar44 = dVar43;
  auVar53 = func_0x000190054710(*(undefined8 *)(param_1 + 0x28));
  dVar48 = auVar53._0_8_;
  dVar46 = auVar18._0_8_;
  func_0x000190054710(*(undefined8 *)(param_1 + 0x28));
  dStack_80 = dVar40 - dVar15;
  uStack_78 = 0;
  func_0x000190054710(*(undefined8 *)(param_1 + 0x28));
  dStack_70 = dVar43 - dVar44;
  uStack_68 = 0;
  func_0x00019004a410(*(undefined8 *)(param_1 + 0x28));
  auVar53._8_8_ = uStack_78;
  auVar53._0_8_ = dStack_80;
  auVar18._8_8_ = uStack_68;
  auVar18._0_8_ = dStack_70;
  dVar15 = (double)func_0x00019004b0c0(auVar53);
  uVar49 = 0;
  uVar50 = 0;
  func_0x00019004a410(*(undefined8 *)(param_1 + 0x28));
  auVar25._8_8_ = uVar49;
  auVar25._0_8_ = (long)(dVar15 * 0.5);
  auVar36._8_8_ = uVar50;
  auVar36._0_8_ = (long)(auVar18._0_8_ * 0.5);
  uVar16 = func_0x00019004b0a0(auVar25);
  dVar15 = (double)(auVar36._0_8_ ^ (auVar36._0_8_ ^ (ulong)dStack_70) & 0x8007ffffffffffff);
  lVar12 = *(long *)(*(long *)(param_1 + 0x30) + (long)__OBJC_IVAR___NSPopover__preferredEdge);
  if (lVar12 < 2) {
    if (lVar12 == 0) {
      dVar46 = dVar46 - dVar15;
    }
    else if (lVar12 == 1) {
LAB_18b0df3c4:
      dVar48 = dVar48 - (double)(uVar16 ^ (uVar16 ^ (ulong)dStack_80) & 0x8007ffffffffffff);
    }
  }
  else if (lVar12 == 2) {
    dVar46 = dVar46 - dVar15;
    dVar48 = dVar48 - dStack_80;
  }
  else if (lVar12 == 3) {
    dVar46 = dVar46 - dStack_70;
    goto LAB_18b0df3c4;
  }
  uVar16 = 0x3fc0000000000000;
  uVar45 = 0;
  uVar47 = 0;
  uVar41 = (ulong)dVar46;
  uVar42 = 0;
  uVar14 = 0;
  auVar26._0_8_ = *(ulong *)(param_1 + 0x38);
  auVar26._8_8_ = 0;
  auVar37._0_8_ = *(ulong *)(param_1 + 0x40);
  auVar37._8_8_ = 0;
  func_0x00019002c5c0(auVar26);
  func_0x000190054710(*(undefined8 *)(param_1 + 0x28));
  uVar50 = auVar37._8_8_;
  auVar29._0_8_ = auVar37._0_8_;
  auVar27._8_8_ = uVar47;
  auVar27._0_8_ = (long)dVar48;
  auVar38._8_8_ = uVar14;
  auVar38._0_8_ = (long)dVar46;
  uVar49 = extraout_var;
  auVar53 = func_0x000190104e10(auVar27,auVar38,dVar40,dVar43,extraout_d0,auVar29._0_8_,uVar41,
                                uVar16);
  if ((auVar53._0_8_ & 1) != 0) {
    return;
  }
  auVar28._8_8_ = uVar47;
  auVar28._0_8_ = (long)dVar48;
  auVar39._8_8_ = uVar14;
  auVar39._0_8_ = (long)dVar46;
  func_0x000190077ef0(auVar28,auVar39,dVar40,dVar43,*(undefined8 *)(param_1 + 0x28),auVar53._8_8_,0)
  ;
  lVar12 = *(long *)(param_1 + 0x30);
  if (*(long *)(lVar12 + __OBJC_IVAR___NSPopover__positioningView) == 0) {
    return;
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar5 = (code *)SoftwareBreakpoint(0xc471,0x18b0df4c0);
    (*pcVar5)();
  }
  if (lVar12 == 0) {
    return;
  }
  if ((*(byte *)(lVar12 + __OBJC_IVAR___NSPopover__flags + 1) >> 6 & 1) != 0) {
    return;
  }
  uVar10 = func_0x000190023ae0(lVar12);
  auVar17._8_8_ = uVar49;
  auVar17._0_8_ = extraout_d0;
  auVar29._8_8_ = uVar50;
  auVar53 = auVar29;
  uVar51 = uVar41;
  uVar52 = uVar16;
  uVar50 = uVar45;
  uVar47 = uVar42;
  iVar7 = func_0x000190104fa0(auVar17);
  uVar14 = extraout_d0;
  if (iVar7 != 0) {
    auVar18 = func_0x000190054710(uVar10);
    uVar49 = auVar18._8_8_;
    uVar14 = auVar18._0_8_;
    auVar29._0_8_ = auVar53._0_8_;
    uVar16 = uVar52;
    uVar50 = uVar45;
    uVar41 = uVar51;
    uVar47 = uVar42;
  }
  auVar53 = func_0x00019008eb40(*(undefined8 *)(lVar12 + __OBJC_IVAR___NSPopover__positioningView));
  uVar42 = auVar53._8_8_;
  if (auVar53._0_8_ == *(long *)(lVar12 + __OBJC_IVAR___NSPopover__positioningWindow)) {
    puVar1 = (undefined8 *)(lVar12 + __OBJC_IVAR___NSPopover__positioningRect);
    puVar2 = (ulong *)(lVar12 + __OBJC_IVAR___NSPopover__positioningRectReferenceRect);
    func_0x0001900457e0(*(undefined8 *)(lVar12 + __OBJC_IVAR___NSPopover__positioningView));
    uVar51 = puVar2[2];
    uVar52 = puVar2[3];
    auVar19._8_8_ = 0;
    auVar19._0_8_ = *puVar2;
    auVar30._8_8_ = 0;
    auVar30._0_8_ = puVar2[1];
    uVar42 = func_0x00018b0f357c(auVar19,*(undefined8 *)
                                          (lVar12 + 
                                                  __OBJC_IVAR___NSPopover__positioningRectAutoresizingMask
                                          ));
    *puVar1 = uVar42;
    puVar1[1] = auVar30._0_8_;
    puVar1[2] = uVar51;
    puVar1[3] = uVar52;
    uVar42 = extraout_x1;
  }
  alStack_98[0] = 0;
  auVar20._0_8_ = *(ulong *)(lVar12 + __OBJC_IVAR___NSPopover__contentSize);
  auVar20._8_8_ = 0;
  auVar31._0_8_ = ((ulong *)(lVar12 + __OBJC_IVAR___NSPopover__contentSize))[1];
  auVar31._8_8_ = 0;
  auVar53 = func_0x00019000d0c0(auVar20,auVar31,lVar12,uVar42,alStack_98);
  uVar42 = auVar53._8_8_;
  auVar23._0_8_ = auVar53._0_8_;
  uVar45 = auVar31._8_8_;
  auVar33._0_8_ = auVar31._0_8_;
  dStack_b0 = *pdRam00000001e0171968;
  dStack_a8 = pdRam00000001e0171968[1];
  func_0x00018a67feb8(auVar53,lVar12,alStack_98[0],&dStack_b0);
  auVar21._8_8_ = uVar47;
  auVar21._0_8_ = uVar41;
  auVar32._8_8_ = uVar50;
  auVar32._0_8_ = uVar16;
  uVar8 = func_0x000190104e20(auVar21,auVar32,uVar51,uVar52);
  func_0x000190023ae0(lVar12);
  auVar53 = func_0x0001900425a0();
  dVar44 = dStack_a8;
  dVar15 = dStack_b0;
  uVar47 = 0;
  uVar9 = func_0x000190104e00();
  auVar18 = func_0x000190042570(lVar12);
  lVar4 = alStack_98[0];
  uVar50 = auVar18._8_8_;
  lVar11 = auVar18._0_8_;
  if (lVar11 == alStack_98[0]) {
    if ((uVar9 & 1) != 0) {
      uVar13 = 0;
      goto LAB_18a67f388;
    }
  }
  else {
    if (alStack_98[0] == -1) {
      uVar13 = 1;
      goto LAB_18a67f388;
    }
    auVar18 = func_0x000190042570(lVar12);
    uVar50 = auVar18._8_8_;
    bVar6 = auVar18._0_8_ == -1;
    uVar13 = (uint)bVar6;
    if (bVar6 || (uVar9 & 1) != 0) goto LAB_18a67f388;
  }
  auVar22._4_4_ = -(uint)(dVar44 == 1.7976931348623157e+308);
  auVar22._0_4_ = -(uint)(dVar15 == 1.7976931348623157e+308);
  auVar22._8_4_ = -(uint)(auVar53._0_8_ == 1.7976931348623157e+308);
  auVar22._12_4_ = -(uint)(auVar32._0_8_ == 1.7976931348623157e+308);
  uVar13 = NEON_umaxv(auVar22,4);
  uVar13 = uVar13 & 1;
LAB_18a67f388:
  auVar23._8_8_ = uVar42;
  auVar33._8_8_ = uVar45;
  func_0x000190077ef0(auVar23,auVar33,uVar51,uVar52,uVar10,uVar50,0);
  if ((lVar11 != lVar4) || ((uVar8 & uVar9) == 0)) {
    func_0x000190073600(lVar12,extraout_x1_00,alStack_98[0]);
    func_0x000190023ae0(lVar12);
    auVar3._8_8_ = dVar44;
    auVar3._0_8_ = dVar15;
    auVar34._8_8_ = uVar47;
    auVar34._0_8_ = dVar44;
    func_0x000190073620(auVar3,auVar34);
    uVar9 = 0;
    if (lVar11 == lVar4) {
      uVar9 = uVar8;
    }
    if ((uVar9 & 1) == 0) {
      auVar53 = func_0x000190006b40(uVar10);
      func_0x000190088f90(auVar53._0_8_,auVar53._8_8_,0);
    }
  }
  if (uVar13 != 0) {
    func_0x000190023ae0(lVar12);
    func_0x000190039e80();
  }
  auVar24._8_8_ = uVar49;
  auVar24._0_8_ = uVar14;
  auVar35._8_8_ = 0;
  auVar35._0_8_ = auVar29._0_8_;
  uVar16 = func_0x000190104e10(auVar24,auVar35,uVar41,uVar16,auVar23._0_8_,auVar33._0_8_,uVar51,
                               uVar52);
  if (((uVar16 & 1) == 0) && (lVar12 = func_0x000190044fe0(lVar12), lVar12 == 2)) {
    __NSPopoverOverrideSemitransientPopoverClosing = 1;
  }
  func_0x00018b0dfadc(uVar10);
  return;
}

