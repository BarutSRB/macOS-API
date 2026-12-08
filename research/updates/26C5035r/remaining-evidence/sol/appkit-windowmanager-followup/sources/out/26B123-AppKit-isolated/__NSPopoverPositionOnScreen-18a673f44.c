
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __NSPopoverPositionOnScreen_18a673f44
               (undefined4 param_1,undefined8 param_2,undefined8 param_3,double param_4,long param_5
               )

{
  undefined8 *puVar1;
  double dVar2;
  double dVar3;
  double dVar4;
  bool bVar5;
  int iVar6;
  uint uVar7;
  uint uVar8;
  undefined8 uVar9;
  long lVar10;
  long lVar11;
  ulong uVar12;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  undefined8 uVar13;
  undefined8 extraout_x1_02;
  uint uVar14;
  undefined8 uVar15;
  undefined8 uVar16;
  double dVar17;
  undefined8 uVar18;
  double dVar19;
  undefined1 auVar20 [16];
  double dStack_b0;
  double dStack_a8;
  long lStack_98;
  
  if (param_5 == 0) {
    return;
  }
  if ((*(byte *)(param_5 + __OBJC_IVAR___NSPopover__flags + 1) >> 6 & 1) != 0) {
    return;
  }
  uVar9 = func_0x0001900239f0(param_5);
  uVar15 = param_2;
  uVar18 = param_3;
  dVar19 = param_4;
  iVar6 = func_0x000190108f70(param_1);
  uVar13 = extraout_x1;
  if (iVar6 != 0) {
    param_1 = func_0x000190054450(uVar9);
    uVar13 = extraout_x1_00;
    param_4 = dVar19;
    param_3 = uVar18;
    param_2 = uVar15;
  }
  if ((*(byte *)(param_5 + __OBJC_IVAR___NSPopover__flags) >> 1 & 1) != 0) {
    lVar10 = func_0x00019008e700(*(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningView)
                                );
    auVar20 = func_0x0001900239f0(param_5);
    uVar13 = auVar20._8_8_;
    if (lVar10 == auVar20._0_8_) {
      puVar1 = (undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__positioningRect);
      uVar13 = func_0x0001900455b0(*(undefined8 *)
                                    (param_5 + __OBJC_IVAR___NSPopover__positioningView));
      *puVar1 = uVar13;
      puVar1[1] = uVar15;
      puVar1[2] = uVar18;
      puVar1[3] = dVar19;
      uVar13 = extraout_x1_01;
    }
  }
  lStack_98 = 0;
  uVar16 = ((undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__contentSize))[1];
  uVar15 = func_0x00019000d050((int)*(undefined8 *)(param_5 + __OBJC_IVAR___NSPopover__contentSize),
                               uVar16,param_5,uVar13,&lStack_98);
  dStack_a8 = pdRam00000001e0171968[1];
  dStack_b0 = *pdRam00000001e0171968;
  func_0x00018a674c6c((int)uVar15,param_5,lStack_98,&dStack_b0);
  dVar17 = param_4;
  uVar7 = func_0x000190108df0((int)param_3,param_4,uVar18,dVar19);
  func_0x0001900239f0(param_5);
  dVar2 = (double)func_0x000190042370();
  dVar4 = dStack_a8;
  dVar3 = dStack_b0;
  uVar8 = func_0x000190108dd0();
  auVar20 = func_0x000190042340(param_5);
  lVar10 = lStack_98;
  uVar13 = auVar20._8_8_;
  lVar11 = auVar20._0_8_;
  if (lVar11 == lStack_98) {
    if ((uVar8 & 1) != 0) {
      uVar14 = 0;
      goto LAB_18a67414c;
    }
  }
  else {
    if (lStack_98 == -1) {
      uVar14 = 1;
      goto LAB_18a67414c;
    }
    auVar20 = func_0x000190042340(param_5);
    uVar13 = auVar20._8_8_;
    bVar5 = auVar20._0_8_ == -1;
    uVar14 = (uint)bVar5;
    if (bVar5 || (uVar8 & 1) != 0) goto LAB_18a67414c;
  }
  auVar20._4_4_ = -(uint)(dVar4 == 1.7976931348623157e+308);
  auVar20._0_4_ = -(uint)(dVar3 == 1.7976931348623157e+308);
  auVar20._8_4_ = -(uint)(dVar2 == 1.7976931348623157e+308);
  auVar20._12_4_ = -(uint)(dVar17 == 1.7976931348623157e+308);
  uVar14 = NEON_umaxv(auVar20,4);
  uVar14 = uVar14 & 1;
LAB_18a67414c:
  func_0x000190077bb0((int)uVar15,uVar16,uVar18,dVar19,uVar9,uVar13,0);
  if ((lVar11 != lVar10) || ((uVar7 & uVar8) == 0)) {
    func_0x0001900732f0(param_5,extraout_x1_02,lStack_98);
    func_0x0001900239f0(param_5);
    func_0x000190073310(SUB84(dVar3,0),dVar4);
    uVar8 = 0;
    if (lVar11 == lVar10) {
      uVar8 = uVar7;
    }
    if ((uVar8 & 1) == 0) {
      auVar20 = func_0x000190006b10(uVar9);
      func_0x000190088b70(auVar20._0_8_,auVar20._8_8_,0);
    }
  }
  if (uVar14 != 0) {
    func_0x0001900239f0(param_5);
    func_0x000190039c70();
  }
  uVar12 = func_0x000190108de0(param_1,param_2,param_3,param_4,uVar15,uVar16,uVar18,dVar19);
  if (((uVar12 & 1) == 0) && (lVar10 = func_0x000190044db0(param_5), lVar10 == 2)) {
    __NSPopoverOverrideSemitransientPopoverClosing = 1;
  }
  func_0x00018afe79c8(uVar9);
  return;
}

