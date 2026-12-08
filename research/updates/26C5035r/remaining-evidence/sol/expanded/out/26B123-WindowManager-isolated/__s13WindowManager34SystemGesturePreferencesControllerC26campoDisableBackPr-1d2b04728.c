
ulong __s13WindowManager34SystemGesturePreferencesControllerC26campoDisableBackPr_1d2b04728(void)

{
  ulong uVar1;
  long lVar2;
  long extraout_x8;
  long unaff_x20;
  byte bStack_60;
  undefined1 auStack_40 [32];
  
  uVar1 = func_0x0001d811e240();
  if ((int)uVar1 != 0) {
    if (*(long *)(unaff_x20 + 0x10) == 0) {
      func_0x0001d2b0f43c();
    }
    else {
      func_0x0001d8041f00();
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
        uVar1 = func_0x0001d2b0f40c();
        if ((int)uVar1 == 0) {
          return uVar1;
        }
        return (ulong)bStack_60;
      }
    }
    func_0x0001d2a9ee64(auStack_40);
    uVar1 = 0;
  }
  return uVar1;
}

