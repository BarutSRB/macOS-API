
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Removing unreachable block (ram,0x0001004302e8) */

void FUN_100430274(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                  undefined8 param_5,undefined8 param_6,undefined4 param_7,undefined4 param_8)

{
  int iVar1;
  Logger LVar2;
  long lVar3;
  undefined8 uVar4;
  Logger LVar5;
  OS_os_log *pOVar6;
  OS_os_log *pOVar7;
  undefined4 *puVar8;
  long lVar9;
  long extraout_x8;
  long unaff_x20;
  long lVar10;
  undefined1 auVar11 [16];
  undefined4 *local_90;
  OS_os_log *local_88;
  undefined8 local_80;
  undefined8 local_78;
  undefined4 local_70;
  undefined4 uStack_6c;
  undefined8 local_68;
  
  local_78 = param_6;
  local_70 = param_7;
  uStack_6c = param_8;
  LVar2 = os::Logger::typeMetadataAccessor();
  lVar9 = *(long *)(LVar2.unknown + -8);
  (*(code *)PTR____chkstk_darwin_1005dfbf0)(*(undefined8 *)(lVar9 + 0x40));
  lVar10 = (long)&local_90 - (extraout_x8 + 0xfU & 0xfffffffffffffff0);
  lVar3 = FUN_100428f70(param_1,param_2,param_3,param_4);
  if (lVar3 != 0) {
    if (DAT_100623600 != -1) {
      _swift_once(&DAT_100623600,FUN_1004535d8);
    }
    uVar4 = FUN_10002e138(LVar2.unknown,&DAT_100624bb8);
    (**(code **)(lVar9 + 0x10))(lVar10,uVar4,LVar2.unknown);
    LVar5.unknown = (undefined *)_swift_retain(lVar3);
    pOVar6 = os::Logger::get_logObject(LVar5);
    pOVar7 = pOVar6;
    static_(extension_in_os):__C.os_log_type_t.default.getter_:___C.os_log_type_t::_get_default();
    iVar1 = _os_log_type_enabled(pOVar6,(uint)pOVar7 & 0xff);
    if (iVar1 == 0) {
      (**(code **)(lVar9 + 8))(lVar10,LVar2.unknown);
      _swift_release(lVar3);
    }
    else {
      puVar8 = (undefined4 *)_swift_slowAlloc(0xc,0xffffffffffffffff);
      local_90 = puVar8;
      local_80 = _swift_slowAlloc(0x20,0xffffffffffffffff);
      *puVar8 = (int)DAT_1004a6ca8;
      local_88 = pOVar6;
      local_68 = local_80;
      auVar11 = FUN_10011df70();
      uVar4 = FUN_10000d94c(auVar11._0_8_,auVar11._8_8_,&local_68);
      _swift_bridgeObjectRelease(auVar11._8_8_);
      puVar8 = local_90;
      *(undefined8 *)(local_90 + 1) = uVar4;
      _swift_release(lVar3);
      __os_log_impl(0x100000000,local_88,(uint)pOVar7 & 0xff,
                    "handleClickDidEndOnDesktopBackgroundWindow \'%s;",puVar8,0xc);
      uVar4 = local_80;
      FUN_100032b94(local_80);
      _swift_slowDealloc(uVar4,0xffffffffffffffff,0xffffffffffffffff);
      _swift_slowDealloc(puVar8,0xffffffffffffffff,0xffffffffffffffff);
      (**(code **)(lVar9 + 8))(lVar10,LVar2.unknown);
    }
    lVar9 = _swift_unknownObjectWeakLoadStrong(unaff_x20 + 0x118);
    if (lVar9 != 0) {
      FUN_1003ddf74();
      _swift_unknownObjectRelease(lVar9);
    }
    _swift_release(lVar3);
  }
  return;
}

