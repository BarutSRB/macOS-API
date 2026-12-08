
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool __ZN2CAL15intersects_heapINS_15PillIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
               (long *param_1,uint param_2,long param_3,undefined8 *param_4)

{
  ushort *puVar1;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  double dVar4;
  undefined1 auVar5 [14];
  undefined1 auVar6 [14];
  bool bVar7;
  int iVar8;
  long *plVar9;
  ulong uVar10;
  ulong uVar11;
  long lVar12;
  undefined8 *puVar13;
  undefined8 *puVar14;
  ulong uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  undefined4 uVar18;
  undefined8 uVar19;
  undefined1 auVar20 [16];
  float fVar21;
  ulong uVar22;
  float fVar28;
  undefined1 auVar23 [16];
  undefined1 auVar24 [16];
  undefined1 auVar25 [16];
  long lVar29;
  undefined1 auVar26 [16];
  undefined1 auVar27 [16];
  undefined8 uVar30;
  undefined1 auVar31 [16];
  undefined8 uVar32;
  byte bVar39;
  undefined8 uVar33;
  byte bVar36;
  byte bVar37;
  byte bVar38;
  long lVar40;
  undefined1 auVar34 [16];
  long lVar41;
  undefined1 auVar35 [16];
  double dStack_d0;
  double dStack_c8;
  double dStack_c0;
  double dStack_b8;
  long lStack_a8;
  double local_60;
  double dStack_58;
  double dStack_50;
  double dStack_48;
  long local_38;
  
  local_38 = *_DAT_1e01cbd68;
  lVar12 = param_3;
  puVar13 = param_4;
  do {
    uVar15 = param_1[1] - *param_1 >> 3;
    if (uVar15 <= param_2) {
LAB_18dfb4b94:
      bVar7 = false;
      goto LAB_18dfb4bb8;
    }
    uVar10 = (ulong)(param_2 << 1 | 1);
    uVar19 = *(undefined8 *)(*param_1 + (ulong)param_2 * 8);
    uVar16 = (undefined2)((ulong)uVar19 >> 0x10);
    uVar11 = CONCAT26(0,CONCAT24(uVar16,(uint)(ushort)uVar19));
    auVar5._8_2_ = (short)((ulong)uVar19 >> 0x20);
    auVar5._0_8_ = uVar11;
    auVar5._10_2_ = 0;
    uVar17 = (undefined2)((ulong)uVar19 >> 0x30);
    auVar5._12_2_ = uVar17;
    auVar20._0_8_ = uVar11 & 0xffffffff;
    auVar20._8_2_ = uVar16;
    auVar20._10_6_ = 0;
    auVar20 = NEON_ucvtf(auVar20,8);
    auVar23._0_8_ = (ulong)auVar5._8_6_ & 0xffffffff;
    auVar23._8_2_ = uVar17;
    auVar23._10_6_ = 0;
    auVar23 = NEON_ucvtf(auVar23,8);
    dStack_58 = auVar20._8_8_;
    local_60 = auVar20._0_8_;
    dStack_48 = auVar23._8_8_;
    dStack_50 = auVar23._0_8_;
    if ((long)CONCAT81(-(ulong)(dStack_48 <= 0.0),
                       (byte)(-(ulong)(dStack_48 <= 0.0) >> 0x38) |
                       (byte)(-(ulong)(dStack_50 <= 0.0) >> 0x38)) << 0x38 < 0) {
LAB_18dfb4ad4:
      uVar30 = CONCAT44((float)(dStack_48 + dStack_58),(float)(dStack_50 + local_60));
      uVar32 = *(undefined8 *)(param_3 + 0x48);
      uVar19 = NEON_fmaxnm(uVar32,CONCAT44((float)dStack_58,(float)local_60),4);
      uVar19 = NEON_fminnm(uVar19,uVar30,4);
      fVar21 = (float)uVar32 - (float)uVar19;
      fVar28 = (float)((ulong)uVar32 >> 0x20) - (float)((ulong)uVar19 >> 0x20);
      if (0.0 <= fVar21) {
        fVar21 = fVar21 * fVar21 + fVar28 * fVar28;
        if ((uVar10 < uVar15) || (*(float *)(param_3 + 0x24) < fVar21)) {
          if (fVar21 <= *(float *)(param_3 + 0x24)) goto LAB_18dfb4b58;
          goto LAB_18dfb4af8;
        }
LAB_18dfb4b54:
        *param_4 = uVar19;
        goto LAB_18dfb4b58;
      }
LAB_18dfb4af8:
      uVar32 = *(undefined8 *)(param_3 + 0x50);
      uVar19 = NEON_fmaxnm(uVar32,CONCAT44((float)dStack_58,(float)local_60),4);
      uVar19 = NEON_fminnm(uVar19,uVar30,4);
      fVar21 = (float)uVar32 - (float)uVar19;
      fVar28 = (float)((ulong)uVar32 >> 0x20) - (float)((ulong)uVar19 >> 0x20);
      if (0.0 < fVar21) goto LAB_18dfb4b94;
      fVar21 = fVar21 * fVar21 + fVar28 * fVar28;
      bVar7 = fVar21 <= *(float *)(param_3 + 0x24);
      if ((uVar15 <= uVar10) && (fVar21 <= *(float *)(param_3 + 0x24))) goto LAB_18dfb4b54;
    }
    else {
      lVar40 = -(ulong)(*(double *)(param_3 + 0x40) <= 0.0);
      if ((long)CONCAT81(lVar40,(byte)((ulong)lVar40 >> 0x38) |
                                (byte)(-(ulong)(*(double *)(param_3 + 0x38) <= 0.0) >> 0x38)) <<
          0x38 < 0) goto LAB_18dfb4ad4;
      auVar35 = *(undefined1 (*) [16])(param_3 + 0x28);
      dVar4 = dStack_58 + dStack_48;
      auVar31._0_8_ = auVar35._0_8_ + *(double *)(param_3 + 0x38);
      auVar31._8_8_ = auVar35._8_8_ + *(double *)(param_3 + 0x40);
      auVar34 = NEON_fmaxnm(auVar20,auVar35,8);
      auVar35[8] = SUB81(dVar4,0);
      auVar35._0_8_ = local_60 + dStack_50;
      auVar35[9] = (char)((ulong)dVar4 >> 8);
      auVar35[10] = (char)((ulong)dVar4 >> 0x10);
      auVar35[0xb] = (char)((ulong)dVar4 >> 0x18);
      auVar35[0xc] = (char)((ulong)dVar4 >> 0x20);
      auVar35[0xd] = (char)((ulong)dVar4 >> 0x28);
      auVar35[0xe] = (char)((ulong)dVar4 >> 0x30);
      auVar35[0xf] = (char)((ulong)dVar4 >> 0x38);
      auVar20 = NEON_fminnm(auVar35,auVar31,8);
      if ((char)((byte)(-(ulong)(auVar20._8_8_ - auVar34._8_8_ <= 0.0) >> 0x38) |
                (byte)(-(ulong)(auVar20._0_8_ - auVar34._0_8_ <= 0.0) >> 0x38)) < '\0')
      goto LAB_18dfb4ad4;
      if (uVar15 <= uVar10) {
        uVar18 = __ZN2CAL18corner_inside_rectERKNS_4RectES2_(&local_60,param_3 + 0x28);
        bVar7 = true;
        *(undefined4 *)param_4 = uVar18;
        *(int *)((long)param_4 + 4) = auVar23._0_4_;
        goto LAB_18dfb4bb8;
      }
LAB_18dfb4b58:
      bVar7 = true;
    }
    if (uVar15 <= uVar10 || bVar7 == false) goto LAB_18dfb4bb8;
    param_2 = param_2 * 2 + 2;
    lVar12 = param_3;
    puVar13 = param_4;
    iVar8 = __ZN2CAL15intersects_heapINS_15PillIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                      (param_1);
  } while (iVar8 == 0);
  bVar7 = true;
LAB_18dfb4bb8:
  if (*_DAT_1e01cbd68 == local_38) {
    return bVar7;
  }
  auVar20 = func_0x0001900f5ac0(bVar7);
  uVar15 = auVar20._8_8_;
  plVar9 = auVar20._0_8_;
  lStack_a8 = *_DAT_1e01cbd68;
  lVar40 = lVar12;
  puVar14 = puVar13;
  do {
    uVar10 = plVar9[1] - *plVar9 >> 3;
    if (uVar10 <= (uVar15 & 0xffffffff)) {
      bVar7 = false;
      goto LAB_18dfb4ea4;
    }
    uVar11 = (ulong)((int)uVar15 << 1 | 1);
    uVar19 = *(undefined8 *)(*plVar9 + (uVar15 & 0xffffffff) * 8);
    uVar16 = (undefined2)((ulong)uVar19 >> 0x10);
    uVar22 = CONCAT26(0,CONCAT24(uVar16,(uint)(ushort)uVar19));
    auVar6._8_2_ = (short)((ulong)uVar19 >> 0x20);
    auVar6._0_8_ = uVar22;
    auVar6._10_2_ = 0;
    uVar17 = (undefined2)((ulong)uVar19 >> 0x30);
    auVar6._12_2_ = uVar17;
    auVar34._0_8_ = uVar22 & 0xffffffff;
    auVar34._8_2_ = uVar16;
    auVar34._10_6_ = 0;
    auVar20 = NEON_ucvtf(auVar34,8);
    auVar24._0_8_ = (ulong)auVar6._8_6_ & 0xffffffff;
    auVar24._8_2_ = uVar17;
    auVar24._10_6_ = 0;
    auVar23 = NEON_ucvtf(auVar24,8);
    dStack_c8 = auVar20._8_8_;
    dStack_d0 = auVar20._0_8_;
    dStack_b8 = auVar23._8_8_;
    dStack_c0 = auVar23._0_8_;
    if ((long)CONCAT81(-(ulong)(dStack_b8 <= 0.0),
                       (byte)(-(ulong)(dStack_b8 <= 0.0) >> 0x38) |
                       (byte)(-(ulong)(dStack_c0 <= 0.0) >> 0x38)) << 0x38 < 0) {
LAB_18dfb4d1c:
      uVar30 = CONCAT44((float)dStack_c8,(float)dStack_d0);
      uVar32 = CONCAT44((float)(dStack_b8 + dStack_c8),(float)(dStack_c0 + dStack_d0));
      uVar33 = *(undefined8 *)(lVar12 + 0x68);
      uVar19 = NEON_fmaxnm(uVar33,uVar30,4);
      uVar19 = NEON_fminnm(uVar19,uVar32,4);
      fVar21 = (float)uVar33 - (float)uVar19;
      fVar28 = (float)((ulong)uVar33 >> 0x20) - (float)((ulong)uVar19 >> 0x20);
      if ((0.0 <= fVar21) && (0.0 <= fVar28)) {
        fVar21 = fVar21 * fVar21 + fVar28 * fVar28;
        if ((uVar11 < uVar10) || (*(float *)(lVar12 + 0x24) < fVar21)) {
          if (fVar21 <= *(float *)(lVar12 + 0x24)) goto LAB_18dfb4e50;
          goto LAB_18dfb4d70;
        }
LAB_18dfb4e4c:
        *puVar13 = uVar19;
        goto LAB_18dfb4e50;
      }
LAB_18dfb4d70:
      uVar33 = *(undefined8 *)(lVar12 + 0x70);
      uVar19 = NEON_fmaxnm(uVar33,uVar30,4);
      uVar19 = NEON_fminnm(uVar19,uVar32,4);
      fVar21 = (float)uVar33 - (float)uVar19;
      fVar28 = (float)((ulong)uVar33 >> 0x20) - (float)((ulong)uVar19 >> 0x20);
      if ((fVar21 <= 0.0) && (0.0 <= fVar28)) {
        fVar21 = fVar21 * fVar21 + fVar28 * fVar28;
        if ((uVar10 <= uVar11) && (fVar21 <= *(float *)(lVar12 + 0x24))) goto LAB_18dfb4e4c;
        if (fVar21 <= *(float *)(lVar12 + 0x24)) goto LAB_18dfb4e50;
      }
      uVar33 = *(undefined8 *)(lVar12 + 0x78);
      uVar19 = NEON_fmaxnm(uVar33,uVar30,4);
      uVar19 = NEON_fminnm(uVar19,uVar32,4);
      fVar21 = (float)uVar33 - (float)uVar19;
      fVar28 = (float)((ulong)uVar33 >> 0x20) - (float)((ulong)uVar19 >> 0x20);
      if ((0.0 <= fVar21) && (fVar28 <= 0.0)) {
        fVar21 = fVar21 * fVar21 + fVar28 * fVar28;
        if ((uVar10 <= uVar11) && (fVar21 <= *(float *)(lVar12 + 0x24))) goto LAB_18dfb4e4c;
        if (fVar21 <= *(float *)(lVar12 + 0x24)) goto LAB_18dfb4e50;
      }
      bVar7 = false;
      uVar33 = *(undefined8 *)(lVar12 + 0x80);
      uVar19 = NEON_fmaxnm(uVar33,uVar30,4);
      uVar19 = NEON_fminnm(uVar19,uVar32,4);
      fVar21 = (float)uVar33 - (float)uVar19;
      fVar28 = (float)((ulong)uVar33 >> 0x20) - (float)((ulong)uVar19 >> 0x20);
      if ((0.0 < fVar21) || (0.0 < fVar28)) goto LAB_18dfb4ea4;
      fVar21 = fVar21 * fVar21 + fVar28 * fVar28;
      bVar7 = fVar21 <= *(float *)(lVar12 + 0x24);
      if ((uVar10 <= uVar11) && (fVar21 <= *(float *)(lVar12 + 0x24))) goto LAB_18dfb4e4c;
    }
    else {
      lVar41 = -(ulong)(*(double *)(lVar12 + 0x40) <= 0.0);
      if ((long)CONCAT81(lVar41,(byte)((ulong)lVar41 >> 0x38) |
                                (byte)(-(ulong)(*(double *)(lVar12 + 0x38) <= 0.0) >> 0x38)) << 0x38
          < 0) {
LAB_18dfb4ccc:
        lVar41 = -(ulong)(*(double *)(lVar12 + 0x60) <= 0.0);
        if (-1 < (long)CONCAT81(lVar41,(byte)((ulong)lVar41 >> 0x38) |
                                       (byte)(-(ulong)(*(double *)(lVar12 + 0x58) <= 0.0) >> 0x38))
                 << 0x38) {
          auVar23 = *(undefined1 (*) [16])(lVar12 + 0x48);
          dVar4 = dStack_c8 + dStack_b8;
          auVar27._0_8_ = auVar23._0_8_ + *(double *)(lVar12 + 0x58);
          auVar27._8_8_ = auVar23._8_8_ + *(double *)(lVar12 + 0x60);
          auVar23 = NEON_fmaxnm(auVar20,auVar23,8);
          auVar3[8] = SUB81(dVar4,0);
          auVar3._0_8_ = dStack_d0 + dStack_c0;
          auVar3[9] = (char)((ulong)dVar4 >> 8);
          auVar3[10] = (char)((ulong)dVar4 >> 0x10);
          auVar3[0xb] = (char)((ulong)dVar4 >> 0x18);
          auVar3[0xc] = (char)((ulong)dVar4 >> 0x20);
          auVar3[0xd] = (char)((ulong)dVar4 >> 0x28);
          auVar3[0xe] = (char)((ulong)dVar4 >> 0x30);
          auVar3[0xf] = (char)((ulong)dVar4 >> 0x38);
          auVar20 = NEON_fminnm(auVar3,auVar27,8);
          lVar41 = -(ulong)(auVar20._0_8_ - auVar23._0_8_ <= 0.0);
          lVar29 = -(ulong)(auVar20._8_8_ - auVar23._8_8_ <= 0.0);
          auVar26[0] = (byte)lVar29 | (byte)lVar41;
          bVar36 = (byte)((ulong)lVar29 >> 8);
          auVar26[1] = bVar36 | (byte)((ulong)lVar41 >> 8);
          bVar37 = (byte)((ulong)lVar29 >> 0x10);
          auVar26[2] = bVar37 | (byte)((ulong)lVar41 >> 0x10);
          bVar38 = (byte)((ulong)lVar29 >> 0x18);
          auVar26[3] = bVar38 | (byte)((ulong)lVar41 >> 0x18);
          auVar26._4_3_ = 0;
          bVar39 = (byte)((ulong)lVar29 >> 0x38);
          auVar26[7] = bVar39 | (byte)((ulong)lVar41 >> 0x38);
          auVar26[8] = (byte)lVar29;
          auVar26[9] = bVar36;
          auVar26[10] = bVar37;
          auVar26[0xb] = bVar38;
          auVar26[0xc] = (char)((ulong)lVar29 >> 0x20);
          auVar26[0xd] = (char)((ulong)lVar29 >> 0x28);
          auVar26[0xe] = (char)((ulong)lVar29 >> 0x30);
          auVar26[0xf] = bVar39;
          if (-1 < (char)auVar26[7]) {
            if (uVar10 <= uVar11) {
              lVar41 = lVar12 + 0x48;
              goto LAB_18dfb4e90;
            }
            goto LAB_18dfb4e50;
          }
        }
        goto LAB_18dfb4d1c;
      }
      auVar23 = *(undefined1 (*) [16])(lVar12 + 0x28);
      dVar4 = dStack_c8 + dStack_b8;
      auVar25._0_8_ = auVar23._0_8_ + *(double *)(lVar12 + 0x38);
      auVar25._8_8_ = auVar23._8_8_ + *(double *)(lVar12 + 0x40);
      auVar35 = NEON_fmaxnm(auVar20,auVar23,8);
      auVar2[8] = SUB81(dVar4,0);
      auVar2._0_8_ = dStack_d0 + dStack_c0;
      auVar2[9] = (char)((ulong)dVar4 >> 8);
      auVar2[10] = (char)((ulong)dVar4 >> 0x10);
      auVar2[0xb] = (char)((ulong)dVar4 >> 0x18);
      auVar2[0xc] = (char)((ulong)dVar4 >> 0x20);
      auVar2[0xd] = (char)((ulong)dVar4 >> 0x28);
      auVar2[0xe] = (char)((ulong)dVar4 >> 0x30);
      auVar2[0xf] = (char)((ulong)dVar4 >> 0x38);
      auVar23 = NEON_fminnm(auVar2,auVar25,8);
      lVar41 = -(ulong)(auVar23._0_8_ - auVar35._0_8_ <= 0.0);
      lVar29 = -(ulong)(auVar23._8_8_ - auVar35._8_8_ <= 0.0);
      auVar26[0] = (byte)lVar29 | (byte)lVar41;
      bVar36 = (byte)((ulong)lVar29 >> 8);
      auVar26[1] = bVar36 | (byte)((ulong)lVar41 >> 8);
      bVar37 = (byte)((ulong)lVar29 >> 0x10);
      auVar26[2] = bVar37 | (byte)((ulong)lVar41 >> 0x10);
      bVar38 = (byte)((ulong)lVar29 >> 0x18);
      auVar26[3] = bVar38 | (byte)((ulong)lVar41 >> 0x18);
      auVar26._4_3_ = 0;
      bVar39 = (byte)((ulong)lVar29 >> 0x38);
      auVar26[7] = bVar39 | (byte)((ulong)lVar41 >> 0x38);
      auVar26[8] = (byte)lVar29;
      auVar26[9] = bVar36;
      auVar26[10] = bVar37;
      auVar26[0xb] = bVar38;
      auVar26[0xc] = (char)((ulong)lVar29 >> 0x20);
      auVar26[0xd] = (char)((ulong)lVar29 >> 0x28);
      auVar26[0xe] = (char)((ulong)lVar29 >> 0x30);
      auVar26[0xf] = bVar39;
      if ((char)auVar26[7] < '\0') goto LAB_18dfb4ccc;
      lVar41 = lVar12 + 0x28;
      if (uVar10 <= uVar11) {
LAB_18dfb4e90:
        uVar18 = __ZN2CAL18corner_inside_rectERKNS_4RectES2_(&dStack_d0,lVar41);
        bVar7 = true;
        *(undefined4 *)puVar13 = uVar18;
        *(int *)((long)puVar13 + 4) = auVar26._0_4_;
        goto LAB_18dfb4ea4;
      }
LAB_18dfb4e50:
      bVar7 = true;
    }
    if (uVar10 <= uVar11 || bVar7 == false) goto LAB_18dfb4ea4;
    uVar15 = (ulong)((int)uVar15 * 2 + 2);
    lVar40 = lVar12;
    puVar14 = puVar13;
    iVar8 = __ZN2CAL15intersects_heapINS_27RoundedRectangleIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                      (plVar9);
  } while (iVar8 == 0);
  bVar7 = true;
LAB_18dfb4ea4:
  if (*_DAT_1e01cbd68 == lStack_a8) {
    return bVar7;
  }
  auVar20 = func_0x0001900f5ac0(bVar7);
  uVar15 = auVar20._8_8_;
  plVar9 = auVar20._0_8_;
  while( true ) {
    uVar10 = plVar9[1] - *plVar9 >> 3;
    if (uVar10 <= (uVar15 & 0xffffffff)) {
      return false;
    }
    uVar11 = (ulong)((int)uVar15 << 1 | 1);
    puVar1 = (ushort *)(*plVar9 + (uVar15 & 0xffffffff) * 8);
    uVar30 = *(undefined8 *)(lVar40 + 0x28);
    uVar19 = NEON_fmaxnm(uVar30,CONCAT44((float)puVar1[1],(float)*puVar1),4);
    uVar19 = NEON_fminnm(uVar19,CONCAT44((float)((uint)puVar1[3] + (uint)puVar1[1]),
                                         (float)((uint)puVar1[2] + (uint)*puVar1)),4);
    fVar21 = (float)uVar30 - (float)uVar19;
    fVar28 = (float)((ulong)uVar30 >> 0x20) - (float)((ulong)uVar19 >> 0x20);
    fVar21 = fVar21 * fVar21 + fVar28 * fVar28;
    fVar28 = *(float *)(lVar40 + 0x24);
    if ((uVar10 <= uVar11) && (fVar21 <= fVar28)) {
      *puVar14 = uVar19;
    }
    if (fVar28 < fVar21 || uVar10 <= uVar11) break;
    uVar15 = (ulong)((int)uVar15 * 2 + 2);
    iVar8 = __ZN2CAL15intersects_heapINS_17CircleIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                      (plVar9,uVar11,lVar40,puVar14);
    if (iVar8 != 0) {
      return true;
    }
  }
  return fVar21 <= fVar28;
}

