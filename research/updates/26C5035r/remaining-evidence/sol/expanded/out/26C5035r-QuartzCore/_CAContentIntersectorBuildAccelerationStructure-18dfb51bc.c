
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _CAContentIntersectorBuildAccelerationStructure
                (float param_1,double param_2,double param_3,double param_4,ulong param_5,
                long *param_6,uint param_7,uint param_8,uint param_9,int param_10,long param_11,
                uint *param_12,uint param_13)

{
  double *pdVar1;
  ulong *puVar2;
  uint uVar3;
  uint6 uVar4;
  uint6 uVar5;
  ulong uVar6;
  double *pdVar7;
  bool bVar8;
  bool bVar9;
  bool bVar10;
  long lVar11;
  long lVar12;
  double *pdVar13;
  ulong *puVar14;
  long *plVar15;
  double *extraout_x1;
  uint uVar16;
  ulong uVar17;
  short sVar18;
  ulong uVar19;
  uint uVar20;
  uint uVar21;
  ulong uVar22;
  long *unaff_x19;
  ulong uVar23;
  ulong uVar24;
  ulong uVar25;
  int iVar26;
  uint uVar27;
  ulong uVar28;
  short sVar29;
  short sVar30;
  short sVar31;
  undefined4 extraout_s0;
  undefined4 extraout_var;
  undefined8 uVar32;
  char cVar33;
  ushort uVar34;
  ushort uVar35;
  ushort uVar36;
  float fVar37;
  double dVar38;
  float fVar39;
  double dVar40;
  double dVar41;
  float fVar42;
  undefined1 auVar43 [12];
  undefined1 *puStack_9d0;
  double dStack_9c8;
  double dStack_9c0;
  double dStack_9b8;
  undefined8 uStack_9a8;
  undefined1 *puStack_9a0;
  double dStack_998;
  double dStack_990;
  double dStack_988;
  float fStack_980;
  float fStack_97c;
  double dStack_978;
  double dStack_970;
  double dStack_968;
  double dStack_960;
  undefined8 uStack_958;
  double dStack_950;
  double dStack_948;
  double dStack_940;
  undefined8 uStack_938;
  undefined8 uStack_930;
  undefined8 uStack_928;
  undefined8 uStack_920;
  long lStack_918;
  ulong uStack_910;
  long *plStack_908;
  long *plStack_900;
  code *pcStack_8f8;
  long local_8e8;
  uint local_8dc;
  double *local_8d8;
  double *local_8d0;
  double *local_8c8;
  long local_8c0;
  ulong uStack_8b8;
  ulong local_8b0;
  ulong uStack_8a8;
  long local_8a0;
  ulong uStack_898;
  ulong local_890;
  ulong uStack_888;
  ulong local_880 [256];
  long local_80 [2];
  
  fVar37 = (float)param_5;
  plVar15 = local_80 + 0xe;
  local_80[0] = *_DAT_1e01cbd68;
  if (param_6 == (long *)0x0) {
    uVar23 = 0;
    goto LAB_18dfb57f4;
  }
  uVar23 = 0;
  if ((((param_7 == 0) || (param_8 == 0)) || (param_9 == 0)) || (param_10 != 0x42475241))
  goto LAB_18dfb57f4;
  uVar23 = 0;
  if (param_11 == 0) goto LAB_18dfb57f4;
  param_2 = 5.26354424712089e-315;
  if ((1.0 <= param_1) || (param_9 < param_7 << 2)) goto LAB_18dfb57f4;
  param_2 = 5.26354424712089e-315;
  if (param_1 <= 1.0) {
    param_2 = (double)(ulong)(uint)param_1;
  }
  dVar38 = 0.0;
  if (0.0 <= param_1) {
    dVar38 = param_2;
  }
  uVar24 = (ulong)param_7;
  uVar25 = (ulong)param_8;
  local_8dc = param_13;
  lVar11 = func_0x00019011a840((ulong)param_8 * (ulong)param_7,0x1000c0077774924);
  func_0x0001900f5c30(lVar11,(ulong)param_8 * (ulong)param_7);
  uStack_888 = (ulong)param_9;
  local_8c0 = lVar11;
  uStack_8b8 = uVar25;
  local_8b0 = uVar24;
  uStack_8a8 = uVar24;
  local_8a0 = param_11;
  uStack_898 = uVar25;
  local_890 = uVar24;
  lVar12 = func_0x000190118890(&local_8a0,&local_8c0,3,0);
  fVar37 = (float)param_5;
  uVar23 = 0;
  if (lVar12 == 0) {
    local_8e8 = lVar11;
    func_0x0001900f5c30(local_880,0x800);
    lVar11 = func_0x00019011ad50(&local_8c0,local_880,0);
    fVar37 = (float)param_5;
    uVar23 = (ulong)(lVar11 == 0);
    if (lVar11 == 0) {
      if (local_880[0] != param_8 * param_7) {
        if (local_880[0] == 0) {
          iVar26 = (int)local_80;
          lVar11 = 8;
          do {
            if (*(long *)((long)local_880 + lVar11) != 0) goto LAB_18dfb533c;
            lVar11 = lVar11 + 8;
          } while (lVar11 != 0x800);
        }
        else {
          lVar11 = 0;
LAB_18dfb533c:
          iVar26 = (int)local_880 + (int)lVar11;
        }
        uVar21 = (uint)(iVar26 - (int)local_880) >> 3 & 0xff;
        uVar27 = (uint)((float)uVar21 + (float)(uVar21 ^ 0xff) * SUB84(dVar38,0));
        local_8d8 = (double *)0x0;
        local_8d0 = (double *)0x0;
        local_8c8 = (double *)0x0;
        __ZNSt3__16vectorIN2CA11GenericRectItEENS_9allocatorIS3_EEE7reserveEm(&local_8d8,uVar25);
        uVar6 = DAT_18e25ded0;
        uVar28 = 0;
        uVar21 = param_7 - 1;
        lVar11 = local_8e8;
LAB_18dfb5398:
        if (uVar28 == *(ushort *)((long)param_12 + 2)) {
          param_2 = (double)((ulong)(ushort)*param_12 | uVar28 << 0x10 | 0x1000100000000);
        }
        else {
          param_2 = 0.0;
        }
        uVar17 = 0;
        lVar12 = lVar11 + uVar28 * uVar24;
        do {
          if (uVar27 < *(byte *)(lVar12 + uVar17)) {
            uVar16 = (uint)uVar17;
            if (uVar16 != param_7) {
              uVar3 = uVar16;
              if (uVar21 <= uVar16) {
                uVar3 = uVar21;
              }
              uVar22 = (ulong)uVar21;
              uVar20 = uVar21;
              goto joined_r0x00018dfb5400;
            }
            break;
          }
          uVar17 = uVar17 + 1;
        } while (uVar24 != uVar17);
        goto LAB_18dfb54c4;
      }
      puVar2 = (ulong *)param_6[1];
      if (puVar2 < (ulong *)param_6[2]) {
        puVar14 = puVar2 + 1;
        *puVar2 = (ulong)*param_12 | 0x1000100000000;
      }
      else {
        puVar14 = (ulong *)__ZNSt3__16vectorIN2CA11GenericRectItEENS_9allocatorIS3_EEE24__emplace_back_slow_pathIJRKS3_EEEPS3_DpOT_
                                     (param_6);
      }
      param_6[1] = (long)puVar14;
    }
    goto LAB_18dfb57e8;
  }
  goto LAB_18dfb57ec;
joined_r0x00018dfb5400:
  uVar19 = (ulong)uVar3;
  if (uVar20 <= uVar16) goto LAB_18dfb5424;
  if (uVar27 < *(byte *)(lVar12 + uVar22)) {
    uVar19 = uVar22;
    goto LAB_18dfb5424;
  }
  uVar22 = uVar22 - 1;
  uVar20 = (uint)uVar22;
  goto joined_r0x00018dfb5400;
LAB_18dfb5424:
  sVar29 = (short)uVar17;
  sVar18 = ((short)uVar19 - sVar29) + 1;
  uVar16 = CONCAT22((short)uVar28,sVar29);
  param_3 = (double)CONCAT26(1,CONCAT24(sVar18,uVar16));
  sVar30 = (short)((ulong)param_2 >> 0x20);
  sVar31 = (short)((ulong)param_2 >> 0x30);
  uVar36 = NEON_umaxv(CONCAT26(-(ushort)(sVar31 == 0),
                               CONCAT24(-(ushort)(sVar30 == 0),
                                        CONCAT22(-(ushort)(sVar31 == 0),-(ushort)(sVar30 == 0)))),2)
  ;
  uVar17 = CONCAT24(-(ushort)(sVar18 == 0),(uint)(ushort)-(ushort)(sVar18 == 0)) & uVar6;
  uVar34 = (short)uVar17 + (short)(uVar17 >> 0x20);
  if ((uVar36 & 1) == 0) {
    param_4 = (double)NEON_umin((ulong)param_2 & 0xffffffff,(ulong)uVar16,2);
    param_5 = (ulong)CONCAT22((short)((ulong)param_2 >> 0x10) + sVar31,SUB82(param_2,0) + sVar30);
    uVar32 = NEON_umax(param_5,(ulong)CONCAT22((short)uVar28 + 1,sVar29 + sVar18),2);
    param_3 = (double)CONCAT44(CONCAT22((short)((ulong)uVar32 >> 0x10) -
                                        (short)((ulong)param_4 >> 0x10),
                                        (short)uVar32 - SUB82(param_4,0)),SUB84(param_4,0));
    if ((uVar34 & 0xf) == 0) {
      param_2 = param_3;
    }
  }
  else {
    param_5 = (ulong)(uVar34 & 0xf0f);
    cVar33 = -((uVar34 & 0xf) == 0);
    param_4 = (double)CONCAT17(cVar33,CONCAT16(cVar33,CONCAT15(cVar33,CONCAT14(cVar33,CONCAT13(
                                                  cVar33,CONCAT12(cVar33,CONCAT11(cVar33,cVar33)))))
                                              ));
    param_2 = (double)((ulong)param_2 ^ ((ulong)param_2 ^ (ulong)param_3) & (ulong)param_4);
  }
LAB_18dfb54c4:
  uVar3 = (uint)((ulong)param_2 >> 0x20);
  uVar36 = (ushort)((ulong)param_2 >> 0x30);
  uVar16 = uVar3 & 0xffff;
  if ((uint)uVar36 <= (uVar3 & 0xffff)) {
    uVar16 = (uint)uVar36;
  }
  if (uVar16 != 0) {
    if (((local_8d8 == local_8d0) ||
        ((uint)*(ushort *)(local_8d0 + -1) != (SUB84(param_2,0) & 0xffff))) ||
       (((uint)*(ushort *)((long)local_8d0 + -4) != (uVar3 & 0xffff) ||
        ((uint)*(ushort *)((long)local_8d0 + -2) + (uint)*(ushort *)((long)local_8d0 + -6) !=
         SUB84(param_2,0) >> 0x10)))) {
      if (local_8d0 < local_8c8) {
        pdVar13 = local_8d0 + 1;
        *local_8d0 = param_2;
      }
      else {
        pdVar13 = (double *)
                  __ZNSt3__16vectorIN2CA11GenericRectItEENS_9allocatorIS3_EEE24__emplace_back_slow_pathIJRKS3_EEEPS3_DpOT_
                            (&local_8d8);
        lVar11 = local_8e8;
      }
      local_8d0 = pdVar13;
    }
    else {
      uVar4 = CONCAT24((short)((uint)*(undefined4 *)((long)local_8d0 + -4) >> 0x10),
                       *(undefined4 *)((long)local_8d0 + -4)) & 0xffff0000ffff;
      param_3 = (double)(ulong)uVar4;
      sVar29 = (short)uVar4;
      sVar18 = (short)(uVar4 >> 0x20);
      uVar34 = NEON_umaxv(CONCAT26(-(ushort)(sVar18 == 0),
                                   CONCAT24(-(ushort)(sVar29 == 0),
                                            CONCAT22(-(ushort)(sVar18 == 0),-(ushort)(sVar29 == 0)))
                                  ),2);
      sVar30 = (short)((ulong)param_2 >> 0x20);
      uVar17 = CONCAT26(-(ushort)(uVar36 == 0),
                        CONCAT24(-(ushort)(sVar30 == 0),
                                 CONCAT22(-(ushort)(uVar36 == 0),-(ushort)(sVar30 == 0)))) & uVar6;
      uVar35 = (short)uVar17 + (short)(uVar17 >> 0x10) + (short)(uVar17 >> 0x20) +
               (short)(uVar17 >> 0x30);
      param_4 = (double)(ulong)uVar35;
      bVar8 = (uVar35 & 0xf) == 0;
      if ((uVar34 & 1) == 0) {
        if (bVar8) {
          dVar38 = local_8d0[-1];
          param_4 = (double)NEON_umin((ulong)dVar38 & 0xffffffff,(ulong)param_2 & 0xffffffff,2);
          param_3 = (double)(ulong)CONCAT22((short)((ulong)dVar38 >> 0x10) + sVar18,
                                            SUB82(dVar38,0) + sVar29);
          param_5 = (ulong)uVar3;
          uVar32 = NEON_umax(param_3,(ulong)CONCAT22(uVar36 + (short)((ulong)param_2 >> 0x10),
                                                     sVar30 + SUB82(param_2,0)),2);
          param_2 = (double)CONCAT44(CONCAT22((short)((ulong)uVar32 >> 0x10) -
                                              (short)((ulong)param_4 >> 0x10),
                                              (short)uVar32 - SUB82(param_4,0)),SUB84(param_4,0));
          local_8d0[-1] = param_2;
        }
      }
      else if (bVar8) {
        local_8d0[-1] = param_2;
      }
    }
  }
  fVar37 = (float)param_5;
  uVar28 = uVar28 + 1;
  if (uVar28 == uVar25) goto LAB_18dfb55e8;
  goto LAB_18dfb5398;
LAB_18dfb55e8:
  uVar21 = 3000;
  if (local_8dc != 0) {
    uVar21 = local_8dc;
  }
  uVar24 = (ulong)uVar21;
  uVar28 = (long)local_8d0 - (long)local_8d8;
  uVar25 = (long)uVar28 >> 3;
  if (uVar25 < 3000) {
    if (uVar24 < uVar25) goto LAB_18dfb562c;
    if (local_8d0 != local_8d8) {
      uVar24 = uVar28 >> 3;
      goto LAB_18dfb562c;
    }
    pdVar13 = local_8d0;
  }
  else {
    if (2999 < uVar21) {
      uVar21 = 3000;
    }
    uVar24 = (ulong)uVar21;
LAB_18dfb562c:
    if ((uVar24 & 0xffffffff) < uVar25) {
      uVar21 = 0;
      uVar27 = (uint)uVar24;
      if (uVar27 != 0) {
        uVar21 = (uint)(uVar28 >> 3) / uVar27;
      }
      if (uVar21 * uVar27 < uVar25) {
        uVar21 = uVar21 + 1;
      }
      param_3 = (double)(ulong)(uint)(float)uVar21;
      fVar39 = (float)uVar25 / (float)uVar21;
      param_2 = (double)(ulong)(uint)fVar39;
      if (local_8d0 != local_8d8) {
        iVar26 = 0;
        uVar28 = 0;
        uVar24 = 1;
        uVar25 = 0;
        do {
          uVar17 = uVar24;
          pdVar13 = local_8d8 + uVar28;
          pdVar1 = local_8d8 + uVar25;
          uVar4 = CONCAT24((short)((uint)*(undefined4 *)((long)pdVar13 + 4) >> 0x10),
                           *(undefined4 *)((long)pdVar13 + 4)) & 0xffff0000ffff;
          param_3 = (double)(ulong)uVar4;
          uVar5 = CONCAT24((short)((uint)*(undefined4 *)((long)pdVar1 + 4) >> 0x10),
                           *(undefined4 *)((long)pdVar1 + 4)) & 0xffff0000ffff;
          param_2 = (double)(ulong)uVar5;
          sVar29 = (short)uVar4;
          sVar30 = (short)(uVar4 >> 0x20);
          uVar36 = NEON_umaxv(CONCAT26(-(ushort)(sVar30 == 0),
                                       CONCAT24(-(ushort)(sVar29 == 0),
                                                CONCAT22(-(ushort)(sVar30 == 0),
                                                         -(ushort)(sVar29 == 0)))),2);
          sVar18 = (short)uVar5;
          sVar31 = (short)(uVar5 >> 0x20);
          uVar24 = CONCAT26(-(ushort)(sVar31 == 0),
                            CONCAT24(-(ushort)(sVar18 == 0),
                                     CONCAT22(-(ushort)(sVar31 == 0),-(ushort)(sVar18 == 0)))) &
                   uVar6;
          uVar34 = (short)uVar24 + (short)(uVar24 >> 0x10) + (short)(uVar24 >> 0x20) +
                   (short)(uVar24 >> 0x30);
          param_4 = (double)(ulong)uVar34;
          bVar8 = (uVar34 & 0xf) == 0;
          if ((uVar36 & 1) == 0) {
            if (bVar8) {
              dVar38 = *pdVar13;
              dVar40 = *pdVar1;
              param_5 = (ulong)dVar40 & 0xffffffff;
              param_4 = (double)NEON_umin((ulong)dVar38 & 0xffffffff,param_5,2);
              param_3 = (double)(ulong)CONCAT22((short)((ulong)dVar38 >> 0x10) + sVar30,
                                                SUB82(dVar38,0) + sVar29);
              uVar32 = NEON_umax(param_3,(ulong)CONCAT22((short)((ulong)dVar40 >> 0x10) + sVar31,
                                                         SUB82(dVar40,0) + sVar18),2);
              param_2 = (double)CONCAT44(CONCAT22((short)((ulong)uVar32 >> 0x10) -
                                                  (short)((ulong)param_4 >> 0x10),
                                                  (short)uVar32 - SUB82(param_4,0)),SUB84(param_4,0)
                                        );
              *pdVar13 = param_2;
            }
          }
          else if (bVar8) {
            *pdVar13 = *pdVar1;
          }
          fVar37 = (float)param_5;
          iVar26 = iVar26 + 1;
          if ((uVar21 <= iVar26 - (int)uVar28 * uVar21) &&
             (uVar28 = (ulong)((int)uVar28 + 1),
             uVar17 < (ulong)((long)local_8d0 - (long)local_8d8 >> 3))) {
            local_8d8[uVar28] = local_8d8[uVar17];
          }
          uVar24 = (ulong)((int)uVar17 + 1);
          uVar25 = uVar17;
        } while (uVar17 < (ulong)((long)local_8d0 - (long)local_8d8 >> 3));
      }
      __ZNSt3__16vectorIN2CA11GenericRectItEENS_9allocatorIS3_EEE6resizeEm(&local_8d8,(int)fVar39);
      uVar28 = (long)local_8d0 - (long)local_8d8;
    }
    pdVar13 = local_8d8;
  }
  pdVar7 = local_8d0;
  pdVar1 = local_8d8;
  __ZNSt3__16vectorIN2CA11GenericRectItEENS_9allocatorIS3_EEE6resizeEm
            (param_6,(long)local_8d0 - (long)pdVar13 >> 2);
  dVar38 = (double)func_0x0001900f5f00(SUB84((double)(uVar28 >> 3 & 0xffffffff),0));
  iVar26 = (int)(uVar28 >> 3);
  uVar21 = ~(-1 << (ulong)((int)dVar38 + 1U & 0x1f)) - iVar26;
  uVar24 = (ulong)(iVar26 - uVar21);
  func_0x0001900f6000((uVar28 & 0x7fffffff8) + *param_6,pdVar1 + uVar24,
                      (long)pdVar7 - (long)(pdVar1 + uVar24));
  func_0x0001900f6000((uVar28 & 0x7fffffff8) + *param_6 + (ulong)uVar21 * 8,pdVar1,uVar24 << 3);
  __ZN2CAL10build_heapERNSt3__16vectorINS_11GenericRectItEENS0_9allocatorIS3_EEEEj(param_6,0);
  if (pdVar1 != (double *)0x0) {
    func_0x00019011a810(pdVar1);
  }
LAB_18dfb57e8:
  lVar11 = local_8e8;
LAB_18dfb57ec:
  func_0x00019011a810(lVar11);
  unaff_x19 = param_6;
LAB_18dfb57f4:
  if (*_DAT_1e01cbd68 == local_80[0]) {
    return uVar23;
  }
  lVar11 = func_0x0001900f5ac0();
  pcStack_8f8 = _CAContentIntersectorIntersectsLayer;
  lStack_918 = *_DAT_1e01cbd68;
  uVar24 = 0;
  uStack_910 = uVar23;
  plStack_908 = unaff_x19;
  plStack_900 = plVar15;
  if (lVar11 != 0) {
    uStack_9a8 = 0;
    puStack_9d0 = (undefined1 *)CONCAT44(extraout_var,extraout_s0);
    dVar38 = param_3;
    if (param_4 <= param_3) {
      dVar38 = param_4;
    }
    dStack_9c8 = param_2;
    dStack_9c0 = param_3;
    dStack_9b8 = param_4;
    if (dVar38 <= 0.0) {
      uVar24 = 0;
    }
    else {
      dVar38 = (double)(fVar37 + fVar37);
      puStack_9a0 = puStack_9d0;
      if ((param_3 <= dVar38) || (DAT_18e25daf8 < ABS(param_4 - dVar38))) {
        dVar40 = (double)fVar37;
        dVar41 = dVar40 + dVar40;
        bVar8 = false;
        bVar9 = true;
        bVar10 = false;
        if (dVar41 <= param_3) {
          bVar8 = false;
          bVar9 = false;
          bVar10 = true;
          if (!NAN(param_4) && !NAN(dVar41)) {
            bVar8 = param_4 < dVar41;
            bVar9 = param_4 == dVar41;
            bVar10 = false;
          }
        }
        if (bVar9 || bVar8 != bVar10) {
          if ((DAT_18e25daf8 < ABS(param_3 - dVar38)) || (DAT_18e25daf8 < ABS(param_4 - dVar38))) {
            puStack_9a0 = (undefined1 *)&puStack_9d0;
            uVar24 = __ZN2CAL15intersects_heapINS_15RectIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                               (lVar11,0,&puStack_9a0,&uStack_9a8);
          }
          else {
            fStack_97c = fVar37 * fVar37;
            dStack_978 = (double)CONCAT44((float)(param_2 + dVar40),
                                          (float)((double)puStack_9d0 + dVar40));
            dStack_998 = param_2;
            dStack_990 = param_3;
            dStack_988 = param_4;
            fStack_980 = fVar37;
            uVar24 = __ZN2CAL15intersects_heapINS_17CircleIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                               (lVar11,0,&puStack_9a0,&uStack_9a8);
          }
        }
        else {
          fStack_97c = fVar37 * fVar37;
          dStack_978 = (double)CONCAT44(extraout_var,extraout_s0) + dVar40;
          dStack_950 = param_2 + dVar40;
          uStack_938 = CONCAT44((float)dStack_950,(float)dStack_978);
          fVar42 = (float)(((double)CONCAT44(extraout_var,extraout_s0) - dVar40) + param_3);
          uStack_930 = CONCAT44((float)dStack_950,fVar42);
          dStack_940 = param_4 - dVar38;
          fVar39 = (float)((param_2 - dVar40) + param_4);
          uStack_928 = CONCAT44(fVar39,(float)dStack_978);
          uStack_920 = CONCAT44(fVar39,fVar42);
          dStack_968 = param_3 - dVar38;
          uStack_958 = CONCAT44(extraout_var,extraout_s0);
          dStack_998 = param_2;
          dStack_990 = param_3;
          dStack_988 = param_4;
          fStack_980 = fVar37;
          dStack_970 = param_2;
          dStack_960 = param_4;
          dStack_948 = param_3;
          uVar24 = __ZN2CAL15intersects_heapINS_27RoundedRectangleIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                             (lVar11,0,&puStack_9a0,&uStack_9a8);
        }
      }
      else {
        fStack_97c = fVar37 * fVar37;
        dVar38 = (double)fVar37;
        dStack_968 = param_3 + dVar38 * -2.0;
        dStack_978 = (double)puStack_9d0 + dVar38;
        uStack_958 = CONCAT44((float)(param_2 + dVar38),(float)dStack_978);
        dStack_950 = (double)CONCAT44((float)(param_2 + dVar38),
                                      (float)(dStack_968 + (double)(float)dStack_978));
        dStack_998 = param_2;
        dStack_990 = param_3;
        dStack_988 = param_4;
        fStack_980 = fVar37;
        dStack_970 = param_2;
        dStack_960 = param_4;
        uVar24 = __ZN2CAL15intersects_heapINS_15PillIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                           (lVar11,0,&puStack_9a0,&uStack_9a8);
      }
      if ((extraout_x1 != (double *)0x0) && ((int)uVar24 != 0)) {
        extraout_x1[1] = (double)(float)((ulong)uStack_9a8 >> 0x20);
        *extraout_x1 = (double)(float)uStack_9a8;
        uVar24 = 1;
      }
    }
  }
  if (*_DAT_1e01cbd68 == lStack_918) {
    return uVar24;
  }
  auVar43 = func_0x0001900f5ac0(uVar24);
  uVar21 = auVar43._8_4_;
  plVar15 = auVar43._0_8_;
  uVar23 = 0;
  if ((plVar15 != (long *)0x0) && (uVar21 < 0x20)) {
    uVar23 = plVar15[1] - *plVar15;
    if (uVar23 == 0) {
      return 0;
    }
    uVar3 = -1 << (ulong)(uVar21 & 0x1f);
    uVar16 = (int)(uVar23 >> 3) - 1;
    uVar27 = uVar16;
    if (uVar21 != 0x1f) {
      uVar27 = (1 << (ulong)(uVar21 + 1 & 0x1f)) - 2;
    }
    if (uVar27 <= uVar16) {
      uVar16 = uVar27;
    }
    uVar21 = 0;
    if ((ulong)~uVar3 < (ulong)((long)uVar23 >> 3)) {
      uVar21 = uVar3 + uVar16 + 2;
    }
    uVar23 = (ulong)uVar21;
  }
  return uVar23;
}

