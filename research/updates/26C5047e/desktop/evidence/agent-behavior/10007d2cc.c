
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8
FUN_10007d2cc(long param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
             undefined8 param_5,undefined8 param_6,byte param_7)

{
  code *pcVar1;
  long lVar2;
  long lVar3;
  undefined8 uVar4;
  ulong unaff_x30;
  
  lVar2 = _swift_unknownObjectWeakLoadStrong(param_1 + 0x10);
  if (lVar2 == 0) {
    return 0;
  }
  lVar3 = _swift_unknownObjectWeakLoadStrong
                    (lVar2 + _TtC18WindowManagerAgent27AppKitApplicationConnection::delegate);
  if (lVar3 == 0) {
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x10007d404);
      (*pcVar1)();
    }
    return 0;
  }
  _swift_bridgeObjectRetain(param_3);
  FUN_100092c0c(lVar2,param_2,param_3,lVar2,&PTR_PTR_1005a37d0,param_4,param_5,param_6,param_7 & 1);
  _swift_unknownObjectRelease(lVar3);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x10007d3b8);
    (*pcVar1)();
  }
  uVar4 = _swift_bridgeObjectRelease(param_3);
  return uVar4;
}

