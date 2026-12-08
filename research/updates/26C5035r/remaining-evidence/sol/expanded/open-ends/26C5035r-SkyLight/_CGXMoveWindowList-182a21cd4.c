
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _CGXMoveWindowList(float param_1,double param_2,ulong param_3,long param_4,uint param_5,
                        long param_6)

{
  uint *puVar1;
  uint uVar2;
  double dVar3;
  double dVar4;
  code *pcVar5;
  bool bVar6;
  bool bVar7;
  bool bVar8;
  int iVar9;
  int iVar10;
  long lVar11;
  long *plVar12;
  long lVar13;
  undefined4 *extraout_x1;
  uint *puVar14;
  long *plVar15;
  ulong unaff_x19;
  long *plVar16;
  long lVar17;
  long unaff_x20;
  long lVar18;
  int *piVar19;
  ulong uVar20;
  undefined8 uVar21;
  ulong uVar22;
  ulong uVar23;
  ulong uVar24;
  ulong unaff_x30;
  float fVar25;
  double dVar26;
  double extraout_d0;
  float fVar27;
  float fVar28;
  double dVar29;
  double dVar30;
  double dVar31;
  double unaff_d8;
  double unaff_d9;
  undefined4 uStack_1bc;
  long lStack_1b8;
  double dStack_1b0;
  double dStack_1a8;
  long lStack_1a0;
  ulong uStack_198;
  undefined1 *puStack_190;
  code *pcStack_188;
  long local_180;
  uint local_174;
  undefined1 **local_170;
  long local_168;
  double local_160;
  undefined8 uStack_158;
  double local_150;
  undefined8 uStack_148;
  long local_140;
  ulong local_138;
  undefined8 local_130;
  undefined1 *local_128;
  undefined1 *local_120;
  undefined1 *puStack_118;
  undefined1 *local_110;
  undefined1 *local_108;
  undefined1 *puStack_100;
  double local_f8;
  double dStack_f0;
  double local_e8;
  double dStack_e0;
  double local_d8;
  double dStack_d0;
  double local_c8;
  double dStack_c0;
  long local_b8;
  long local_b0;
  undefined8 uStack_a8;
  undefined1 *local_a0;
  undefined1 *puStack_98;
  undefined1 *puStack_90;
  undefined1 *puStack_88;
  long local_80;
  undefined1 auStack_78 [8];
  
  local_80 = *_DAT_1e01cbd68;
  if ((param_4 != 0) && (param_5 != 0)) {
    dVar30 = (double)(ulong)(uint)(int)param_1;
    fVar27 = SUB84(param_2,0);
    fVar28 = ABS((float)(int)param_1);
    param_2 = (double)(ulong)(uint)fVar28;
    fVar25 = ABS((float)(int)fVar27);
    bVar6 = false;
    if ((fVar28 < 1.0) && (bVar6 = false, !NAN(fVar25))) {
      bVar6 = fVar25 < 1.0;
    }
    if (bVar6) {
      lVar11 = 0;
      uVar20 = (ulong)param_5;
      unaff_x19 = 0xa0040bd48d6d6;
      plVar12 = (long *)0x0;
      do {
        lVar13 = __ZL12window_by_idj(*(undefined4 *)(param_4 + lVar11 * 4));
        plVar15 = plVar12;
        if (lVar13 != 0) {
          plVar15 = (long *)func_0x00018806c4f0(0x10,0xa0040bd48d6d6);
          *plVar15 = lVar13;
          plVar15[1] = (long)plVar12;
        }
        lVar11 = lVar11 + 1;
        uVar20 = uVar20 - 1;
        plVar12 = plVar15;
      } while (uVar20 != 0);
      if (plVar15 == (long *)0x0) {
        if (*_DAT_1e01cbd68 == local_80) {
          if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
            pcVar5 = (code *)SoftwareBreakpoint(0xc471,0x182a21eac);
            (*pcVar5)();
          }
          uVar20 = _WSWindowsClearInterimPositioning(param_3,0);
          return uVar20;
        }
        goto LAB_182a22478;
      }
      plVar12 = (long *)0x0;
      do {
        plVar16 = plVar15;
        plVar15 = (long *)plVar16[1];
        plVar16[1] = (long)plVar12;
        plVar12 = plVar16;
      } while (plVar15 != (long *)0x0);
      _WSWindowsClearInterimPositioning(param_3,plVar16);
      do {
        plVar12 = (long *)plVar16[1];
        param_3 = func_0x00018806c3d0(plVar16);
        plVar16 = plVar12;
      } while (plVar12 != (long *)0x0);
      unaff_x19 = 0;
      unaff_x20 = 0;
    }
    else {
      dVar31 = 3.533695169515649e+72;
      param_2 = 3.533695169515649e+72;
      bVar6 = false;
      bVar7 = false;
      bVar8 = false;
      if (fVar28 <= 2.1474836e+09) {
        bVar6 = false;
        bVar7 = false;
        bVar8 = true;
        if (!NAN(fVar25)) {
          bVar6 = fVar25 < 2.1474836e+09;
          bVar7 = fVar25 == 2.1474836e+09;
          bVar8 = false;
        }
      }
      unaff_x20 = param_4;
      if (bVar7 || bVar6 != bVar8) {
        uStack_158 = 0;
        uStack_148 = 0;
        unaff_x19 = 0;
        local_138 = 0;
        local_140 = 0;
        local_130 = 0xaaaaaaaa00000020;
        uVar20 = (ulong)param_5;
        local_160 = (double)(ulong)(uint)(int)fVar27;
        local_150 = dVar30;
        do {
          lVar11 = __ZL12window_by_idj(*(undefined4 *)(param_4 + unaff_x19 * 4));
          if (lVar11 != 0) {
            _CGXWindowArrayAppend(&local_140,lVar11);
          }
          unaff_x19 = unaff_x19 + 1;
          uVar20 = uVar20 - 1;
        } while (uVar20 != 0);
        uVar2 = (uint)local_138;
        uVar20 = local_138 & 0xffffffff;
        if ((uint)local_138 == 0) {
          param_3 = func_0x00018806c3d0(local_140);
        }
        else {
          puStack_98 = &SUB_aaaaaaaaaaaaaaaa;
          local_a0 = &SUB_aaaaaaaaaaaaaaaa;
          puStack_88 = &SUB_aaaaaaaaaaaaaaaa;
          puStack_90 = &SUB_aaaaaaaaaaaaaaaa;
          if ((uint)local_138 < 0x21) {
            local_170 = &local_a0;
          }
          else {
            local_170 = (undefined1 **)
                        func_0x00018806c4f0((long)(int)(uint)local_138,0x100004077774924);
          }
          local_180 = param_6;
          if (1 < (int)uVar2) {
            func_0x000188077530(local_140,uVar20,8,__ZL11zWinComparePKvS0_);
          }
          uVar24 = 0;
          local_174 = 0;
          fVar27 = SUB84(local_150,0);
          unaff_d8 = (double)fVar27;
          fVar25 = SUB84(local_160,0);
          unaff_d9 = (double)fVar25;
          local_168 = local_140;
          local_150 = (double)CONCAT44(fVar25,fVar25);
          uStack_148 = CONCAT44(fVar25,fVar25);
          param_2 = (double)CONCAT44(fVar27,fVar27);
          uStack_158 = CONCAT44(fVar27,fVar27);
          local_160 = param_2;
          do {
            lVar11 = *(long *)(local_168 + uVar24 * 8);
            if (lVar11 != 0) {
              uVar21 = *(undefined8 *)(lVar11 + 0x180);
              plVar12 = (long *)__ZN2WS8Displays9CAManagerEv();
              plVar12 = (long *)(**(code **)(*plVar12 + 0x68))();
              local_b0 = 0;
              uStack_a8 = 0;
              local_b8 = 0;
              __ZNSt3__16vectorINS_10shared_ptrIN2WS8Displays7DisplayEEENS_9allocatorIS5_EEE16__init_with_sizeB9nqn220106IPS5_SA_EEvT_T0_m
                        (&local_b8,*plVar12,plVar12[1],plVar12[1] - *plVar12 >> 4);
              if (local_b0 - local_b8 == 0x10) {
                __ZNSt3__16vectorINS_10shared_ptrIN2WS7SurfaceEEENS_9allocatorIS4_EEE16__destroy_vectorclB9nqn220106Ev
                          (&local_b8);
                *(undefined1 *)((long)local_170 + uVar24) = 0;
              }
              else {
                local_d8 = (double)func_0x00018807f0d0(uVar21);
                local_f8 = local_d8 + unaff_d8;
                dStack_f0 = param_2 + unaff_d9;
                local_108 = &SUB_aaaaaaaaaaaaaaaa;
                puStack_100 = &SUB_aaaaaaaaaaaaaaaa;
                local_110 = &SUB_aaaaaaaaaaaaaaaa;
                local_e8 = dVar31;
                dStack_e0 = dVar30;
                dStack_d0 = param_2;
                local_c8 = dVar31;
                dStack_c0 = dVar30;
                plVar12 = (long *)__ZN2WS8Displays9CAManagerEv();
                (**(code **)(*plVar12 + 0xd8))(&local_110,plVar12,&local_d8);
                local_120 = &SUB_aaaaaaaaaaaaaaaa;
                puStack_118 = &SUB_aaaaaaaaaaaaaaaa;
                local_128 = &SUB_aaaaaaaaaaaaaaaa;
                plVar12 = (long *)__ZN2WS8Displays9CAManagerEv();
                (**(code **)(*plVar12 + 0xd8))(&local_128,plVar12,&local_f8);
                if ((long)local_108 - (long)local_110 == (long)local_120 - (long)local_128) {
                  if (local_108 != local_110) {
                    uVar23 = 0;
                    uVar22 = 1;
                    do {
                      iVar10 = (**(code **)(**(long **)(local_110 + uVar23 * 0x10) + 0x28))();
                      iVar9 = (**(code **)(**(long **)(local_128 + uVar23 * 0x10) + 0x28))();
                      if (iVar10 != iVar9) goto LAB_182a220b0;
                      bVar6 = uVar22 < (ulong)((long)local_108 - (long)local_110 >> 4);
                      uVar23 = uVar22;
                      uVar22 = (ulong)((int)uVar22 + 1);
                    } while (bVar6);
                  }
                  bVar6 = false;
                }
                else {
LAB_182a220b0:
                  bVar6 = true;
                }
                __ZNSt3__16vectorINS_10shared_ptrIN2WS7SurfaceEEENS_9allocatorIS4_EEE16__destroy_vectorclB9nqn220106Ev
                          (&local_128);
                __ZNSt3__16vectorINS_10shared_ptrIN2WS7SurfaceEEENS_9allocatorIS4_EEE16__destroy_vectorclB9nqn220106Ev
                          (&local_110);
                __ZNSt3__16vectorINS_10shared_ptrIN2WS7SurfaceEEENS_9allocatorIS4_EEE16__destroy_vectorclB9nqn220106Ev
                          (&local_b8);
                *(bool *)((long)local_170 + uVar24) = bVar6;
                if (bVar6) {
                  local_174 = local_174 | (*(byte *)(lVar11 + 0x83) & 2) >> 1;
                }
              }
              if (*(long *)(lVar11 + 0x438) != 0) {
                _CGXSynchronizeSurfaces(lVar11,param_3);
              }
              lVar13 = _CGXCreateScreenVisibleFrameShapeForWindow(lVar11);
              if (((*(byte *)(lVar11 + 0x975) >> 2 & 1) == 0) &&
                 (puVar14 = *(uint **)(lVar11 + 0x8b0), puVar14 != (uint *)0x0)) {
                uVar23 = (ulong)*puVar14;
                if (0 < (int)*puVar14) {
                  lVar18 = 0;
                  do {
                    puVar1 = puVar14 + lVar18 * 0x48 + 8;
                    *(ulong *)(puVar1 + 2) =
                         CONCAT44((float)((ulong)uStack_158 >> 0x20) +
                                  (float)((ulong)*(undefined8 *)(puVar1 + 2) >> 0x20),
                                  (float)uStack_158 + (float)*(undefined8 *)(puVar1 + 2));
                    *(ulong *)puVar1 =
                         CONCAT44((float)((ulong)local_160 >> 0x20) +
                                  (float)((ulong)*(undefined8 *)puVar1 >> 0x20),
                                  SUB84(local_160,0) + (float)*(undefined8 *)puVar1);
                    *(ulong *)(puVar1 + 6) =
                         CONCAT44((float)((ulong)uStack_148 >> 0x20) +
                                  (float)((ulong)*(undefined8 *)(puVar1 + 6) >> 0x20),
                                  (float)uStack_148 + (float)*(undefined8 *)(puVar1 + 6));
                    *(ulong *)(puVar1 + 4) =
                         CONCAT44((float)((ulong)local_150 >> 0x20) +
                                  (float)((ulong)*(undefined8 *)(puVar1 + 4) >> 0x20),
                                  SUB84(local_150,0) + (float)*(undefined8 *)(puVar1 + 4));
                    _mesh_cell_initialize();
                    lVar18 = lVar18 + 1;
                    uVar23 = uVar23 - 1;
                  } while (uVar23 != 0);
                }
                if (*(long *)(lVar11 + 0x8b8) != 0) {
                  func_0x00018806c3d0();
                  *(undefined8 *)(lVar11 + 0x8b8) = 0;
                }
              }
              lVar18 = 0;
              do {
                puVar14 = *(uint **)(lVar11 + 0x3f0 + lVar18 * 8);
                if ((puVar14 != (uint *)0x0) && (uVar23 = (ulong)*puVar14, 0 < (int)*puVar14)) {
                  lVar17 = 0;
                  do {
                    puVar1 = puVar14 + lVar17 * 0x48 + 8;
                    *(ulong *)(puVar1 + 2) =
                         CONCAT44((float)((ulong)uStack_158 >> 0x20) +
                                  (float)((ulong)*(undefined8 *)(puVar1 + 2) >> 0x20),
                                  (float)uStack_158 + (float)*(undefined8 *)(puVar1 + 2));
                    *(ulong *)puVar1 =
                         CONCAT44((float)((ulong)local_160 >> 0x20) +
                                  (float)((ulong)*(undefined8 *)puVar1 >> 0x20),
                                  SUB84(local_160,0) + (float)*(undefined8 *)puVar1);
                    *(ulong *)(puVar1 + 6) =
                         CONCAT44((float)((ulong)uStack_148 >> 0x20) +
                                  (float)((ulong)*(undefined8 *)(puVar1 + 6) >> 0x20),
                                  (float)uStack_148 + (float)*(undefined8 *)(puVar1 + 6));
                    *(ulong *)(puVar1 + 4) =
                         CONCAT44((float)((ulong)local_150 >> 0x20) +
                                  (float)((ulong)*(undefined8 *)(puVar1 + 4) >> 0x20),
                                  SUB84(local_150,0) + (float)*(undefined8 *)(puVar1 + 4));
                    _mesh_cell_initialize();
                    lVar17 = lVar17 + 1;
                    uVar23 = uVar23 - 1;
                  } while (uVar23 != 0);
                }
                lVar18 = lVar18 + 1;
              } while (lVar18 != 9);
              param_2 = unaff_d9;
              dVar31 = local_150;
              dVar30 = local_160;
              lVar18 = func_0x00018807f010(unaff_d8,*(undefined8 *)(lVar11 + 0x180));
              __ZN9CGXWindow18set_shape_internalEP15CGSRegionObject(lVar11,lVar18);
              if (lVar18 != 0) {
                func_0x000188073780(lVar18);
              }
              lVar17 = _CGXCreateScreenVisibleFrameShapeForWindow(lVar11);
              lVar18 = lVar13;
              if (lVar17 != 0) {
                lVar18 = func_0x00018807efe0(lVar13,lVar17);
                if (lVar13 != 0) {
                  func_0x000188073780(lVar13);
                }
                func_0x000188073780(lVar17);
              }
              _CGXInvalidateDisplayShape(param_3,lVar11,lVar18);
              if (lVar18 != 0) {
                func_0x000188073780(lVar18);
              }
            }
            uVar24 = uVar24 + 1;
          } while (uVar24 < uVar20);
          _CGXScheduleUpdateAllDisplays(param_3,0,&cfstringStruct_1e2259f10);
          unaff_x20 = local_180;
          unaff_x19 = 0;
          do {
            piVar19 = *(int **)(local_140 + unaff_x19 * 8);
            if ((piVar19 != (int *)0x0) && ((*(byte *)((long)piVar19 + 0x973) >> 4 & 1) != 0)) {
              LOAcquire();
              *(int *)(*(long *)(piVar19 + 0x24) + 4) = *(int *)(*(long *)(piVar19 + 0x24) + 4) + 1;
              LORelease();
              dVar29 = param_2;
              dVar26 = dVar31;
              if (*(long *)(piVar19 + 0xc) != 0) {
                if ((___sessionControlRef == 0) || (*(long *)(___sessionControlRef + 0x20) == 0)) {
                  lVar11 = 0;
                }
                else {
                  lVar11 = *(long *)(*(long *)(___sessionControlRef + 0x20) + 0xd8);
                }
                if ((((*(long *)(piVar19 + 0x98) != 0) &&
                     ((*(byte *)(*(long *)(piVar19 + 0x98) + 0x10) >> 2 & 1) != 0)) &&
                    (plVar12 = (long *)__ZL22GetSystemStatusBarItemPK9CGXWindow(piVar19),
                    plVar12 != (long *)0x0)) &&
                   ((plVar12[9] != 0 &&
                    (plVar15 = *(long **)(plVar12[9] + 0xa8), plVar15 != (long *)0x0)))) {
                  do {
                    if (*plVar15 == *plVar12) {
                      _CGXUpdateMenuBarLayers();
                      break;
                    }
                    plVar15 = (long *)plVar15[1];
                  } while (plVar15 != (long *)0x0);
                }
                _WSPackagesScheduleCoalescedWindowMoveEventIfNeeded(piVar19,unaff_x20);
                dVar29 = param_2;
                dVar26 = dVar31;
                if (*(int *)(lVar11 + 0x25c) == *piVar19) {
                  if ((___sessionControlRef == 0) || (*(long *)(___sessionControlRef + 0x20) == 0))
                  {
                    uVar21 = 0;
                  }
                  else {
                    uVar21 = *(undefined8 *)(*(long *)(___sessionControlRef + 0x20) + 0xd8);
                  }
                  local_d8 = -NAN;
                  dStack_d0 = -NAN;
                  iVar10 = _CGXGetCurrentCursorLocation(&local_d8);
                  dVar4 = dStack_d0;
                  dVar3 = local_d8;
                  dVar29 = param_2;
                  dVar26 = dVar31;
                  if (iVar10 == 0) {
                    dVar26 = (double)_WSCurrentUntransformedWindowBounds(piVar19);
                    dVar29 = dVar4;
                    __ZL58_addDraggedWindowToDragSpaceAndUpdateFadeEffectAsNecessaryP9CGXWindow7CGPointb6CGRectP21CGXSessionPackageData
                              (dVar3,dVar4,dVar26,param_2,dVar31,dVar30,piVar19,0,uVar21);
                    dVar30 = param_2;
                    unaff_d8 = dVar3;
                    unaff_d9 = dVar4;
                  }
                }
                _PKGWindowReassociateSpacesByGeometryIfNeeded(piVar19);
                _PKGSpaceEvaluateSafeApertureForWindow(piVar19);
              }
              param_2 = dVar29;
              dVar31 = dVar26;
              if (*(char *)((long)local_170 + unaff_x19) == '\x01') {
                _CGXPostWindowNotification(piVar19,0x325);
                param_2 = dVar29;
                dVar31 = dVar26;
              }
              _CGXPostWindowNotification(piVar19,0x326);
              uVar20 = local_138 & 0xffffffff;
            }
            unaff_x19 = unaff_x19 + 1;
          } while (unaff_x19 < uVar20);
          lVar11 = __ZN12_GLOBAL__N_116get_session_dataEv();
          *(undefined1 *)(lVar11 + 0x58) = 1;
          __ZN29WSSessionStructuralRegionData14handle_changesEv();
          param_3 = func_0x00018806c3d0(local_140);
          if ((local_170 != (undefined1 **)0x0) && (&local_a0 != local_170)) {
            param_3 = func_0x00018806c3d0(local_170);
          }
          if ((local_174 & 1) != 0) {
            param_3 = _CGXUpdateDoNotDimStateForWindows(0,0,1);
          }
        }
      }
    }
  }
  param_4 = unaff_x20;
  if (*_DAT_1e01cbd68 == local_80) {
    return param_3;
  }
LAB_182a22478:
  uVar20 = func_0x00018806c140();
  pcStack_188 = _WSWindowMove;
  lStack_1b8 = *_DAT_1e01cbd68;
  dStack_1b0 = unaff_d9;
  dStack_1a8 = unaff_d8;
  lStack_1a0 = param_4;
  uStack_198 = unaff_x19;
  puStack_190 = auStack_78 + 0x68;
  if (extraout_x1 != (undefined4 *)0x0) {
    dVar30 = param_2;
    dVar31 = (double)func_0x00018807f0d0(*(undefined8 *)(extraout_x1 + 0x60));
    uStack_1bc = *extraout_x1;
    uVar20 = _CGXMoveWindowList((float)(extraout_d0 - dVar31),(float)(param_2 - dVar30),uVar20,
                                &uStack_1bc,1,0);
  }
  if (*_DAT_1e01cbd68 == lStack_1b8) {
    return uVar20;
  }
  lVar11 = func_0x00018806c140();
  lVar13 = *(long *)(lVar11 + 0x40);
  if (lVar13 == 0) {
    lVar13 = *(long *)(lVar11 + 0x30);
  }
  lVar11 = __ZNK9CGXWindow38resolve_activation_dependent_ownershipEP13CGXConnection(lVar11,lVar13);
  uVar20 = 0;
  if (lVar11 != 0) {
    lVar13 = _WSForegroundProcessConnection();
    uVar20 = 0;
    if (lVar13 != 0) {
      uVar20 = (ulong)(*(int *)(lVar13 + 0x268) == *(int *)(lVar11 + 0x268));
    }
  }
  return uVar20;
}

