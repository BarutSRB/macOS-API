
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16]
__s13WindowManager34SystemGesturePreferencesControllerC21campoHideStartTime_1d2b048c0(void)

{
  int iVar1;
  long lVar2;
  long extraout_x8;
  long unaff_x20;
  undefined1 auVar3 [16];
  ulong uStack_70;
  undefined1 auStack_50 [32];
  
  iVar1 = func_0x0001d811e240();
  if (iVar1 != 0) {
    if (*(long *)(unaff_x20 + 0x10) == 0) {
      func_0x0001d2b0f43c();
    }
    else {
      func_0x0001d8041f20();
      lVar2 = func_0x0001d81083b0();
      if (lVar2 == 0) {
        func_0x0001d2a9dcd4();
      }
      else {
        func_0x0001d2b0f454();
        func_0x0001d810a760();
      }
      func_0x0001d2b0f3fc();
      if (extraout_x8 != 0) {
        iVar1 = func_0x0001d2b0f39c();
        if (iVar1 != 0) goto LAB_1d2b0493c;
        goto LAB_1d2b04938;
      }
    }
    func_0x0001d2a9ee64(auStack_50);
  }
LAB_1d2b04938:
  uStack_70 = _UNK_1d2b2b3f0;
LAB_1d2b0493c:
  auVar3._8_8_ = 0;
  auVar3._0_8_ = uStack_70;
  return auVar3;
}

