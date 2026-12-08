
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* Function Stack Size: 0x18 bytes */

void _TtC18WindowManagerAgent27AppKitApplicationConnection::
     notifyClickDidEndOnDesktopBackgroundWindowWithInfo_(ID param_1,SEL param_2,ID param_3)

{
  code *pcVar1;
  ulong unaff_x30;
  
  FUN_10007d1d0(param_3);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x10007d2c8);
    (*pcVar1)();
  }
  return;
}

