
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Removing unreachable block (ram,0x0001002dd27c) */
/* WARNING: Removing unreachable block (ram,0x0001002dd4cc) */
/* WARNING: Removing unreachable block (ram,0x0001002dd200) */

void FUN_1002dd1bc(void)

{
  ulong uVar1;
  OS_os_log OVar2;
  code *pcVar3;
  bool bVar4;
  undefined1 uVar5;
  int iVar6;
  int iVar7;
  Logger LVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  long lVar11;
  long lVar12;
  long lVar13;
  undefined8 uVar14;
  Logger LVar15;
  OS_os_log *pOVar16;
  OS_os_log *pOVar17;
  undefined8 uVar18;
  ulong uVar19;
  long lVar20;
  __CocoaSet _Var21;
  Hasher HVar22;
  ulong uVar23;
  ulong uVar24;
  ulong uVar25;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  _ArrayBuffer _Var26;
  Hasher extraout_x1_02;
  long extraout_x8;
  undefined8 extraout_x8_00;
  long extraout_x8_01;
  undefined8 *extraout_x8_02;
  long extraout_x8_03;
  undefined8 extraout_x8_04;
  long extraout_x8_05;
  long extraout_x8_06;
  long lVar27;
  long extraout_x8_07;
  code *extraout_x8_08;
  long extraout_x8_09;
  code *extraout_x8_10;
  undefined8 uVar28;
  code *extraout_x8_11;
  code *extraout_x8_12;
  long extraout_x8_13;
  ulong extraout_x8_14;
  long extraout_x9;
  byte *extraout_x9_00;
  long extraout_x9_01;
  long extraout_x9_02;
  long lVar29;
  long extraout_x10;
  long extraout_x10_00;
  long extraout_x10_01;
  long extraout_x12;
  long extraout_x12_00;
  long extraout_x16;
  long extraout_x16_00;
  long extraout_x16_01;
  long extraout_x16_02;
  long extraout_x16_03;
  long extraout_x16_04;
  undefined8 extraout_x16_05;
  undefined8 extraout_x16_06;
  undefined8 extraout_x16_07;
  undefined8 extraout_x16_08;
  long unaff_x20;
  long unaff_x21;
  _ArrayBuffer _Var30;
  long lVar31;
  long lVar32;
  undefined8 unaff_x25;
  ulong *puVar33;
  char *pcVar34;
  long unaff_x28;
  ulong uVar35;
  undefined1 auVar36 [16];
  undefined1 uStack0000000000000030;
  OS_os_log *local_10;
  
  FUN_1000145bc();
  FUN_100033864();
  LVar8 = os::Logger::typeMetadataAccessor();
  FUN_100014068();
  (*(code *)PTR____chkstk_darwin_1005df518)(*(undefined8 *)(extraout_x8 + 0x40));
  FUN_100014104();
  FUN_1002ec470();
  (*(code *)PTR____chkstk_darwin_1005df518)();
  FUN_1000144f0();
  FUN_1000142f0();
  uVar9 = FUN_1001cbf78();
  FUN_100014068();
  (*(code *)PTR____chkstk_darwin_1005df518)(*(undefined8 *)(extraout_x8_01 + 0x40));
  FUN_100014104();
  puVar33 = (ulong *)(extraout_x9 - extraout_x12);
  (*(code *)PTR____chkstk_darwin_1005df518)();
  FUN_1000144f0();
  FUN_1000142f0();
  uVar10 = FUN_1002a4478();
  FUN_100014444();
  (*(code *)PTR____chkstk_darwin_1005df518)(*(undefined8 *)(extraout_x16_01 + 0x40));
  FUN_1001b57f0();
  lVar11 = FUN_1002ebcd8();
  FUN_100014444();
  FUN_1000144fc();
  (*(code *)PTR____chkstk_darwin_1005df518)();
  FUN_10006c8dc();
  FUN_1000142f0();
  FUN_1002a4320();
  FUN_100014460();
  (*(code *)PTR____chkstk_darwin_1005df518)(*(undefined8 *)(extraout_x16_02 + 0x40));
  FUN_1000140d0();
  FUN_10001424c();
  (*(code *)PTR____chkstk_darwin_1005df518)();
  pcVar34 = (char *)(extraout_x8_03 - extraout_x12_00);
  lVar12 = FUN_1001d7738(0);
  FUN_100014444();
  (*(code *)PTR____chkstk_darwin_1005df518)(*(undefined8 *)(extraout_x16_03 + 0x40));
  FUN_10001409c();
  lVar31 = extraout_x9_01 - extraout_x8_05;
  FUN_1002ebef4();
  FUN_1002ec1ec();
  lVar13 = FUN_1002e9f80();
  iVar7 = *(int *)(lVar13 + 0x28);
  iVar6 = FUN_100013cb0(unaff_x28 + iVar7,1,lVar12);
  pOVar16 = (OS_os_log *)PTR___swiftEmptyArrayStorage_1005dc2c8;
  local_10 = (OS_os_log *)PTR___swiftEmptyArrayStorage_1005dc2c8;
  if (iVar6 != 1) {
    FUN_1002eb964();
    FUN_1002eadbc(unaff_x28 + iVar7,lVar31);
    lVar13 = 0;
    FUN_1002ebec8();
    local_10 = pOVar16;
    uVar1 = unaff_x20 + extraout_x8_06;
    FUN_1002ec0d4();
    uVar14 = FUN_1002ebb30();
    lVar29 = *(long *)(unaff_x21 + 0x10);
    uVar35 = uVar1;
LAB_1002dd498:
    if (lVar13 != lVar29) {
      uVar14 = FUN_1001e988c(0);
      FUN_100014068(uVar14,uVar14);
      FUN_1001f180c();
      lVar27 = *(long *)(extraout_x16_04 + 0x48) * lVar13;
      lVar13 = lVar13 + 1;
      iVar7 = FUN_1002ec36c(lVar27);
      if (iVar7 == 0) {
        uVar19 = _swift_isUniquelyReferenced_nonNull_native(local_10);
        if ((uVar19 & 1) == 0) {
          FUN_10021071c(*(undefined8 *)(local_10 + 0x10));
          local_10 = (OS_os_log *)FUN_100128210();
        }
        lVar27 = *(ulong *)(local_10 + 0x10) + 1;
        if (*(ulong *)(local_10 + 0x18) >> 1 <= *(ulong *)(local_10 + 0x10)) {
          uVar14 = FUN_1000ca7b8();
          FUN_10021a96c(uVar14,lVar27);
          local_10 = (OS_os_log *)FUN_100128210();
        }
        *(long *)(local_10 + 0x10) = lVar27;
        FUN_100228414(*(undefined1 *)(extraout_x16_00 + 0x50));
        FUN_1002eba60(*(undefined8 *)(extraout_x10 + 0x48));
        FUN_1002eb930();
        uVar14 = FUN_1002eadbc(pOVar16);
      }
      else {
        uVar5 = iVar7 == 1;
        if ((bool)uVar5) {
          FUN_1002ec7b4();
          if (extraout_x8_07 == 0) {
            if (*(char *)(extraout_x9_02 + 8) == '\x01') {
              OVar2 = *pOVar16;
              uVar28 = *(undefined8 *)(pOVar16 + 8);
              pOVar16 = (OS_os_log *)&DAT_1004cf910;
              FUN_1000d5cc0(uVar35,extraout_x8_04,&DAT_100610a00,&DAT_1004cf910);
              FUN_1002ec544((long)*(int *)(lVar11 + 0x2c));
              FUN_1003ec978(pcVar34,extraout_x8_04);
              FUN_100013e80(extraout_x8_04,&DAT_100610a00,&DAT_1004cf910);
              _swift_storeEnumTagMultiPayload(extraout_x8_03,uVar10,9);
              uVar14 = FUN_1002a1000(extraout_x8_03);
              FUN_1001ed8a0();
              FUN_1002eb97c();
              FUN_1002eae5c(extraout_x8_03);
              uVar18 = FUN_1002dad7c(uVar14);
              _swift_bridgeObjectRelease(uVar14);
              FUN_10016d044(uVar18);
              FUN_1000d5cc0(uVar35,extraout_x8_04,&DAT_100610a00,&DAT_1004cf910);
              FUN_1002ec544((long)*(int *)(lVar11 + 0x2c));
              FUN_1003ec978(extraout_x9_00,extraout_x8_04);
              FUN_100013e80(extraout_x8_04,&DAT_100610a00,&DAT_1004cf910);
              if ((*extraout_x9_00 & (byte)OVar2) == 1) {
                *extraout_x8_02 = uVar28;
                extraout_x8_02[1] = 0;
                *(undefined2 *)(extraout_x8_02 + 2) = 0x1000;
                extraout_x8_02[3] = uVar28;
                FUN_1002eca58(&uStack0000000000000030);
                _swift_retain_n(uVar28,2);
                uVar19 = _swift_isUniquelyReferenced_nonNull_native(local_10);
                if ((uVar19 & 1) == 0) {
                  FUN_10021071c(*(undefined8 *)(local_10 + 0x10));
                  local_10 = (OS_os_log *)FUN_100128210();
                }
                FUN_1002ec7c8();
                uVar19 = *(ulong *)(local_10 + 0x10);
                pOVar16 = (OS_os_log *)(uVar19 + 1);
                if (*(ulong *)(local_10 + 0x18) >> 1 <= uVar19) {
                  uVar14 = FUN_1000ca7b8();
                  FUN_10021a96c(uVar14,pOVar16);
                  local_10 = (OS_os_log *)FUN_100128210();
                }
                *(OS_os_log **)(local_10 + 0x10) = pOVar16;
                FUN_100228414(*(undefined1 *)(extraout_x16_00 + 0x50));
                FUN_1002eb948(*(long *)(extraout_x10_00 + 0x48) * uVar19);
                FUN_1002eb848(extraout_x8_02);
                FUN_1002eb9c4();
                FUN_1002eae5c(extraout_x9_00,extraout_x16_05);
                uVar14 = FUN_1002ec338();
                uVar14 = FUN_1002eae5c(uVar14,pOVar16);
              }
              else if (*pcVar34 == '\x01') {
                if ((*extraout_x9_00 & 1) == 0) {
                  _swift_bridgeObjectRetain(*(undefined8 *)(unaff_x28 + 0x98));
                  pOVar16 = (OS_os_log *)FUN_100081d18();
                  _Var30.unknown = *(undefined **)(lVar31 + *(int *)(lVar12 + 0x1c));
                  uVar19 = thunk_FUN_100003618(_Var30.unknown);
                  uVar35 = uVar1;
                  if (uVar19 != 0) {
                    FUN_10011db24(0);
                    do {
                      bVar4 = SBORROW8(uVar19,1);
                      uVar19 = uVar19 - 1;
                      if (bVar4) {
                    /* WARNING: Does not return */
                        pcVar3 = (code *)SoftwareBreakpoint(1,0x1002dde6c);
                        (*pcVar3)();
                      }
                      if (((ulong)_Var30.unknown & 0xc000000000000001) == 0) {
                        if ((long)uVar19 < 0) {
                    /* WARNING: Does not return */
                          pcVar3 = (code *)SoftwareBreakpoint(1,0x1002dde70);
                          (*pcVar3)();
                        }
                        if (*(ulong *)(((ulong)_Var30.unknown & 0xffffffffffffff8) + 0x10) <= uVar19
                           ) {
                    /* WARNING: Does not return */
                          pcVar3 = (code *)SoftwareBreakpoint(1,0x1002dde74);
                          (*pcVar3)();
                        }
                        uVar25 = *(ulong *)(_Var30.unknown + uVar19 * 8 + 0x20);
                        _swift_retain(uVar25);
                        _Var26.unknown = extraout_x1_02.unknown;
                      }
                      else {
                        uVar25 = uVar19;
                        _Var26.unknown = _Var30.unknown;
                        Swift::_ArrayBuffer::__getElementSlowPath(uVar19,_Var30);
                      }
                      if (((ulong)pOVar16 & 0xc000000000000001) == 0) {
                        if (*(long *)(pOVar16 + 0x10) == 0) {
LAB_1002ddcf4:
                          _swift_release(uVar25);
                          FUN_1002ec7c8();
                          goto LAB_1002ddd08;
                        }
                        Swift::Hasher::init(*(__int64 *)(pOVar16 + 0x28));
                        HVar22.unknown = *(undefined **)(uVar25 + 0x10);
                        Swift::Hasher::_combine((__uint64)HVar22.unknown,(Hasher)_Var26.unknown);
                        Swift::Hasher::_finalize(HVar22);
                        uVar23 = FUN_1000602d8(pOVar16[0x20]);
                        uVar35 = ~extraout_x8_14;
                        do {
                          uVar23 = uVar23 & uVar35;
                          if ((*(ulong *)(pOVar16 + (uVar23 >> 3 & 0xffffffffffffff8) + 0x38) >>
                               (uVar23 & 0x3f) & 1) == 0) goto LAB_1002ddcf4;
                          uVar24 = FUN_10011ce5c(*(undefined8 *)
                                                  (*(long *)(pOVar16 + 0x30) + uVar23 * 8),uVar25);
                          uVar23 = uVar23 + 1;
                        } while ((uVar24 & 1) == 0);
                        _swift_release(uVar25);
                        FUN_1002ec7c8();
                      }
                      else {
                        _Var21.unknown = (undefined *)_swift_retain(uVar25);
                        bVar4 = Swift::__CocoaSet::_contains(_Var21);
                        FUN_1002ec920();
                        _swift_release_n();
                        if (!bVar4) {
LAB_1002ddd08:
                          if (((ulong)_Var30.unknown & 0xc000000000000001) == 0) {
                            _swift_bridgeObjectRelease(pOVar16);
                            uVar19 = *(ulong *)(_Var30.unknown + uVar19 * 8 + 0x20);
                            _swift_retain(uVar19);
                          }
                          else {
                            Swift::_ArrayBuffer::__getElementSlowPath(uVar19,_Var30);
                            _swift_bridgeObjectRelease(pOVar16);
                          }
                          *puVar33 = uVar19;
                          puVar33[1] = 0;
                          *(undefined2 *)(puVar33 + 2) = 0x1000;
                          puVar33[3] = uVar19;
                          FUN_1002eca58(&uStack0000000000000030);
                          FUN_1002ec5c8();
                          _swift_retain_n();
                          uVar25 = _swift_isUniquelyReferenced_nonNull_native(local_10);
                          pOVar16 = local_10;
                          if ((uVar25 & 1) == 0) {
                            FUN_10021071c(*(undefined8 *)(local_10 + 0x10));
                            pOVar16 = (OS_os_log *)FUN_100128210();
                          }
                          uVar25 = *(ulong *)(pOVar16 + 0x10);
                          if (*(ulong *)(pOVar16 + 0x18) >> 1 <= uVar25) {
                            uVar14 = FUN_1000ca7b8();
                            pOVar16 = (OS_os_log *)FUN_100128210(uVar14,uVar25 + 1,1,pOVar16);
                          }
                          *(ulong *)(pOVar16 + 0x10) = uVar25 + 1;
                          FUN_1002eba38(*(undefined1 *)(extraout_x16_00 + 0x50));
                          FUN_1002eb948(*(long *)(extraout_x10_01 + 0x48) * uVar25);
                          FUN_1002eb848(puVar33);
                          _swift_release(uVar19);
                          FUN_1002eae5c(extraout_x9_00,FUN_1002a4320);
                          uVar14 = FUN_1002ec338();
                          uVar14 = FUN_1002eae5c(uVar14,FUN_1002a4320);
                          local_10 = pOVar16;
                          goto LAB_1002dd498;
                        }
                      }
                    } while (uVar19 != 0);
                  }
                  _swift_bridgeObjectRelease(pOVar16);
                  FUN_1002eb9c4();
                  FUN_1002eae5c(extraout_x9_00,extraout_x16_08);
                  uVar14 = FUN_1002ec338();
                  uVar14 = FUN_1002eae5c(uVar14,pOVar16);
                }
                else {
                  FUN_1002eb9c4();
                  FUN_1002eae5c(extraout_x9_00,extraout_x16_06);
                  uVar14 = FUN_1002ec338();
                  uVar14 = FUN_1002eae5c(uVar14,&DAT_1004cf910);
                  uVar35 = uVar1;
                }
              }
              else {
                FUN_1002eb9c4();
                FUN_1002eae5c(extraout_x9_00,extraout_x16_07);
                FUN_1002eae5c(pcVar34,&DAT_1004cf910);
                uVar14 = FUN_1002ec7c8();
              }
            }
            else {
              lVar20 = FUN_1002daba8(0);
              uVar19 = *(ulong *)(lVar20 + 0x10);
              lVar32 = *(long *)(local_10 + 0x10);
              lVar27 = lVar32 + uVar19;
              if (SCARRY8(lVar32,uVar19)) {
                    /* WARNING: Does not return */
                pcVar3 = (code *)SoftwareBreakpoint(1,0x1002dde5c);
                (*pcVar3)();
              }
              uVar14 = _swift_isUniquelyReferenced_nonNull_native(local_10);
              if (((int)uVar14 == 0) ||
                 (uVar25 = *(ulong *)(local_10 + 0x18) >> 1, pOVar16 = local_10,
                 (long)uVar25 < lVar27)) {
                if (lVar32 <= lVar27) {
                  lVar32 = lVar27;
                }
                pOVar16 = (OS_os_log *)FUN_100128210(uVar14,lVar32,1,local_10);
                uVar25 = *(ulong *)(pOVar16 + 0x18) >> 1;
              }
              if (*(long *)(lVar20 + 0x10) == 0) {
                uVar14 = _swift_bridgeObjectRelease(lVar20);
                if (uVar19 != 0) {
                    /* WARNING: Does not return */
                  pcVar3 = (code *)SoftwareBreakpoint(1,0x1002dde60);
                  (*pcVar3)();
                }
              }
              else {
                if (uVar25 - *(long *)(pOVar16 + 0x10) < uVar19) {
                    /* WARNING: Does not return */
                  pcVar3 = (code *)SoftwareBreakpoint(1,0x1002dde64);
                  (*pcVar3)();
                }
                uVar14 = FUN_1002ec1f8((ulong)*(byte *)(extraout_x16_00 + 0x50) + 0x20 &
                                       ((ulong)*(byte *)(extraout_x16_00 + 0x50) ^
                                       0xffffffffffffffff));
                _swift_arrayInitWithCopy(uVar14,lVar20 + extraout_x8_13,uVar19,uVar9);
                uVar14 = _swift_bridgeObjectRelease(lVar20);
                if (uVar19 != 0) {
                  if (SCARRY8(*(long *)(pOVar16 + 0x10),uVar19)) {
                    /* WARNING: Does not return */
                    pcVar3 = (code *)SoftwareBreakpoint(1,0x1002dde68);
                    (*pcVar3)();
                  }
                  *(ulong *)(pOVar16 + 0x10) = *(long *)(pOVar16 + 0x10) + uVar19;
                }
              }
              local_10 = pOVar16;
            }
          }
          else {
            FUN_1000a44c8();
            if (!(bool)uVar5) {
              FUN_10028b368();
              FUN_10028b674();
              _swift_once();
            }
            FUN_10028b668(LVar8.unknown);
            FUN_1002ec320();
            LVar15.unknown =
                 (undefined *)
                 (**(code **)(extraout_x16 + 0x10))(extraout_x8_00,extraout_x1_00,LVar8.unknown);
            pOVar16 = os::Logger::get_logObject(LVar15);
            pOVar17 = pOVar16;
            static_(extension_in_os):__C.os_log_type_t.default.getter_:___C.os_log_type_t::
            _get_default();
            iVar7 = _os_log_type_enabled(pOVar16,(uint)pOVar17 & 0xff);
            if (iVar7 == 0) {
              FUN_1002ec7a8();
              FUN_100099adc();
              (*extraout_x8_11)();
              uVar14 = 0;
            }
            else {
              auVar36 = _swift_slowAlloc(2,0xffffffffffffffff);
              *auVar36._0_8_ = 0;
              uVar14 = FUN_1000141c4(auVar36._0_8_,auVar36._8_8_,(uint)pOVar17 & 0xff);
              __os_log_impl(uVar14,pOVar16);
              FUN_1002ec110();
              FUN_1002ec7a8(0);
              FUN_100099adc();
              uVar14 = (*extraout_x8_08)();
            }
          }
        }
        else {
          FUN_1002ec7b4();
          if (extraout_x8_09 == 0) {
            _swift_storeEnumTagMultiPayload(extraout_x8_03,uVar10,10);
            pOVar16 = (OS_os_log *)FUN_1002a1000(extraout_x8_03);
            FUN_1001ed8a0();
            FUN_1002eb97c();
            FUN_1002eae5c(extraout_x8_03);
            uVar14 = FUN_1002dad7c(pOVar16);
            _swift_bridgeObjectRelease(pOVar16);
            uVar14 = FUN_10016d044(uVar14);
          }
          else {
            FUN_1000a44c8();
            if (!(bool)uVar5) {
              FUN_10028b368();
              FUN_10028b674();
              _swift_once();
            }
            FUN_10028b668(LVar8.unknown);
            FUN_1002ec320();
            LVar15.unknown =
                 (undefined *)
                 (**(code **)(extraout_x16 + 0x10))(unaff_x25,extraout_x1_01,LVar8.unknown);
            pOVar16 = os::Logger::get_logObject(LVar15);
            pOVar17 = pOVar16;
            static_(extension_in_os):__C.os_log_type_t.default.getter_:___C.os_log_type_t::
            _get_default();
            iVar7 = _os_log_type_enabled(pOVar16,(uint)pOVar17 & 0xff);
            if (iVar7 == 0) {
              FUN_1002ec7a8();
              FUN_1002ec55c();
              (*extraout_x8_12)();
              uVar14 = 0;
            }
            else {
              auVar36 = _swift_slowAlloc(2,0xffffffffffffffff);
              *auVar36._0_8_ = 0;
              uVar14 = FUN_1000141c4(auVar36._0_8_,auVar36._8_8_,(uint)pOVar17 & 0xff);
              __os_log_impl(uVar14,pOVar16);
              FUN_1002ec110();
              FUN_1002ec7a8(0);
              FUN_1002ec55c();
              uVar14 = (*extraout_x8_10)();
            }
          }
        }
      }
      goto LAB_1002dd498;
    }
    FUN_1002eb994(uVar14);
    FUN_1002eae5c(lVar31);
  }
  FUN_1000145a4(local_10,extraout_x1);
  return;
}

