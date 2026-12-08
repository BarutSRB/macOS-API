
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

void FUN_10007d1d0(undefined1 param_1 [16],undefined8 param_2,ID param_3)

{
  code *pcVar1;
  ulong unaff_x30;
  undefined8 extraout_d0;
  String SVar2;
  undefined1 auVar3 [16];
  
  objc_stub::windowID(param_3);
  SVar2 = (extension_Foundation)::Swift::String::__unconditionallyBridgeFromObjectiveC();
  objc_stub::location(param_3);
  objc_stub::fromTouch(param_3);
  auVar3 = FUN_1000147c0();
  FUN_10007ce28(auVar3._0_8_,auVar3._8_8_,extraout_d0,param_2,0);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x10007d264);
    (*pcVar1)();
  }
  _swift_bridgeObjectRelease(SVar2.bridgeObject);
  return;
}

