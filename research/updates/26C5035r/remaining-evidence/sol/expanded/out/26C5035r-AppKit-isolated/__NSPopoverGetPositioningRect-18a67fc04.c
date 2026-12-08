
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] __NSPopoverGetPositioningRect_18a67fc04(long param_1,int param_2)

{
  int iVar1;
  long lVar2;
  ulong uVar3;
  long lVar4;
  double dVar5;
  undefined1 auVar6 [16];
  double dVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  
  dVar7 = *pdRam00000001e0171970;
  uVar8 = 0;
  lVar4 = *(long *)(param_1 + __OBJC_IVAR___NSPopover__positioningWindow);
  lVar2 = func_0x00019008eb40(*(undefined8 *)(param_1 + __OBJC_IVAR___NSPopover__positioningView));
  if (lVar2 == lVar4) {
    func_0x0001900457e0(*(undefined8 *)(param_1 + __OBJC_IVAR___NSPopover__positioningView));
    iVar1 = func_0x000190104e10();
    if ((iVar1 != 0) && (*(long *)(param_1 + __OBJC_IVAR___NSPopover__positioningView) != 0)) {
      func_0x000190003e00();
    }
    func_0x00018b0f3670(*(undefined8 *)(param_1 + __OBJC_IVAR___NSPopover__positioningView));
    auVar6 = func_0x000190104f70();
    uVar9 = auVar6._8_8_;
    dVar5 = auVar6._0_8_;
    auVar6 = func_0x000190104fa0();
    if ((auVar6._0_8_ & 1) != 0) goto LAB_18a67fdb8;
    dVar5 = (double)func_0x00019004afc0(dVar5,*(undefined8 *)
                                               (param_1 + __OBJC_IVAR___NSPopover__positioningView),
                                        auVar6._8_8_,0);
    dVar7 = (double)func_0x000190054710(lVar4);
    dVar5 = dVar5 + dVar7;
    uVar9 = 0;
    if (param_2 == 0) goto LAB_18a67fdb8;
    func_0x000190070990(lVar4);
    func_0x000190054710();
    auVar6 = func_0x000190104f70(dVar5);
    uVar8 = auVar6._8_8_;
    dVar7 = auVar6._0_8_;
    uVar3 = func_0x000190104e10();
    if ((uVar3 & 1) != 0) goto LAB_18a67fdb8;
  }
  dVar5 = dVar7;
  uVar9 = uVar8;
LAB_18a67fdb8:
  auVar6._8_8_ = uVar9;
  auVar6._0_8_ = dVar5;
  return auVar6;
}

