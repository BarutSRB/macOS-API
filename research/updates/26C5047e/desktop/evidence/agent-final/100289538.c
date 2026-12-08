
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Removing unreachable block (ram,0x0001002895e0) */
/* WARNING: Removing unreachable block (ram,0x0001002896b4) */
/* WARNING: Removing unreachable block (ram,0x000100289580) */

void FUN_100289538(void)

{
  OS_os_log *pOVar1;
  code *pcVar2;
  undefined1 uVar3;
  undefined1 uVar4;
  bool bVar5;
  int iVar6;
  Logger LVar7;
  undefined8 uVar8;
  long lVar9;
  long lVar10;
  undefined8 uVar11;
  WindowManagerPreferences WVar12;
  Logger LVar13;
  OS_os_log *pOVar14;
  ulong uVar15;
  StaticString SVar16;
  __uint32 flags;
  undefined8 in_x5;
  long extraout_x8;
  undefined8 extraout_x8_00;
  long extraout_x8_01;
  undefined1 *extraout_x8_02;
  long extraout_x8_03;
  long extraout_x8_04;
  long extraout_x8_05;
  long extraout_x8_06;
  code *extraout_x8_07;
  code *extraout_x8_08;
  long extraout_x8_09;
  long extraout_x8_10;
  long extraout_x9;
  long extraout_x9_00;
  long extraout_x16;
  long extraout_x16_00;
  OS_os_log *unaff_x20;
  ulong uVar17;
  undefined2 *unaff_x24;
  ulong uVar18;
  long lVar19;
  undefined1 auVar20 [16];
  undefined1 auVar21 [16];
  String SVar22;
  long local_30;
  
  auVar20 = FUN_1000145bc();
  LVar7 = os::Logger::typeMetadataAccessor();
  FUN_100014068();
  (*(code *)PTR____chkstk_darwin_1005df3a0)(*(undefined8 *)(extraout_x8 + 0x40));
  FUN_1001b57f0();
  FUN_1000142f0();
  uVar8 = FUN_1001cbf78();
  FUN_100014068();
  (*(code *)PTR____chkstk_darwin_1005df3a0)(*(undefined8 *)(extraout_x8_01 + 0x40));
  FUN_1001b57f0();
  FUN_1000142f0();
  lVar9 = FUN_1001d7738();
  FUN_100014444();
  (*(code *)PTR____chkstk_darwin_1005df3a0)(*(undefined8 *)(extraout_x16_00 + 0x40));
  FUN_10001409c();
  lVar19 = extraout_x9 - extraout_x8_03;
  uVar18 = 0;
  FUN_10028b754();
  pOVar1 = unaff_x20 + extraout_x8_04;
  uVar17 = *(ulong *)(auVar20._0_8_ + 0x10);
  FUN_1000146d4();
  local_30 = extraout_x8_05;
  while( true ) {
    if (uVar17 == uVar18) {
      FUN_1000145a4(local_30,auVar20._8_8_);
      return;
    }
    if (uVar17 <= uVar18) break;
    lVar10 = FUN_1001e988c(0);
    FUN_100014068();
    uVar3 = 1;
    uVar4 = 1;
    uVar11 = FUN_10028b5bc(*(long *)(extraout_x8_06 + 0x48) * uVar18);
    iVar6 = _swift_getEnumCaseMultiPayload(uVar11,lVar10);
    if (iVar6 == 0) {
      uVar15 = _swift_isUniquelyReferenced_nonNull_native(local_30);
      if ((uVar15 & 1) == 0) {
        FUN_10021071c(*(undefined8 *)(local_30 + 0x10));
        local_30 = FUN_100128210();
      }
      FUN_10028b7c4();
      if ((bool)uVar4) {
        FUN_100224874();
        local_30 = FUN_100128210();
      }
      *(OS_os_log **)(local_30 + 0x10) = unaff_x20;
      uVar11 = FUN_10028b37c();
      FUN_10028b31c(uVar11,extraout_x9_00 + extraout_x8_09 * lVar10);
      FUN_10028b1c4(unaff_x24);
    }
    else {
      FUN_1000e37fc(pOVar1,1,lVar9);
      if (!(bool)uVar3) {
        FUN_10028b350();
        WVar12.unknown = (undefined *)FUN_10028b1c4(pOVar1,lVar19);
        unaff_x20 = (OS_os_log *)(lVar19 + *(int *)(lVar9 + 0x14));
        bVar5 = WindowManager::WindowManagerPreferences::get_enableStandardClickToShowDesktop
                          (WVar12);
        uVar4 = 0;
        if (bVar5) {
          if (*(long *)(*(long *)(lVar19 + *(int *)(lVar9 + 0x2c) + 8) + 0x10) == 0) {
            iVar6 = _swift_getEnumCaseMultiPayload(unaff_x24,lVar10);
            flags = (__uint32)in_x5;
            if (iVar6 == 1) {
              uVar3 = 0;
            }
            else {
              if (iVar6 != 2) {
                *(undefined4 *)(lVar19 + -8) = 0;
                *(undefined8 *)(lVar19 + -0x10) = 0x19b;
                SVar16.unknown = (undefined *)FUN_10028b7b0();
                SVar22.bridgeObject = (void *)0x2;
                SVar22.str = (char *)0xb;
                Swift::_assertionFailure
                          (SVar16,SVar22,(StaticString)0x2064696c61766e49,0xed00006574617473,flags);
                    /* WARNING: Does not return */
                pcVar2 = (code *)SoftwareBreakpoint(1,0x100289984);
                (*pcVar2)();
              }
              uVar3 = 1;
            }
            uVar4 = 1;
            *extraout_x8_02 = uVar3;
            _swift_storeEnumTagMultiPayload(extraout_x8_02,uVar8,0xd);
            uVar15 = _swift_isUniquelyReferenced_nonNull_native(local_30);
            if ((uVar15 & 1) == 0) {
              FUN_10021071c(*(undefined8 *)(local_30 + 0x10));
              local_30 = FUN_100128210();
            }
            FUN_10028b7c4();
            if ((bool)uVar4) {
              FUN_100224874();
              local_30 = FUN_100128210();
            }
            *(OS_os_log **)(local_30 + 0x10) = unaff_x20;
            FUN_10028b37c();
            FUN_10028b334(extraout_x8_10 * lVar10);
            uVar4 = FUN_10028b218(extraout_x8_02);
          }
          else {
            FUN_1000a44c8();
            if (!(bool)uVar3) {
              FUN_10028b368();
              FUN_10028b674();
              _swift_once();
            }
            FUN_10028b668(LVar7.unknown);
            uVar11 = FUN_10002e138();
            LVar13.unknown =
                 (undefined *)
                 (**(code **)(extraout_x16 + 0x10))(extraout_x8_00,uVar11,LVar7.unknown);
            unaff_x20 = os::Logger::get_logObject(LVar13);
            pOVar14 = unaff_x20;
            static_(extension_in_os):__C.os_log_type_t.default.getter_:___C.os_log_type_t::
            _get_default();
            iVar6 = _os_log_type_enabled(unaff_x20,(uint)pOVar14 & 0xff);
            if (iVar6 == 0) {
              FUN_10028b7e4();
              (*extraout_x8_08)();
              uVar4 = 0;
            }
            else {
              auVar21 = _swift_slowAlloc(2,0xffffffffffffffff);
              unaff_x24 = auVar21._0_8_;
              *unaff_x24 = 0;
              uVar11 = FUN_1000141c4(unaff_x24,auVar21._8_8_,(uint)pOVar14 & 0xff);
              in_x5 = 2;
              __os_log_impl(uVar11,unaff_x20);
              FUN_10008fb7c(unaff_x24);
              FUN_10028b7e4(0);
              uVar4 = (*extraout_x8_07)();
            }
          }
        }
        FUN_10028b3a4(uVar4);
        FUN_10028b174(lVar19);
      }
    }
    uVar18 = uVar18 + 1;
  }
                    /* WARNING: Does not return */
  pcVar2 = (code *)SoftwareBreakpoint(1,0x100289934);
  (*pcVar2)();
}

