
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __NSPopoverPositionOnScreen_18a67f138
               (undefined4 param_1,undefined8 param_2,undefined8 param_3,double param_4,long param_5
               )

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  double dVar3;
  double dVar4;
  double dVar5;
  bool bVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  undefined8 uVar10;
  long lVar11;
  ulong uVar12;
  long lVar13;
  undefined8 extraout_x1;
  undefined8 uVar14;
  undefined8 extraout_x1_00;
  uint uVar15;
  undefined8 uVar16;
  double dVar17;
  undefined8 uVar18;
  undefined8 uVar19;
  double dVar20;
  undefined1 auVar21 [16];
  double dStack_b0;
  double dStack_a8;
  long lStack_98;
  
  if (param_5 == 0) {
    return;
  }
  if ((*(byte *)(param_5 + __OBJC_IVAR___NSPopover__flags + 1) >> 6 & 1) != 0) {
    return;
  }
  uVar10 = func_0x000190023ae0(param_5);
  uVar14 = param_2;
  uVar19 = param_3;
  dVar20 = param_4;
  iVar7 = func_0x000190104fa0(param_1);
  if (iVar7 != 0) {
    param_1 = func_0x000190054710(uVar10);
    param_4 = dVar20;
    param_3 = uVar19;
    param_2 = uVar14;
  }
  auVar21 = func_0x00019008eb40(*(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningView))
  ;
  uVar14 = auVar21._8_8_;
  if (auVar21._0_8_ == *(long *)(param_5 + __OBJC_IVAR___NSPopover__positioningWindow)) {
    puVar1 = (undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRect);
    puVar2 = (undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRectReferenceRect);
    func_0x0001900457e0(*(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningView));
    uVar18 = puVar2[1];
    uVar19 = puVar2[2];
    dVar20 = (double)puVar2[3];
    uVar14 = func_0x00018b0f357c((int)*puVar2,
                                 *(undefined8 *)
                                  (param_5 +
                                  __OBJC_IVAR___NSPopover__positioningRectAutoresizingMask));
    *puVar1 = uVar14;
    puVar1[1] = uVar18;
    puVar1[2] = uVar19;
    puVar1[3] = dVar20;
    uVar14 = extraout_x1;
  }
  lStack_98 = 0;
  uVar16 = ((undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__contentSize))[1];
  uVar18 = func_0x00019000d0c0((int)*(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__contentSize),
                               uVar16,param_5,uVar14,&lStack_98);
  dStack_a8 = pdRam00000001e0171968[1];
  dStack_b0 = *pdRam00000001e0171968;
  func_0x00018a67feb8((int)uVar18,param_5,lStack_98,&dStack_b0);
  dVar17 = param_4;
  uVar8 = func_0x000190104e20((int)param_3,param_4,uVar19,dVar20);
  func_0x000190023ae0(param_5);
  dVar3 = (double)func_0x0001900425a0();
  dVar5 = dStack_a8;
  dVar4 = dStack_b0;
  uVar9 = func_0x000190104e00();
  auVar21 = func_0x000190042570(param_5);
  lVar13 = lStack_98;
  uVar14 = auVar21._8_8_;
  lVar11 = auVar21._0_8_;
  if (lVar11 == lStack_98) {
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
    auVar21 = func_0x000190042570(param_5);
    uVar14 = auVar21._8_8_;
    bVar6 = auVar21._0_8_ == -1;
    uVar15 = (uint)bVar6;
    if (bVar6 || (uVar9 & 1) != 0) goto LAB_18a67f388;
  }
  auVar21._4_4_ = -(uint)(dVar5 == 1.7976931348623157e+308);
  auVar21._0_4_ = -(uint)(dVar4 == 1.7976931348623157e+308);
  auVar21._8_4_ = -(uint)(dVar3 == 1.7976931348623157e+308);
  auVar21._12_4_ = -(uint)(dVar17 == 1.7976931348623157e+308);
  uVar15 = NEON_umaxv(auVar21,4);
  uVar15 = uVar15 & 1;
LAB_18a67f388:
  func_0x000190077ef0((int)uVar18,uVar16,uVar19,dVar20,uVar10,uVar14,0);
  if ((lVar11 != lVar13) || ((uVar8 & uVar9) == 0)) {
    func_0x000190073600(param_5,extraout_x1_00,lStack_98);
    func_0x000190023ae0(param_5);
    func_0x000190073620(SUB84(dVar4,0),dVar5);
    uVar9 = 0;
    if (lVar11 == lVar13) {
      uVar9 = uVar8;
    }
    if ((uVar9 & 1) == 0) {
      auVar21 = func_0x000190006b40(uVar10);
      func_0x000190088f90(auVar21._0_8_,auVar21._8_8_,0);
    }
  }
  if (uVar15 != 0) {
    func_0x000190023ae0(param_5);
    func_0x000190039e80();
  }
  uVar12 = func_0x000190104e10(param_1,param_2,param_3,param_4,uVar18,uVar16,uVar19,dVar20);
  if (((uVar12 & 1) == 0) && (lVar13 = func_0x000190044fe0(param_5), lVar13 == 2)) {
    __NSPopoverOverrideSemitransientPopoverClosing = 1;
  }
  func_0x00018b0dfadc(uVar10);
  return;
}

