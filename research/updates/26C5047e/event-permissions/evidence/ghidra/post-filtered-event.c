
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x0001829edc8c) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __ZL28post_filtered_event_tap_dataj17CGSPostEventStylejjjPhj
               (uint param_1,ulong param_2,uint param_3,undefined4 param_4,uint *param_5,
               uint param_6)

{
  uint uVar1;
  byte bVar2;
  undefined8 uVar3;
  bool bVar4;
  uint uVar5;
  int iVar6;
  undefined4 uVar7;
  long lVar8;
  char *pcVar9;
  ulong uVar10;
  long *plVar11;
  undefined8 uVar12;
  long *plVar13;
  undefined8 uVar14;
  long *plVar15;
  int iVar16;
  ulong uVar17;
  uint uVar18;
  uint uVar19;
  long lVar20;
  long lVar21;
  ulong uVar22;
  long lVar23;
  ulong uVar24;
  undefined8 uVar25;
  undefined1 auVar26 [16];
  undefined8 local_b0;
  undefined8 uStack_a8;
  undefined8 uStack_a0;
  undefined8 uStack_98;
  undefined2 local_90;
  undefined2 uStack_8e;
  uint uStack_8c;
  undefined2 uStack_88;
  undefined2 uStack_86;
  undefined2 uStack_84;
  undefined2 uStack_82;
  undefined6 uStack_80;
  undefined2 uStack_7a;
  undefined8 uStack_78;
  long local_70;
  
  lVar20 = _sCurrentTrailer;
  local_70 = *_DAT_1e01eb5c8;
  uVar18 = (uint)param_2;
  if (param_5 == (uint *)0x0 || param_6 == 0) {
LAB_1829ed314:
    uVar19 = 0;
LAB_1829ed318:
    plVar13 = __ZL22sCGXEventTapMasterList;
    if (param_1 == 0) {
      for (; plVar13 != (long *)0x0; plVar13 = (long *)plVar13[1]) {
        if (*(uint *)(plVar13 + 4) == uVar18) {
          iVar6 = __ZL25tap_message_is_from_ownerPK11CGXEventTap(plVar13);
          uVar12 = _default_log;
          if (iVar6 != 0) {
            if ((*(uint *)(plVar13 + 8) == param_3) && (*(char *)((long)plVar13 + 0x4c) == '\x01'))
            {
              if ((*(char *)((long)plVar13 + 0x104) == '\x01') &&
                 (iVar6 = func_0x0001880770b0(_default_log,0), iVar6 != 0)) {
                uStack_8c = *(uint *)(plVar13 + 4);
                local_90 = (undefined2)DAT_182c5d1d0;
                uStack_8e = (undefined2)((ulong)DAT_182c5d1d0 >> 0x10);
                uStack_88 = 0x400;
                uStack_86 = (undefined2)param_3;
                uStack_84 = (undefined2)(param_3 >> 0x10);
                func_0x000188075f70(&MACH_HEADER,uVar12,0,"tap 0x%x sequence %d, clear timeout",
                                    &local_90,0xe);
              }
              _SLSBinaryLogTapRecovered
                        ((int)plVar13[4],*(undefined1 *)((long)plVar13 + 0x24),(int)plVar13[0x13]);
              *(undefined1 *)((long)plVar13 + 0x4c) = 0;
              *(undefined1 *)((long)plVar13 + 0x51) = 0;
              plVar13[0x1d] = 0;
              *(undefined4 *)(plVar13 + 0x1e) = 0;
            }
            *(uint *)((long)plVar13 + 0x44) = param_3;
          }
          break;
        }
      }
    }
    if (param_5 != (uint *)0x0 && param_6 != 0) {
LAB_1829ed41c:
      uVar5 = __ZL21fetch_tap_owner_flagsv();
      uVar25 = DAT_182c5d728;
      uVar12 = DAT_182c5d170;
      if (7 < param_6) {
        uVar22 = (ulong)param_6;
        uVar14 = *_DAT_1e0183d30;
        uVar17 = 2;
        do {
          uVar3 = _default_log;
          uVar1 = *param_5;
          if (uVar1 != 0) {
            uVar12 = func_0x0001880770b0(_default_log,0);
            if ((int)uVar12 == 0) goto LAB_1829edad8;
            local_90 = (undefined2)DAT_182c5d1d0;
            uStack_8e = (undefined2)((ulong)DAT_182c5d1d0 >> 0x10);
            uStack_86 = 0;
            uStack_84 = 0;
            pcVar9 = "Unexpected token %d (wanted %d) in data stream";
            uStack_8c = uVar1;
LAB_1829edac0:
            uStack_88 = 0x400;
            func_0x000188075f70(&MACH_HEADER,uVar3,0,pcVar9,&local_90,0xe);
            break;
          }
          uVar1 = param_5[1];
          uVar24 = (ulong)uVar1;
          lVar20 = uVar22 - 8;
          uVar22 = lVar20 - uVar24;
          if (lVar20 < (long)uVar24) {
            uVar12 = func_0x0001880770b0(_default_log,0);
            if ((int)uVar12 != 0) {
              local_90 = (undefined2)DAT_182c5d1d0;
              uStack_8e = (undefined2)((ulong)DAT_182c5d1d0 >> 0x10);
              uStack_86 = (undefined2)lVar20;
              uStack_84 = (undefined2)((ulong)lVar20 >> 0x10);
              pcVar9 = "Data stream truncated; need %d, have %d";
              uStack_8c = uVar1;
              goto LAB_1829edac0;
            }
            goto LAB_1829edad8;
          }
          lVar20 = func_0x000188072f00(0,param_5 + 2,uVar24,uVar14);
          lVar8 = _SLEventCreateFromDataAndSource(lVar20,0);
          if (lVar8 != 0) {
            lVar23 = *(long *)(lVar8 + 0x18);
            if ((lVar23 == 0) || (*(int *)(lVar8 + 0x10) != -0x521b6bad)) {
              ___SLSLogInvalidEvent(lVar8);
              lVar23 = 0;
            }
            if (param_1 < 2) {
              uVar17 = param_2;
LAB_1829ed4fc:
              if ((1 < (uint)uVar17) && ((*(uint *)(lVar23 + 0x54) >> 4 & 1) == 0)) {
                *(uint *)(lVar23 + 0x54) = *(uint *)(lVar23 + 0x54) | 0x10;
              }
            }
            else if (param_1 == 2) goto LAB_1829ed4fc;
            for (plVar13 = __ZL22sCGXEventTapMasterList;
                (plVar13 != (long *)0x0 && (*(uint *)(plVar13 + 4) != (uint)uVar17));
                plVar13 = (long *)plVar13[1]) {
            }
            __ZL13traceTapEventPK14SLSEventRecordjPK11CGXEventTap(lVar23,0x2be50020);
            if (uVar19 != 0) {
              if ((*(uint *)(lVar23 + 8) < 0x1f) &&
                 ((0x4981a0e1U >> (ulong)(*(uint *)(lVar23 + 8) & 0x1f) & 1) != 0)) {
LAB_1829ed57c:
                if ((uVar19 == 4) &&
                   (plVar13 = __ZL22sCGXEventTapMasterList, *(int *)(lVar23 + 0x7c) == 0)) {
                  for (; plVar13 != (long *)0x0; plVar13 = (long *)plVar13[1]) {
                    if (*(uint *)(plVar13 + 4) == uVar18) {
                      *(undefined4 *)(lVar23 + 0x7c) = *(undefined4 *)((long)plVar13 + 0x94);
                      break;
                    }
                  }
                }
                goto LAB_1829ed5b8;
              }
              iVar6 = _WSEventIsPerTargetPostableInteraction(lVar23);
              pcVar9 = "a post of a type it may not post";
              if (iVar6 != 0) goto LAB_1829ed57c;
              goto LAB_1829ed8a0;
            }
LAB_1829ed5b8:
            if ((*(byte *)(lVar23 + 0x54) >> 4 & 1) == 0) {
              bVar4 = (1 << (ulong)(*(uint *)(lVar23 + 8) & 0x1f) & 0x1fc000feU) != 0;
            }
            else {
              bVar4 = false;
            }
            _CGXMarkUpSyntheticEvent(lVar23);
            iVar6 = _WSIsBackCountryAvailable();
            if ((((1 < (uint)uVar17) && (iVar6 != 0)) && (___sessionControlRef != 0)) &&
               (lVar21 = *(long *)(___sessionControlRef + 0x20), lVar21 != 0)) {
              auVar26 = _WSSessionGetDeliveryManager(lVar21);
              if ((auVar26._0_8_ != 0) &&
                 (lVar21 = *(long *)(*(long *)(lVar21 + 0xe0) + 0x18), lVar21 != 0)) {
                local_b0 = 0;
                uVar10 = func_0x00018801db90(auVar26._0_8_,auVar26._8_8_,lVar23,lVar21,&local_b0);
                uVar3 = _eventdelivery_log;
                if ((uVar10 & 1) == 0) {
                  iVar6 = func_0x0001880770b0(_eventdelivery_log,2);
                  if (iVar6 != 0) {
                    local_90 = (undefined2)uVar25;
                    uStack_8e = (undefined2)((ulong)uVar25 >> 0x10);
                    uStack_8c = (uint)lVar23;
                    uStack_88 = (undefined2)((ulong)lVar23 >> 0x20);
                    uStack_86 = (undefined2)((ulong)lVar23 >> 0x30);
                    uStack_84 = 0x840;
                    uStack_82 = (undefined2)local_b0;
                    uStack_80 = (undefined6)((ulong)local_b0 >> 0x10);
                    func_0x000188075f40(&MACH_HEADER,uVar3,2,
                                        "Clearing incoherent token+environment from %p: %@",
                                        &local_90,0x16);
                  }
                  if (*(long *)(lVar23 + 0xe0) != 0) {
                    __ZN2WS5NSRefIP29WSModernSidecarEventProcessorEaSES2_
                              (*(long *)(lVar23 + 0xe0) + 0x88,0);
                  }
                }
              }
            }
            if (1 < *(uint *)(lVar23 + 0x60)) {
              if ((*(uint *)(lVar23 + 8) & 0xfffffffe) == 10) {
                _CGXFixupKeyEvents(lVar23);
              }
              if ((*(byte *)(lVar23 + 0x54) >> 3 & 1) == 0) {
                _CGXUpdateScoreboard(lVar23,*(undefined4 *)(lVar23 + 0x60));
                *(uint *)(lVar23 + 0x54) = *(uint *)(lVar23 + 0x54) | 8;
              }
            }
            __ZL18fixup_event_recordP14SLSEventRecordbb(lVar23,bVar4,0);
            uVar1 = *(uint *)(lVar23 + 8);
            if ((*(int *)(lVar23 + 0x48) == 0 && (*(byte *)(lVar23 + 0x54) & 4) != 0) ||
               ((uVar1 & 0xfffffffe) != 10)) {
              if ((((uVar5 >> 3 & 1) != 0) ||
                  (pcVar9 = "sender lacks privileges to post this event type", uVar1 != 0x12)) &&
                 (((uVar1 != 0x1d || ((uVar5 >> 3 & 1) != 0)) ||
                  (pcVar9 = "sender lacks privileges to post gesture phase update events",
                  *(int *)(lVar23 + 0x88) != 0x3f)))) goto LAB_1829ed75c;
LAB_1829ed718:
              if ((_sCurrentTrailer == 0) || (*(uint *)(_sCurrentTrailer + 4) < 0x34)) {
                uVar7 = 0;
              }
              else {
                uStack_a8 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
                local_b0 = *(undefined8 *)(_sCurrentTrailer + 0x14);
                uStack_98 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
                uStack_a0 = *(undefined8 *)(_sCurrentTrailer + 0x24);
                uStack_88 = (undefined2)uStack_a8;
                uStack_86 = (undefined2)((ulong)uStack_a8 >> 0x10);
                uStack_84 = (undefined2)((ulong)uStack_a8 >> 0x20);
                uStack_82 = (undefined2)((ulong)uStack_a8 >> 0x30);
                local_90 = (undefined2)local_b0;
                uStack_8e = (undefined2)((ulong)local_b0 >> 0x10);
                uStack_8c = (uint)((ulong)local_b0 >> 0x20);
                uStack_80 = (undefined6)uStack_a0;
                uStack_7a = (undefined2)((ulong)uStack_a0 >> 0x30);
                uStack_78 = uStack_98;
                uVar7 = func_0x000188080a80(&local_90);
                uStack_88 = (undefined2)uStack_a8;
                uStack_86 = (undefined2)((ulong)uStack_a8 >> 0x10);
                uStack_84 = (undefined2)((ulong)uStack_a8 >> 0x20);
                uStack_82 = (undefined2)((ulong)uStack_a8 >> 0x30);
                local_90 = (undefined2)local_b0;
                uStack_8e = (undefined2)((ulong)local_b0 >> 0x10);
                uStack_8c = (uint)((ulong)local_b0 >> 0x20);
                uStack_78 = uStack_98;
                uStack_80 = (undefined6)uStack_a0;
                uStack_7a = (undefined2)((ulong)uStack_a0 >> 0x30);
                func_0x000188080a90(&local_90);
              }
              _SLSLogBreak();
              uVar3 = _default_log;
              iVar6 = func_0x0001880770b0(_default_log,0x10);
              if (iVar6 != 0) {
                uStack_8c = *(uint *)(lVar23 + 8);
                local_90 = (undefined2)uVar12;
                uStack_8e = (undefined2)((ulong)uVar12 >> 0x10);
                uStack_88 = 0x400;
                uStack_86 = (undefined2)uVar7;
                uStack_84 = (undefined2)((uint)uVar7 >> 0x10);
                uStack_82 = 0x822;
                uStack_80 = SUB86(pcVar9,0);
                uStack_7a = 0;
                func_0x000188075f50(&MACH_HEADER,uVar3,0x10,
                                    "Dropping posted event type %d from pid %d : %{public}s",
                                    &local_90,0x18);
              }
            }
            else {
              pcVar9 = "synthetic restricted hot key";
              if (*(short *)(lVar23 + 0x90) == 0x7f) goto LAB_1829ed718;
LAB_1829ed75c:
              plVar13 = __ZL22sCGXEventTapMasterList;
              if (uVar19 == 4) {
                for (; plVar13 != (long *)0x0; plVar13 = (long *)plVar13[1]) {
                  if (*(uint *)(plVar13 + 4) == uVar18) {
                    if (*(int *)(lVar23 + 0x7c) == *(int *)((long)plVar13 + 0x94)) {
                      iVar6 = _WSEventQuarantineDecideAdmission
                                        (lVar23,*(int *)(lVar23 + 0x7c),"connection-tap-post");
                      if (iVar6 == 0) goto LAB_1829ed8a8;
                      goto LAB_1829ed8d8;
                    }
                    break;
                  }
                }
                pcVar9 = "a post after a connection tap to another connection";
LAB_1829ed8a0:
                _WSRestrictedPosterLogReject(pcVar9,lVar23);
              }
              else {
                if (uVar19 == 3) {
                  pcVar9 = "a broadcast or background-only post";
                  if ((*(uint *)(lVar23 + 0x80) & 0x80000002) != 0) goto LAB_1829ed8a0;
                  *(undefined4 *)(lVar23 + 0x80) = 0;
                  lVar21 = _CGXConnectionForConnectionID(*(undefined4 *)(lVar23 + 0x7c));
                  if (lVar21 == 0) {
                    *(undefined8 *)(lVar23 + 0xf8) = 0;
                    *(undefined8 *)(lVar23 + 0xf0) = 0;
                    *(undefined8 *)(lVar23 + 0x108) = 0;
                    *(undefined8 *)(lVar23 + 0x100) = 0;
                  }
                  else {
                    uVar10 = _WSEventQuarantineDecideAdmission
                                       (lVar23,*(undefined4 *)(lVar23 + 0x7c),"annotated-post");
                    if ((uVar10 & 1) == 0) goto LAB_1829ed8a8;
                  }
                }
LAB_1829ed8d8:
                if (param_1 == 2) {
                  _CPXPostEventToProcessOnly(param_2 & 0xffffffff | (ulong)param_3 << 0x20,lVar23);
                }
                else if (param_1 == 1) {
                  if ((uVar18 < 3) && ((&__ZL12sCGXEventTap)[(param_2 & 0xffffffff) * 2] != 0)) {
                    _CGXFilterEvent(param_2,lVar23);
                  }
                }
                else {
                  if (param_1 != 0) {
                    func_0x000188073780(lVar8);
                    func_0x000188073780(lVar20);
                    goto LAB_1829eda2c;
                  }
                  plVar13 = __ZL22sCGXEventTapMasterList;
                  uVar7 = param_4;
                  if (__ZL22sCGXEventTapMasterList != (long *)0x0) {
                    do {
                      if (*(uint *)(plVar13 + 4) == uVar18) {
                        uVar7 = *(undefined4 *)((long)plVar13 + 0x24);
                        break;
                      }
                      plVar13 = (long *)plVar13[1];
                    } while (plVar13 != (long *)0x0);
                  }
                  plVar13 = (long *)func_0x000188080900(8,0x20c0093837f09);
                  *plVar13 = lVar23;
                  plVar11 = (long *)func_0x000188080900(8,0x20c0093837f09);
                  local_90 = SUB82(plVar11,0);
                  uStack_8e = (undefined2)((ulong)plVar11 >> 0x10);
                  uStack_8c = (uint)((ulong)plVar11 >> 0x20);
                  plVar15 = plVar11 + 1;
                  *plVar11 = *plVar13;
                  uStack_88 = SUB82(plVar15,0);
                  uStack_86 = (undefined2)((ulong)plVar15 >> 0x10);
                  uStack_84 = (undefined2)((ulong)plVar15 >> 0x20);
                  uStack_82 = (undefined2)((ulong)plVar15 >> 0x30);
                  uStack_80 = SUB86(plVar15,0);
                  uStack_7a = uStack_82;
                  __ZL30post_event_vector_after_tap_idjjNSt3__16vectorIP14SLSEventRecordNS_9allocatorIS2_EEEE
                            (param_2,uVar7,&local_90);
                  if (CONCAT44(uStack_8c,CONCAT22(uStack_8e,local_90)) != 0) {
                    func_0x0001880808d0();
                  }
                  func_0x0001880808d0(plVar13);
                }
              }
            }
LAB_1829ed8a8:
            func_0x000188073780(lVar8);
          }
          if (lVar20 != 0) {
            func_0x000188073780(lVar20);
          }
          param_5 = (uint *)((long)(param_5 + 2) + uVar24);
        } while (7 < uVar22);
      }
    }
    uVar12 = 0;
  }
  else {
    if (_sCurrentTrailer == 0) {
LAB_1829ed1c4:
      iVar6 = 0;
      plVar13 = __ZL22sCGXEventTapMasterList;
      if (param_1 == 0) goto joined_r0x0001829ed230;
LAB_1829ed1cc:
      if (param_1 != 2) {
        if (param_1 == 1) {
          if (iVar6 == 2) goto LAB_1829ed284;
          if (iVar6 != 1) goto LAB_1829ed340;
          uVar19 = 3;
          if (uVar18 != 2) {
            uVar19 = 1;
          }
          if (uVar18 == 1) {
            uVar19 = 2;
            goto LAB_1829ed41c;
          }
        }
        else {
          uVar19 = (uint)(iVar6 != 2);
        }
        goto LAB_1829ed278;
      }
      if (iVar6 != 2) {
        if (iVar6 == 1) {
          uVar19 = 5;
          goto LAB_1829ed41c;
        }
        goto LAB_1829ed340;
      }
LAB_1829ed284:
      uVar19 = 0;
      goto LAB_1829ed41c;
    }
    if (*(uint *)(_sCurrentTrailer + 4) < 0x34) {
      lVar20 = 0;
      goto LAB_1829ed1c4;
    }
    uVar25 = *(undefined8 *)(_sCurrentTrailer + 0x1c);
    uVar12 = *(undefined8 *)(_sCurrentTrailer + 0x14);
    uStack_78 = *(undefined8 *)(_sCurrentTrailer + 0x2c);
    uStack_88 = (undefined2)uVar25;
    uStack_86 = (undefined2)((ulong)uVar25 >> 0x10);
    uStack_84 = (undefined2)((ulong)uVar25 >> 0x20);
    uStack_82 = (undefined2)((ulong)uVar25 >> 0x30);
    local_90 = (undefined2)uVar12;
    uStack_8e = (undefined2)((ulong)uVar12 >> 0x10);
    uStack_8c = (uint)((ulong)uVar12 >> 0x20);
    uStack_80 = (undefined6)*(undefined8 *)(_sCurrentTrailer + 0x24);
    uStack_7a = (undefined2)((ulong)*(undefined8 *)(_sCurrentTrailer + 0x24) >> 0x30);
    iVar6 = _WSAuditTokenGetPostEventsPermissionLevel(&local_90);
    plVar13 = __ZL22sCGXEventTapMasterList;
    if (param_1 != 0) goto LAB_1829ed1cc;
joined_r0x0001829ed230:
    for (; plVar13 != (long *)0x0; plVar13 = (long *)plVar13[1]) {
      if (*(uint *)(plVar13 + 4) == uVar18) {
        if (lVar20 == 0) {
          bVar4 = false;
        }
        else {
          uVar17 = plVar13[0x13];
          uStack_a8 = *(undefined8 *)(lVar20 + 0x1c);
          local_b0 = *(undefined8 *)(lVar20 + 0x14);
          uStack_98 = *(undefined8 *)(lVar20 + 0x2c);
          uStack_a0 = *(undefined8 *)(lVar20 + 0x24);
          uStack_88 = (undefined2)uStack_a8;
          uStack_86 = (undefined2)((ulong)uStack_a8 >> 0x10);
          uStack_84 = (undefined2)((ulong)uStack_a8 >> 0x20);
          uStack_82 = (undefined2)((ulong)uStack_a8 >> 0x30);
          local_90 = (undefined2)local_b0;
          uStack_8e = (undefined2)((ulong)local_b0 >> 0x10);
          uStack_8c = (uint)((ulong)local_b0 >> 0x20);
          uStack_80 = (undefined6)uStack_a0;
          uStack_7a = (undefined2)((ulong)uStack_a0 >> 0x30);
          uStack_78 = uStack_98;
          uVar22 = func_0x000188080a80(&local_90);
          uStack_88 = (undefined2)uStack_a8;
          uStack_86 = (undefined2)((ulong)uStack_a8 >> 0x10);
          uStack_84 = (undefined2)((ulong)uStack_a8 >> 0x20);
          uStack_82 = (undefined2)((ulong)uStack_a8 >> 0x30);
          local_90 = (undefined2)local_b0;
          uStack_8e = (undefined2)((ulong)local_b0 >> 0x10);
          uStack_8c = (uint)((ulong)local_b0 >> 0x20);
          uStack_78 = uStack_98;
          uStack_80 = (undefined6)uStack_a0;
          uStack_7a = (undefined2)((ulong)uStack_a0 >> 0x30);
          lVar20 = func_0x000188080a90(&local_90);
          bVar4 = uVar17 == (uVar22 & 0xffffffff | lVar20 << 0x20);
        }
        iVar16 = *(int *)((long)plVar13 + 0x24);
        bVar2 = 1;
        goto LAB_1829ed2e4;
      }
    }
    bVar4 = false;
    bVar2 = 0;
    iVar16 = 0;
LAB_1829ed2e4:
    if (iVar6 == 2) goto LAB_1829ed314;
    if (((iVar6 == 1) && ((bool)(bVar2 & bVar4))) && (iVar16 - 1U < 3)) {
      uVar19 = iVar16 + 1;
LAB_1829ed278:
      if (uVar19 != 1) goto LAB_1829ed318;
    }
LAB_1829ed340:
    iVar6 = _WSSenderGetPostEventsPermissionLevel();
    if (iVar6 == 1) {
      _WSRestrictedPosterLogReject
                ("a post at the HID tap or the connection location, after an unknown tap or another process\'s tap, or of another style"
                 ,0);
    }
    else {
      _SLSLogBreak();
      uVar12 = _default_log;
      iVar6 = func_0x0001880770b0(_default_log,0x10);
      if (iVar6 != 0) {
        local_90 = 0;
        func_0x000188075f50(&MACH_HEADER,uVar12,0x10,"Sender is prohibited from synthesizing events"
                            ,&local_90,2);
      }
    }
LAB_1829eda2c:
    uVar12 = 0x3ef;
  }
LAB_1829edad8:
  if (*_DAT_1e01eb5c8 == local_70) {
    return;
  }
  plVar13 = (long *)func_0x00018806c140(uVar12);
  if (__ZL22sCGXEventTapMasterList != (long *)0x0) {
    plVar11 = __ZL22sCGXEventTapMasterList;
    if (__ZL22sCGXEventTapMasterList == plVar13) {
      plVar15 = (long *)&__ZL22sCGXEventTapMasterList;
    }
    else {
      do {
        plVar15 = plVar11;
        plVar11 = (long *)plVar15[1];
        if (plVar11 == (long *)0x0) goto LAB_1829edba8;
      } while (plVar11 != plVar13);
      plVar15 = plVar15 + 1;
    }
    *plVar15 = plVar13[1];
  }
LAB_1829edba8:
  if (*(uint *)((long)plVar13 + 0x24) < 3) {
    plVar11 = (long *)__ZL25head_pointer_for_tap_type18CGEventTapLocation();
    do {
      plVar15 = plVar11;
      plVar11 = (long *)*plVar15;
      if (plVar11 == (long *)0x0) goto LAB_1829edc00;
    } while (plVar11 != plVar13);
  }
  else {
    if ((*(int *)((long)plVar13 + 0x94) == 0) ||
       (lVar20 = _CGXConnectionForConnectionID(), lVar20 == 0)) goto LAB_1829edc00;
    plVar11 = (long *)(lVar20 + 0x140);
    do {
      plVar15 = plVar11;
      plVar11 = (long *)*plVar15;
      if (plVar11 == (long *)0x0) goto LAB_1829edc00;
    } while (plVar11 != plVar13);
  }
  *plVar15 = *plVar13;
LAB_1829edc00:
  _CGXRemovePortNotification
            ((int)plVar13[7],__ZL13tap_port_diedj19CGXPortNotificationPv,(int)plVar13[4]);
  if ((char)plVar13[0x12] == '\x01') {
    _deschedule_callback(&_gMainThreadQueue,__ZL20withheld_timer_firedPvd,plVar13);
    *(undefined1 *)(plVar13 + 0x12) = 0;
  }
  lVar20 = plVar13[0xb];
  plVar13[0xc] = 0;
  plVar13[0xd] = 0;
  plVar13[0xb] = 0;
  if (lVar20 != 0) {
    func_0x0001880808d0();
  }
  lVar20 = plVar13[0xf];
  plVar13[0x10] = 0;
  plVar13[0x11] = 0;
  plVar13[0xf] = 0;
  if (lVar20 != 0) {
    func_0x0001880808d0();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

