
undefined8
__s13WindowManager34SystemGesturePreferencesControllerC05modalcD26MaximumPo_1d2b04474(void)

{
  int iVar1;
  long lVar2;
  long extraout_x8;
  long unaff_x20;
  undefined8 auStack_60 [4];
  undefined1 auStack_40 [32];
  
  iVar1 = func_0x0001d811e240();
  if (iVar1 != 0) {
    if (*(long *)(unaff_x20 + 0x10) == 0) {
      func_0x0001d2b0f43c();
    }
    else {
      func_0x0001d80425b0();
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
        iVar1 = func_0x0001d810a4a0(auStack_60,auStack_40,lRam00000001e01cada8 + 8,
                                    uRam00000001e01c9680,6);
        if (iVar1 == 0) {
          return 200;
        }
        return auStack_60[0];
      }
    }
    func_0x0001d2a9ee64(auStack_40);
  }
  return 200;
}

