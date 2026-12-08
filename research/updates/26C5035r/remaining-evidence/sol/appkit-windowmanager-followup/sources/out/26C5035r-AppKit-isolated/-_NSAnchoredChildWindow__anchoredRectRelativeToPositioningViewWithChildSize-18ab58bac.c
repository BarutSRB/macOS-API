
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16]
__NSAnchoredChildWindow__anchoredRectRelativeToPositioningViewWithChildSize_18ab58bac
          (double param_1,undefined1 param_2 [16],double param_3,long param_4)

{
  undefined8 uVar1;
  undefined8 extraout_x1;
  undefined8 uVar2;
  double dVar3;
  undefined1 auVar4 [16];
  double dVar5;
  double dVar6;
  
  func_0x000190068430();
  uVar1 = func_0x000190108d50();
  uVar2 = *(undefined8 *)(param_4 + ___MergedGlobals);
  func_0x0001900457e0(uVar2);
  func_0x00019004afc0(uVar2,extraout_x1,0);
  dVar3 = (double)func_0x00019004b060(uVar1);
  dVar6 = *(double *)(param_4 + iRam00000001ed98b334);
  if ((*(ulong *)(param_4 + iRam00000001ed98b338) & 2) != 0) {
    param_1 = param_3;
  }
  dVar5 = *(double *)(param_4 + iRam00000001ed98b330);
  uVar2 = 0;
  func_0x000190108f10(uVar1);
  auVar4._8_8_ = uVar2;
  auVar4._0_8_ = (dVar3 + param_3 * dVar6) - param_1 * dVar5;
  return auVar4;
}

