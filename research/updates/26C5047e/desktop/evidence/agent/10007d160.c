
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* Function Stack Size: 0x18 bytes */

void _TtC18WindowManagerAgent27AppKitApplicationConnection::
     notifyClickDidEndOnDesktopBackgroundWindow_(ID param_1,SEL param_2,ID param_3)

{
  code *pcVar1;
  ulong unaff_x30;
  String SVar2;
  
  SVar2 = (extension_Foundation)::Swift::String::__unconditionallyBridgeFromObjectiveC();
  FUN_10007ce14(SVar2.str,SVar2.bridgeObject);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x10007d1cc);
    (*pcVar1)();
  }
  _swift_bridgeObjectRelease(SVar2.bridgeObject);
  return;
}

