
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Removing unreachable block (ram,0x000100092cd4) */
/* WARNING: Removing unreachable block (ram,0x000100092c70) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_100092c0c(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                  undefined8 param_5,undefined8 param_6,undefined8 param_7,undefined1 param_8)

{
  code *pcVar1;
  bool bVar2;
  int iVar3;
  Logger LVar4;
  Logger LVar5;
  OS_dispatch_queue *pOVar6;
  OS_dispatch_queue *pOVar7;
  undefined8 uVar8;
  long lVar9;
  long lVar10;
  OS_os_log *pOVar11;
  OS_os_log *pOVar12;
  undefined4 *puVar13;
  undefined8 *puVar14;
  undefined8 extraout_x1;
  undefined8 extraout_x8;
  long extraout_x8_00;
  long extraout_x8_01;
  long extraout_x8_02;
  long extraout_x8_03;
  long extraout_x9;
  code *extraout_x9_00;
  code *extraout_x9_01;
  long extraout_x16;
  long extraout_x16_00;
  undefined8 uVar15;
  long unaff_x20;
  long lVar16;
  undefined8 *unaff_x23;
  undefined1 auVar17 [16];
  byte in_stack_00000060;
  undefined1 auStack_60 [96];
  
  auVar17 = FUN_1000145bc();
  LVar4.unknown = auVar17._0_8_;
  LVar5 = os::Logger::typeMetadataAccessor();
  FUN_100014068();
  (*(code *)PTR____chkstk_darwin_1005dd468)(*(undefined8 *)(extraout_x8_00 + 0x40));
  FUN_10001409c();
  lVar16 = extraout_x9 - extraout_x8_01;
  Dispatch::DispatchPredicate::typeMetadataAccessor();
  FUN_100014068();
  (*(code *)PTR____chkstk_darwin_1005dd468)(*(undefined8 *)(extraout_x8_02 + 0x40));
  FUN_100099774();
  pOVar6 = (OS_dispatch_queue *)FUN_1000146f8();
  pOVar7 = (extension_Dispatch)::__C::OS_dispatch_queue::get_main(pOVar6);
  *unaff_x23 = pOVar7;
  FUN_10009978c(extraout_x16_00);
  (*extraout_x9_00)();
  bVar2 = Dispatch::_dispatchPreconditionTest((DispatchPredicate)(__int8)unaff_x23);
  (**(code **)(extraout_x16_00 + 8))();
  if (!bVar2) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(1,0x100092fbc);
    (*pcVar1)();
  }
  uVar8 = FUN_10008f3fc();
  lVar9 = _swift_initStackObject(uVar8,auStack_60);
  uVar8 = FUN_100099d64(_DAT_1004ab700);
  *(undefined8 *)(lVar9 + 0x38) = uVar8;
  *(undefined **)(lVar9 + 0x20) = LVar4.unknown;
  *(undefined **)(lVar9 + 0x58) = &DAT_1005a40a0;
  FUN_10008fe74(&DAT_1005a3f18);
  lVar10 = _swift_allocObject();
  *(long *)(lVar9 + 0x40) = lVar10;
  *(long *)(lVar10 + 0x10) = auVar17._8_8_;
  *(undefined8 *)(lVar10 + 0x18) = param_3;
  *(undefined8 *)(lVar10 + 0x20) = param_4;
  *(undefined8 *)(lVar10 + 0x28) = param_5;
  _swift_setDeallocating(lVar9);
  _swift_bridgeObjectRetain(param_3);
  _swift_unknownObjectRetain(param_4);
  FUN_100083e1c();
  bVar2 = LVar4.unknown
          [_TtC18WindowManagerAgent27AppKitApplicationConnection::
           cachedHasDesktopWindowOwnerEntitlement] == '\x01';
  if (bVar2) {
    FUN_100099a50();
    lVar9 = _swift_unknownObjectWeakLoadStrong(unaff_x20 + extraout_x8_03);
    if (lVar9 != 0) {
      uVar15 = *(undefined8 *)(unaff_x20 + extraout_x8_03 + 8);
      uVar8 = _swift_getObjectType();
      *(undefined8 *)(lVar16 + -0x18) = uVar8;
      *(undefined8 *)(lVar16 + -0x10) = uVar15;
      *(byte *)(lVar16 + -0x1f) = in_stack_00000060 & 1;
      *(undefined1 *)(lVar16 + -0x20) = param_8;
      FUN_100099888();
      *(undefined8 *)(lVar16 + -0x28) = param_7;
      *(undefined8 *)(lVar16 + -0x30) = param_6;
      (*extraout_x9_01)(unaff_x20,extraout_x1,LVar4.unknown);
      _swift_unknownObjectRelease(lVar9);
    }
  }
  else {
    FUN_10008f718();
    if (!bVar2) {
      FUN_10008f248();
      _swift_once();
    }
    FUN_10008fdd0();
    uVar8 = FUN_10002e138(LVar5.unknown);
    (**(code **)(extraout_x16 + 0x10))(lVar16,uVar8,LVar5.unknown);
    pOVar11 = os::Logger::get_logObject(LVar4);
    pOVar12 = pOVar11;
    static_(extension_in_os):__C.os_log_type_t.default.getter_:___C.os_log_type_t::_get_default();
    iVar3 = _os_log_type_enabled(pOVar11,(uint)pOVar12 & 0xff);
    if (iVar3 == 0) {
      (**(code **)(extraout_x16 + 8))(lVar16,LVar5.unknown);
    }
    else {
      puVar13 = (undefined4 *)FUN_100099ee8();
      puVar14 = (undefined8 *)_swift_slowAlloc(8,0xffffffffffffffff);
      *puVar13 = (int)DAT_1004a71a0;
      *(undefined **)(puVar13 + 1) = LVar4.unknown;
      *puVar14 = LVar4.unknown;
      uVar8 = FUN_1000141c4();
      __os_log_impl(uVar8,pOVar11,(uint)pOVar12 & 0xff,
                    "Deny notifyClickDidEndOnDesktopBackgroundWindow for %@, missing entitlement ",
                    puVar13,0xc);
      FUN_10008f458();
      FUN_100013e80(puVar14);
      FUN_10008fb7c(puVar14);
      FUN_10008fb7c(puVar13);
      (**(code **)(extraout_x16 + 8))(lVar16,LVar5.unknown);
    }
  }
  FUN_1000145a4(extraout_x8);
  return;
}

