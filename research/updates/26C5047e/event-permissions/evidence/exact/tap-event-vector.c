
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __ZL23add_event_vector_to_tapP11CGXEventTapRNSt3__16vectorIP14SLSEventRecordNS1_9allocatorIS4_EEEE
                (ulong param_1,ulong *param_2,undefined1 **param_3)

{
  uint uVar1;
  undefined8 *puVar2;
  uint uVar3;
  uint uVar4;
  ushort uVar5;
  bool bVar6;
  int iVar7;
  ulong uVar8;
  undefined8 *puVar9;
  undefined8 uVar10;
  undefined1 **ppuVar11;
  long *plVar12;
  long *plVar13;
  uint uVar14;
  long lVar15;
  long lVar16;
  long *plVar17;
  long *plVar18;
  char *unaff_x21;
  ulong uVar19;
  undefined1 **ppuVar20;
  uint uVar21;
  undefined1 **ppuVar22;
  undefined1 **ppuVar23;
  undefined8 uVar24;
  char *pcVar25;
  char *pcVar26;
  double extraout_d0;
  double dVar27;
  undefined1 auVar28 [16];
  undefined4 uStack_170;
  undefined4 uStack_16c;
  long lStack_168;
  undefined1 **ppuStack_160;
  undefined1 **ppuStack_158;
  ulong uStack_150;
  ulong *puStack_148;
  undefined1 *puStack_140;
  code *pcStack_138;
  long *local_130;
  long *local_128;
  undefined1 *local_120 [3];
  long *local_108;
  long *local_100;
  long *local_f8;
  undefined1 *local_f0;
  undefined2 uStack_e8;
  undefined6 uStack_e6;
  undefined2 uStack_e0;
  undefined2 uStack_de;
  undefined4 uStack_dc;
  undefined2 local_d8;
  undefined2 local_d6;
  undefined2 uStack_d4;
  undefined2 local_d2;
  undefined4 local_d0;
  undefined1 *local_c0;
  undefined8 uStack_b8;
  undefined8 uStack_b0;
  undefined8 uStack_a8;
  undefined8 local_a0;
  undefined8 uStack_98;
  undefined8 uStack_90;
  undefined8 uStack_88;
  long local_80;
  undefined1 auStack_78 [8];
  
  local_80 = *_DAT_1e01eb5c8;
  uVar1 = *(uint *)(param_1 + 0x28);
  ppuVar23 = (undefined1 **)*param_2;
  ppuVar20 = (undefined1 **)param_2[1];
  uVar8 = param_1;
  if (*(int *)(param_1 + 0x24) == 1) {
    if (ppuVar23 == ppuVar20) goto LAB_1829ee7b0;
    uVar21 = 0;
    pcVar26 = (char *)0x0;
    do {
      ppuVar11 = ppuVar23 + 1;
      uVar8 = _WSEventQuarantineBackstop(*ppuVar23,"session-tap");
      pcVar25 = "undecided";
      if ((uint)uVar8 == 0) {
        pcVar25 = pcVar26;
      }
      uVar21 = (uint)uVar8 | uVar21;
      ppuVar23 = ppuVar11;
      pcVar26 = pcVar25;
    } while (ppuVar11 != ppuVar20);
    if ((uVar1 & 1) == 0) goto LAB_1829ee7bc;
LAB_1829ee6f4:
    uVar19 = 0;
  }
  else {
    if (ppuVar23 == ppuVar20) {
LAB_1829ee730:
      if ((ppuVar23 != ppuVar20) && (ppuVar11 = ppuVar23 + 1, ppuVar11 != ppuVar20)) {
        unaff_x21 = "event-tap";
        ppuVar22 = ppuVar23;
        do {
          uVar8 = _WSEventQuarantineBackstop(*ppuVar11,"event-tap");
          ppuVar23 = ppuVar22;
          if ((uVar8 & 1) == 0) {
            ppuVar23 = ppuVar22 + 1;
            *ppuVar22 = *ppuVar11;
          }
          ppuVar11 = ppuVar11 + 1;
          ppuVar22 = ppuVar23;
        } while (ppuVar11 != ppuVar20);
      }
    }
    else {
      unaff_x21 = "event-tap";
      do {
        uVar8 = _WSEventQuarantineBackstop(*ppuVar23,"event-tap");
        if ((uVar8 & 1) != 0) goto LAB_1829ee730;
        ppuVar23 = ppuVar23 + 1;
      } while (ppuVar23 != ppuVar20);
      ppuVar23 = ppuVar20;
    }
    ppuVar11 = (undefined1 **)*param_2;
    if (ppuVar23 != (undefined1 **)param_2[1]) {
      ppuVar20 = (undefined1 **)0x0;
      param_3 = ppuVar20;
      uVar8 = func_0x00018806c560(ppuVar23);
      param_2[1] = (ulong)ppuVar23;
      ppuVar11 = (undefined1 **)*param_2;
      unaff_x21 = (char *)ppuVar23;
    }
    if (ppuVar11 == ppuVar23) goto LAB_1829ee9cc;
LAB_1829ee7b0:
    pcVar25 = (char *)0x0;
    uVar21 = 0;
    if ((uVar1 & 1) != 0) goto LAB_1829ee6f4;
LAB_1829ee7bc:
    uVar19 = __ZL21update_tap_revocationP11CGXEventTap(param_1);
    uVar8 = uVar19;
    if (((((*(byte *)(param_1 + 0x4c) & 1) == 0) && ((*(byte *)(param_1 + 0x50) & 1) == 0)) &&
        (*(int *)(param_1 + 0x40) != *(int *)(param_1 + 0x44))) &&
       ((__ZL19sCGXEventTapTimeout != 0.0 && (*(double *)(param_1 + 0xd0) != 0.0)))) {
      uVar8 = _SLSCurrentRealTime();
      dVar27 = extraout_d0 - *(double *)(param_1 + 0xd0);
      if (__ZL19sCGXEventTapTimeout <= dVar27) {
        *(undefined1 *)(param_1 + 0x4c) = 1;
        param_3 = (undefined1 **)(ulong)*(byte *)(param_1 + 0x24);
        _SLSBinaryLogTapDisabled
                  (dVar27,2,*(undefined4 *)(param_1 + 0x20),param_3,*(undefined4 *)(param_1 + 0x98))
        ;
        uVar8 = __ZL17flush_to_next_tapP11CGXEventTap(param_1);
        ppuVar23 = _default_log;
        if ((*(char *)(param_1 + 0x104) == '\x01') &&
           (uVar8 = func_0x0001880770b0(_default_log,0), (int)uVar8 != 0)) {
          local_f0 = (undefined1 *)CONCAT44(*(undefined4 *)(param_1 + 0x20),(int)DAT_182c5d458);
          uStack_e8 = 0x800;
          uStack_e6 = SUB86(dVar27,0);
          uStack_e0 = (undefined2)((ulong)dVar27 >> 0x30);
          uStack_de = 0x800;
          uStack_dc = SUB84(__ZL19sCGXEventTapTimeout,0);
          local_d8 = (undefined2)((ulong)__ZL19sCGXEventTapTimeout >> 0x20);
          local_d6 = (undefined2)((ulong)__ZL19sCGXEventTapTimeout >> 0x30);
          param_3 = (undefined1 **)0x0;
          uVar8 = func_0x000188075f70(&MACH_HEADER,ppuVar23,0,
                                      "tap 0x%x timed out (%f sec, limit %f)",&local_f0,0x1c);
        }
        pcVar25 = "timeout";
      }
    }
  }
  iVar7 = (int)uVar19;
  pcVar26 = pcVar25;
  if ((*(byte *)(param_1 + 0x4c) & 1) == 0) {
    if ((*(byte *)(param_1 + 0x4d) & 1) != 0) {
      if (*(byte *)(param_1 + 0x4e) != 0) goto LAB_1829ee7e0;
      goto LAB_1829ee838;
    }
    if ((*(byte *)(param_1 + 0x4e) & 1) != 0) goto LAB_1829ee7e0;
    if (((*(byte *)(param_1 + 0x4f) & 1) != 0) || ((*(byte *)(param_1 + 0x50) & 1) != 0))
    goto LAB_1829ee838;
    if ((uVar21 & 1) != 0) goto LAB_1829ee8d0;
    local_108 = (long *)0x0;
    local_100 = (long *)0x0;
    local_f8 = (long *)0x0;
    if (__ZZL22secure_event_permittedvE4pred != -1) {
      func_0x000188076560(&__ZZL22secure_event_permittedvE4pred,&___block_literal_global_23459);
    }
    local_128 = (long *)CONCAT44(local_128._4_4_,
                                 __ZZL22secure_event_permittedvE19sEventPermittedMask);
    if ((uVar1 & 1) != 0) {
      local_f0 = *(undefined1 **)(param_1 + 0xa4);
      uVar24 = *(undefined8 *)(param_1 + 0xbc);
      uVar10 = *(undefined8 *)(param_1 + 0xb4);
      uStack_e8 = (undefined2)*(undefined8 *)(param_1 + 0xac);
      uStack_e6 = (undefined6)((ulong)*(undefined8 *)(param_1 + 0xac) >> 0x10);
      local_d8 = (undefined2)uVar24;
      local_d6 = (undefined2)((ulong)uVar24 >> 0x10);
      uStack_d4 = (undefined2)((ulong)uVar24 >> 0x20);
      local_d2 = (undefined2)((ulong)uVar24 >> 0x30);
      uStack_e0 = (undefined2)uVar10;
      uStack_de = (undefined2)((ulong)uVar10 >> 0x10);
      uStack_dc = (undefined4)((ulong)uVar10 >> 0x20);
      iVar7 = _WSAuditTokenGetMonitorEventsPermissionLevel(&local_f0);
    }
    if (iVar7 == 1) {
      bVar6 = true;
    }
    else if (iVar7 == 0) {
      bVar6 = *(int *)(param_1 + 0xc4) == 1;
    }
    else {
      bVar6 = false;
    }
    plVar18 = (long *)*param_2;
    plVar13 = (long *)param_2[1];
    if (plVar18 == plVar13) {
      plVar17 = (long *)0x0;
    }
    else {
      plVar12 = (long *)0x0;
      local_130 = plVar13;
      do {
        lVar15 = *plVar18;
        uVar3 = *(uint *)(lVar15 + 0x80);
        uVar21 = uVar3 & 0xbfffffff;
        *(uint *)(lVar15 + 0x80) = uVar21;
        uVar4 = *(uint *)(lVar15 + 8);
        if (((uVar1 & 1) == 0) && (*(uint *)(param_1 + 0x24) < 2 && (uVar4 & 0xfffffffe) == 10)) {
          uVar14 = uVar3;
          if (*(short *)(lVar15 + 0x90) == 0x7f) {
LAB_1829eebd8:
            uVar21 = uVar14 | 0x40000000;
            *(uint *)(lVar15 + 0x80) = uVar21;
          }
        }
        else if ((uVar4 == 0x1d) &&
                ((*(int *)(lVar15 + 0x88) == 0x3f &&
                 (uVar14 = uVar21, (*(byte *)(param_1 + 0x100) >> 3 & 1) == 0))))
        goto LAB_1829eebd8;
        uVar8 = 1L << ((ulong)uVar4 & 0x3f);
        if (((uint)uVar8 & *(uint *)(param_1 + 0x30)) != 0 && (uVar8 & 0xc00) != 0) {
          if ((*(uint *)(param_1 + 0x100) & (uint)local_128) == 0) {
            if ((((___sessionControlRef != 0) && (*(long *)(___sessionControlRef + 0x20) != 0)) &&
                (lVar16 = *(long *)(*(long *)(___sessionControlRef + 0x20) + 0xd0), lVar16 != 0)) &&
               ((plVar17 = *(long **)(lVar16 + 8), plVar17 != (long *)0x0 &&
                ((*(byte *)(*plVar17 + 0x2a) & 1) != 0)))) {
LAB_1829eecc4:
              *(uint *)(lVar15 + 0x80) = uVar21 | 0x40000000;
            }
          }
          else if (((((*(uint *)(param_1 + 0x100) >> 2 & 1) != 0) &&
                    ((___sessionControlRef != 0 && (*(long *)(___sessionControlRef + 0x20) != 0))))
                   && (lVar16 = *(long *)(*(long *)(___sessionControlRef + 0x20) + 0xd0),
                      lVar16 != 0)) &&
                  ((plVar17 = *(long **)(lVar16 + 8), plVar17 != (long *)0x0 &&
                   (*(char *)(*plVar17 + 0x2a) == '\x01')))) {
            uVar5 = *(ushort *)(lVar15 + 0x90);
            uVar14 = uVar5 - 0x60;
            if (((0x1e < uVar14) || ((1 << (ulong)(uVar14 & 0x1f) & 0x7d42aabfU) == 0)) &&
               ((0x35 < uVar5 || ((1L << ((ulong)uVar5 & 0x3f) & 0x2b001000000000U) == 0))))
            goto LAB_1829eecc4;
          }
        }
        plVar17 = plVar12;
        if (bVar6) {
          uVar21 = *(uint *)(param_1 + 0x28);
          if (((uVar21 & 1) == 0) &&
             (((0x16 < uVar4 - 5 || ((0x4c0007U >> (ulong)(uVar4 - 5 & 0x1f) & 1) == 0)) &&
              (iVar7 = _WSEventIsPerTargetPostableInteraction(lVar15), iVar7 == 0)))) {
LAB_1829eee20:
            *(uint *)(lVar15 + 0x80) = *(uint *)(lVar15 + 0x80) | 0x40000000;
            if (plVar12 < local_f8) {
              plVar17 = plVar12 + 1;
              *plVar12 = lVar15;
            }
            else {
              plVar17 = (long *)__ZNSt3__16vectorIP12CGColorSpaceNS_9allocatorIS2_EEE24__emplace_back_slow_pathIJRKS2_EEEPS2_DpOT_
                                          (&local_108,lVar15);
            }
            local_100 = plVar17;
          }
          else {
            if (*(int *)(param_1 + 0x24) != 3) {
              if (((*(int *)(param_1 + 0x24) == 2) && ((*(uint *)(lVar15 + 0x80) & 0x80000002) == 0)
                  ) && (lVar16 = _CGXConnectionForConnectionID(*(undefined4 *)(lVar15 + 0x7c)),
                       lVar16 != 0)) {
                uStack_e8 = 0xaaaa;
                uStack_e6 = 0xaaaaaaaaaaaa;
                local_f0 = &SUB_aaaaaaaaaaaaaaaa;
                local_d8 = 0xaaaa;
                local_d6 = 0xaaaa;
                uStack_d4 = 0xaaaa;
                local_d2 = 0xaaaa;
                uStack_e0 = 0xaaaa;
                uStack_de = 0xaaaa;
                uStack_dc = 0xaaaaaaaa;
                if (*(long *)(lVar16 + 0x270) == 0) {
                  uStack_e8 = 0;
                  uStack_e6 = 0;
                  local_f0 = (undefined1 *)0x0;
                  local_d8 = 0;
                  local_d6 = 0;
                  uStack_d4 = 0;
                  local_d2 = 0;
                  uStack_e0 = 0;
                  uStack_de = 0;
                  uStack_dc = 0;
                }
                else {
                  func_0x00018801b250(&local_f0);
                }
                if ((uVar21 & 1) == 0) goto LAB_1829eedc4;
LAB_1829eedfc:
                uStack_98 = *(undefined8 *)(param_1 + 0xac);
                local_a0 = *(undefined8 *)(param_1 + 0xa4);
                uStack_88 = *(undefined8 *)(param_1 + 0xbc);
                uStack_90 = *(undefined8 *)(param_1 + 0xb4);
                uStack_b8 = CONCAT62(uStack_e6,uStack_e8);
                uStack_a8 = CONCAT26(local_d2,CONCAT24(uStack_d4,CONCAT22(local_d6,local_d8)));
                uStack_b0 = CONCAT44(uStack_dc,CONCAT22(uStack_de,uStack_e0));
                local_c0 = local_f0;
                uVar8 = _WSAuditTokenCanMonitorEventsForTargetToken(&local_a0,&local_c0);
                if ((uVar8 & 1) != 0) goto LAB_1829eedec;
              }
              goto LAB_1829eee20;
            }
            lVar16 = _CGXConnectionForConnectionID(*(undefined4 *)(param_1 + 0x94));
            if (lVar16 == 0) goto LAB_1829eee20;
            if ((uVar21 & 1) == 0) {
              uStack_e8 = 0xaaaa;
              uStack_e6 = 0xaaaaaaaaaaaa;
              local_f0 = &SUB_aaaaaaaaaaaaaaaa;
              local_d8 = 0xaaaa;
              local_d6 = 0xaaaa;
              uStack_d4 = 0xaaaa;
              local_d2 = 0xaaaa;
              uStack_e0 = 0xaaaa;
              uStack_de = 0xaaaa;
              uStack_dc = 0xaaaaaaaa;
              if (*(long *)(lVar16 + 0x270) == 0) {
                uStack_e8 = 0;
                uStack_e6 = 0;
                local_f0 = (undefined1 *)0x0;
                local_d8 = 0;
                local_d6 = 0;
                uStack_d4 = 0;
                local_d2 = 0;
                uStack_e0 = 0;
                uStack_de = 0;
                uStack_dc = 0;
              }
              else {
                func_0x00018801b250(&local_f0);
              }
LAB_1829eedc4:
              uStack_98 = *(undefined8 *)(param_1 + 0xac);
              local_a0 = *(undefined8 *)(param_1 + 0xa4);
              uStack_88 = *(undefined8 *)(param_1 + 0xbc);
              uStack_90 = *(undefined8 *)(param_1 + 0xb4);
              uStack_b8 = CONCAT62(uStack_e6,uStack_e8);
              uStack_a8 = CONCAT26(local_d2,CONCAT24(uStack_d4,CONCAT22(local_d6,local_d8)));
              uStack_b0 = CONCAT44(uStack_dc,CONCAT22(uStack_de,uStack_e0));
              local_c0 = local_f0;
              param_3 = (undefined1 **)0x0;
              uVar8 = _WSAuditTokenCanPostEventsToTargetToken(&local_a0,&local_c0);
              if ((uVar8 & 1) == 0) goto LAB_1829eee20;
            }
            else if (*(long *)(param_1 + 0x98) != *(long *)(lVar16 + 0x268)) {
              uStack_e8 = 0xaaaa;
              uStack_e6 = 0xaaaaaaaaaaaa;
              local_f0 = &SUB_aaaaaaaaaaaaaaaa;
              local_d8 = 0xaaaa;
              local_d6 = 0xaaaa;
              uStack_d4 = 0xaaaa;
              local_d2 = 0xaaaa;
              uStack_e0 = 0xaaaa;
              uStack_de = 0xaaaa;
              uStack_dc = 0xaaaaaaaa;
              if (*(long *)(lVar16 + 0x270) == 0) {
                uStack_e8 = 0;
                uStack_e6 = 0;
                local_f0 = (undefined1 *)0x0;
                local_d8 = 0;
                local_d6 = 0;
                uStack_d4 = 0;
                local_d2 = 0;
                uStack_e0 = 0;
                uStack_de = 0;
                uStack_dc = 0;
              }
              else {
                func_0x00018801b250(&local_f0);
              }
              goto LAB_1829eedfc;
            }
LAB_1829eedec:
          }
          plVar13 = local_130;
        }
        if (((*(uint *)(lVar15 + 0x80) ^ uVar3) >> 0x1e & 1) != 0) {
          if (*(long *)(lVar15 + 0x110) != 0) {
            func_0x000188073780();
          }
          *(undefined8 *)(lVar15 + 0x110) = 0;
        }
        plVar18 = plVar18 + 1;
        plVar12 = plVar17;
      } while (plVar18 != plVar13);
    }
    plVar18 = (long *)(param_1 + 0x58);
    if ((*(long *)(param_1 + 0x60) == *plVar18) &&
       (((*(byte *)(param_1 + 0x28) & 1) != 0 ||
        (*(int *)(param_1 + 0x3c) == *(int *)(param_1 + 0x44))))) {
      plVar13 = (long *)*param_2;
      if (plVar13 != (long *)param_2[1]) {
        do {
          if (((*(ulong *)(param_1 + 0x30) >> ((ulong)*(uint *)(*plVar13 + 8) & 0x3f) & 1) != 0) &&
             ((*(byte *)(*plVar13 + 0x83) >> 6 & 1) == 0)) goto LAB_1829eee9c;
          plVar13 = plVar13 + 1;
        } while (plVar13 != (long *)param_2[1]);
      }
      pcVar26 = "unwanted";
      if (pcVar25 != (char *)0x0) {
        pcVar26 = pcVar25;
      }
      unaff_x21 = (char *)0x1;
    }
    else {
LAB_1829eee9c:
      local_130 = plVar18;
      if (*(long *)(param_1 + 0x70) == 0) {
        uVar10 = func_0x000188072ef0(0,0);
        *(undefined8 *)(param_1 + 0x70) = uVar10;
      }
      plVar13 = local_108;
      plVar18 = (long *)*param_2;
      local_128 = (long *)param_2[1];
      if (plVar18 != local_128) {
        do {
          lVar15 = *plVar18;
          if (plVar13 != plVar17) {
            plVar12 = plVar13;
            do {
              if (*plVar12 == lVar15) {
                if (plVar12 != plVar17) {
                  if ((uVar1 & 1) == 0) {
                    uVar10 = func_0x000188080900(0x118,0x10e0c4021010918);
                    _CGSDeepCopyEventRecord(uVar10,lVar15);
                    puVar2 = *(undefined8 **)(param_1 + 0x60);
                    if (puVar2 < *(undefined8 **)(param_1 + 0x68)) {
                      puVar9 = puVar2 + 1;
                      *puVar2 = uVar10;
                    }
                    else {
                      puVar9 = (undefined8 *)
                               __ZNSt3__16vectorIP12CGColorSpaceNS_9allocatorIS2_EEE24__emplace_back_slow_pathIJRKS2_EEEPS2_DpOT_
                                         (local_130,uVar10);
                    }
                    *(undefined8 **)(param_1 + 0x60) = puVar9;
                    puVar2 = *(undefined8 **)(param_1 + 0x80);
                    if (puVar2 < *(undefined8 **)(param_1 + 0x88)) {
                      puVar9 = puVar2 + 1;
                      *puVar2 = uVar10;
                    }
                    else {
                      puVar9 = (undefined8 *)
                               __ZNSt3__16vectorIPK14SLSEventRecordNS_9allocatorIS3_EEE24__emplace_back_slow_pathIJRKS3_EEEPS3_DpOT_
                                         (param_1 + 0x78,uVar10);
                    }
                    *(undefined8 **)(param_1 + 0x80) = puVar9;
                  }
                  goto LAB_1829eefec;
                }
                break;
              }
              plVar12 = plVar12 + 1;
            } while (plVar12 != plVar17);
          }
          if (*(long *)(lVar15 + 0x110) == 0) {
            uVar10 = func_0x000188072ef0(0,0);
            _CGSEncodeEventRecord(lVar15,__ZL30encode_event_tap_data_callbackPKvmPv,uVar10);
            *(undefined8 *)(lVar15 + 0x110) = uVar10;
          }
          uVar10 = func_0x000188080900(0x118,0x10e0c4021010918);
          _CGSDeepCopyEventRecord(uVar10,lVar15);
          puVar2 = *(undefined8 **)(param_1 + 0x60);
          if (puVar2 < *(undefined8 **)(param_1 + 0x68)) {
            puVar9 = puVar2 + 1;
            *puVar2 = uVar10;
          }
          else {
            puVar9 = (undefined8 *)
                     __ZNSt3__16vectorIP12CGColorSpaceNS_9allocatorIS2_EEE24__emplace_back_slow_pathIJRKS2_EEEPS2_DpOT_
                               (local_130,uVar10);
          }
          *(undefined8 **)(param_1 + 0x60) = puVar9;
          uVar24 = *(undefined8 *)(param_1 + 0x70);
          uVar10 = func_0x000188072f20(*(undefined8 *)(lVar15 + 0x110));
          param_3 = (undefined1 **)func_0x000188072f30(*(undefined8 *)(lVar15 + 0x110));
          func_0x000188072ed0(uVar24,uVar10);
LAB_1829eefec:
          plVar18 = plVar18 + 1;
        } while (plVar18 != local_128);
      }
      if (*(long *)(param_1 + 0x78) != *(long *)(param_1 + 0x80)) {
        if (*(long *)(param_1 + 0x70) != 0) {
          func_0x000188073780();
        }
        *(undefined8 *)(param_1 + 0x70) = 0;
        __ZL18arm_withheld_timerP11CGXEventTap(param_1);
      }
      unaff_x21 = (char *)0x0;
    }
    uVar8 = 0;
    if (local_108 != (long *)0x0) {
      uVar8 = func_0x0001880808d0();
    }
    ppuVar20 = (undefined1 **)unaff_x21;
    if ((int)unaff_x21 == 0) goto LAB_1829ee8d8;
  }
  else {
LAB_1829ee7e0:
    if ((*(byte *)(param_1 + 0x51) & 1) == 0) {
      local_f0 = (undefined1 *)0x0;
      uStack_e8 = 0;
      uStack_e6 = 0;
      uStack_e0 = 0;
      uStack_de = 0;
      uStack_dc = 0;
      param_3 = &local_f0;
      uVar8 = __ZL19post_event_tap_dataP11CGXEventTapjRNSt3__16vectorIP14SLSEventRecordNS1_9allocatorIS4_EEEE
                        (param_1,0xfffffffe);
      if ((int)uVar8 == 0) {
        *(undefined1 *)(param_1 + 0x51) = 1;
      }
    }
LAB_1829ee838:
    if ((((*(byte *)(param_1 + 0x4d) & 1) != 0) || (*(char *)(param_1 + 0x4f) == '\x01')) &&
       ((*(byte *)(param_1 + 0x52) & 1) == 0)) {
      local_f0 = (undefined1 *)0x0;
      uStack_e8 = 0;
      uStack_e6 = 0;
      uStack_e0 = 0;
      uStack_de = 0;
      uStack_dc = 0;
      param_3 = &local_f0;
      uVar8 = __ZL19post_event_tap_dataP11CGXEventTapjRNSt3__16vectorIP14SLSEventRecordNS1_9allocatorIS4_EEEE
                        (param_1,0xffffffff);
      if ((int)uVar8 == 0) {
        *(undefined1 *)(param_1 + 0x52) = 1;
        *(undefined1 *)(param_1 + 0x4d) = 1;
      }
    }
    if (((*(char *)(param_1 + 0x50) == '\x01') && ((*(byte *)(param_1 + 0x4d) & 1) == 0)) &&
       ((*(byte *)(param_1 + 0x53) & 1) == 0)) {
      local_f0 = (undefined1 *)0x0;
      uStack_e8 = 0;
      uStack_e6 = 0;
      uStack_e0 = 0;
      uStack_de = 0;
      uStack_dc = 0;
      param_3 = &local_f0;
      uVar8 = __ZL19post_event_tap_dataP11CGXEventTapjRNSt3__16vectorIP14SLSEventRecordNS1_9allocatorIS4_EEEE
                        (param_1,0xffffffff);
      if ((int)uVar8 == 0) {
        *(undefined1 *)(param_1 + 0x53) = 1;
      }
    }
    pcVar26 = "disabled";
    if (pcVar25 != (char *)0x0) {
      pcVar26 = pcVar25;
    }
LAB_1829ee8d0:
    unaff_x21 = (char *)0x0;
    ppuVar20 = (undefined1 **)0x1;
LAB_1829ee8d8:
    ppuVar23 = _default_log;
    if ((((int)ppuVar20 != 0) && ((*(byte *)(param_1 + 0x104) & 1) != 0)) && ((uVar1 & 1) == 0)) {
      if ((long *)*param_2 == (long *)param_2[1]) {
        uVar19 = 0;
      }
      else {
        uVar19 = (ulong)*(uint *)(*(long *)*param_2 + 8);
      }
      uVar8 = func_0x0001880770b0(_default_log,0);
      unaff_x21 = (char *)ppuVar23;
      if ((int)uVar8 != 0) {
        pcVar25 = "unknown";
        if (pcVar26 != (char *)0x0) {
          pcVar25 = pcVar26;
        }
        lVar15 = 1L << (uVar19 & 0x3f);
        local_f0 = (undefined1 *)CONCAT44(*(undefined4 *)(param_1 + 0x20),(int)DAT_182c5d168);
        uStack_e8 = 0x820;
        uStack_e6 = SUB86(pcVar25,0);
        uStack_e0 = 0;
        uStack_de = 0x400;
        uStack_dc = (undefined4)uVar19;
        local_d8 = 0x400;
        local_d6 = (undefined2)lVar15;
        uStack_d4 = (undefined2)((ulong)lVar15 >> 0x10);
        local_d2 = 0x400;
        local_d0 = (undefined4)*(undefined8 *)(param_1 + 0x30);
        param_3 = (undefined1 **)0x0;
        uVar8 = func_0x000188075f70(&MACH_HEADER,ppuVar23,0,
                                    "tap 0x%x filter bypassed (%s) event %d (0x%x vs 0x%x)",
                                    &local_f0,0x24);
      }
    }
  }
  if ((int)ppuVar20 != 0 || (uVar1 & 1) != 0) {
    unaff_x21 = (char *)(ulong)*(uint *)(param_1 + 0x20);
    param_1 = (ulong)*(uint *)(param_1 + 0x24);
    __ZNSt3__16vectorIP14SLSEventRecordNS_9allocatorIS2_EEEC2B9nqn220106ERKS5_(local_120,param_2);
    param_3 = local_120;
    __ZL30post_event_vector_after_tap_idjjNSt3__16vectorIP14SLSEventRecordNS_9allocatorIS2_EEEE
              (unaff_x21,param_1);
    uVar8 = 0;
    if (local_120[0] != (undefined1 *)0x0) {
      uVar8 = func_0x0001880808d0();
    }
  }
LAB_1829ee9cc:
  if (*_DAT_1e01eb5c8 == local_80) {
    return uVar8;
  }
  auVar28 = func_0x00018806c140();
  pcStack_138 = __ZL30encode_event_tap_data_callbackPKvmPv;
  lStack_168 = *_DAT_1e01eb5c8;
  uStack_16c = auVar28._8_4_;
  uStack_170 = 0;
  ppuStack_160 = ppuVar20;
  ppuStack_158 = (undefined1 **)unaff_x21;
  uStack_150 = param_1;
  puStack_148 = param_2;
  puStack_140 = auStack_78 + 0x68;
  func_0x000188072ed0(param_3,&uStack_170,8);
  func_0x000188072ed0(param_3,auVar28._0_8_,auVar28._8_8_);
  if (*_DAT_1e01eb5c8 == lStack_168) {
    return 0;
  }
  uVar8 = func_0x00018806c140();
  if (__ZL19sCGXEventTapTimeout == 0.0) {
    uVar19 = uVar8;
    if (*(char *)(uVar8 + 0x90) == '\x01') {
      uVar19 = _deschedule_callback(&_gMainThreadQueue,__ZL20withheld_timer_firedPvd,uVar8);
      *(undefined1 *)(uVar8 + 0x90) = 0;
    }
  }
  else {
    dVar27 = *(double *)(uVar8 + 0xd0);
    if (dVar27 == 0.0) {
      dVar27 = (double)_SLSCurrentRealTime();
    }
    if (*(char *)(uVar8 + 0x90) == '\x01') {
      _deschedule_callback(&_gMainThreadQueue,__ZL20withheld_timer_firedPvd,uVar8);
      *(undefined1 *)(uVar8 + 0x90) = 0;
    }
    if (___sessionControlRef == 0) {
      uVar10 = 0;
    }
    else {
      uVar10 = *(undefined8 *)(___sessionControlRef + 0x20);
    }
    uVar19 = _reschedule_callback_on_session
                       (dVar27 + __ZL19sCGXEventTapTimeout,&_gMainThreadQueue,
                        __ZL20withheld_timer_firedPvd,uVar8,uVar10,0,0);
    *(undefined1 *)(uVar8 + 0x90) = 1;
  }
  return uVar19;
}

