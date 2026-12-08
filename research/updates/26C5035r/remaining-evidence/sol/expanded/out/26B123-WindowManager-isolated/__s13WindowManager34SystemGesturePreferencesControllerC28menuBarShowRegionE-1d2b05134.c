
undefined1  [16]
__s13WindowManager34SystemGesturePreferencesControllerC28menuBarShowRegionE_1d2b05134(void)

{
  int iVar1;
  long lVar2;
  long extraout_x8;
  long unaff_x20;
  undefined8 uVar4;
  undefined1 auVar3 [16];
  undefined8 uStack_60;
  undefined1 auStack_40 [32];
  
  iVar1 = func_0x0001d811e240();
  if (iVar1 != 0) {
    if (*(long *)(unaff_x20 + 0x10) == 0) {
      func_0x0001d2b0f43c();
    }
    else {
      func_0x0001d8042540();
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
        iVar1 = func_0x0001d2b0f3cc();
        if (iVar1 != 0) {
          uVar4 = 0;
          goto LAB_1d2b051a8;
        }
        goto LAB_1d2b051a4;
      }
    }
    func_0x0001d2a9ee64(auStack_40);
  }
LAB_1d2b051a4:
  auVar3 = func_0x0001d2b0f498();
  uVar4 = auVar3._8_8_;
  uStack_60 = auVar3._0_8_;
LAB_1d2b051a8:
  auVar3._8_8_ = uVar4;
  auVar3._0_8_ = uStack_60;
  return auVar3;
}

