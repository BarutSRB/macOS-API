
undefined1  [16]
__s13WindowManager34SystemGesturePreferencesControllerC38showDesktopReferen_1d2b05804(void)

{
  char in_NG;
  undefined1 in_ZR;
  char in_OV;
  int iVar1;
  long lVar2;
  ulong uVar3;
  long extraout_x8;
  long unaff_x20;
  undefined1 auVar4 [16];
  undefined1 auStack_40 [32];
  
  iVar1 = func_0x0001d811e240();
  if (iVar1 != 0) {
    if (*(long *)(unaff_x20 + 0x10) == 0) {
      func_0x0001d2b0f43c();
    }
    else {
      func_0x0001d8042710();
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
        uVar3 = func_0x0001d2b0f39c();
        if (((uVar3 & 1) != 0) && (auVar4 = func_0x0001d2b0f48c(), !(bool)in_ZR && in_NG == in_OV))
        {
          return auVar4;
        }
        goto LAB_1d2b05878;
      }
    }
    func_0x0001d2a9ee64(auStack_40);
  }
LAB_1d2b05878:
  return ZEXT816(0x3ff0000000000000);
}

