
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool __ZN2CAL15intersects_heapINS_27RoundedRectangleIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
               (long *param_1,uint param_2,long param_3,undefined8 *param_4)

{
  ushort *puVar1;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  double dVar4;
  undefined1 auVar5 [14];
  bool bVar6;
  int iVar7;
  long *plVar8;
  ulong uVar9;
  ulong uVar10;
  long lVar11;
  undefined8 *puVar12;
  ulong uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined4 uVar16;
  undefined8 uVar17;
  undefined1 auVar18 [16];
  float fVar19;
  float fVar22;
  undefined1 auVar20 [16];
  long lVar23;
  undefined1 auVar21 [16];
  undefined8 uVar24;
  undefined8 uVar25;
  undefined1 auVar26 [16];
  byte bVar32;
  undefined8 uVar27;
  byte bVar29;
  byte bVar30;
  byte bVar31;
  long lVar33;
  undefined1 auVar28 [16];
  double local_70;
  double dStack_68;
  double dStack_60;
  double dStack_58;
  long local_48;
  
  local_48 = *_DAT_1e01cbd68;
  lVar11 = param_3;
  puVar12 = param_4;
  do {
    uVar13 = param_1[1] - *param_1 >> 3;
    if (uVar13 <= param_2) {
      bVar6 = false;
      goto LAB_18dfb4ea4;
    }
    uVar9 = (ulong)(param_2 << 1 | 1);
    uVar17 = *(undefined8 *)(*param_1 + (ulong)param_2 * 8);
    uVar14 = (undefined2)((ulong)uVar17 >> 0x10);
    uVar10 = CONCAT26(0,CONCAT24(uVar14,(uint)(ushort)uVar17));
    auVar5._8_2_ = (short)((ulong)uVar17 >> 0x20);
    auVar5._0_8_ = uVar10;
    auVar5._10_2_ = 0;
    uVar15 = (undefined2)((ulong)uVar17 >> 0x30);
    auVar5._12_2_ = uVar15;
    auVar18._0_8_ = uVar10 & 0xffffffff;
    auVar18._8_2_ = uVar14;
    auVar18._10_6_ = 0;
    auVar18 = NEON_ucvtf(auVar18,8);
    auVar26._0_8_ = (ulong)auVar5._8_6_ & 0xffffffff;
    auVar26._8_2_ = uVar15;
    auVar26._10_6_ = 0;
    auVar26 = NEON_ucvtf(auVar26,8);
    dStack_68 = auVar18._8_8_;
    local_70 = auVar18._0_8_;
    dStack_58 = auVar26._8_8_;
    dStack_60 = auVar26._0_8_;
    if ((long)CONCAT81(-(ulong)(dStack_58 <= 0.0),
                       (byte)(-(ulong)(dStack_58 <= 0.0) >> 0x38) |
                       (byte)(-(ulong)(dStack_60 <= 0.0) >> 0x38)) << 0x38 < 0) {
LAB_18dfb4d1c:
      uVar25 = CONCAT44((float)dStack_68,(float)local_70);
      uVar24 = CONCAT44((float)(dStack_58 + dStack_68),(float)(dStack_60 + local_70));
      uVar27 = *(undefined8 *)(param_3 + 0x68);
      uVar17 = NEON_fmaxnm(uVar27,uVar25,4);
      uVar17 = NEON_fminnm(uVar17,uVar24,4);
      fVar19 = (float)uVar27 - (float)uVar17;
      fVar22 = (float)((ulong)uVar27 >> 0x20) - (float)((ulong)uVar17 >> 0x20);
      if ((0.0 <= fVar19) && (0.0 <= fVar22)) {
        fVar19 = fVar19 * fVar19 + fVar22 * fVar22;
        if ((uVar9 < uVar13) || (*(float *)(param_3 + 0x24) < fVar19)) {
          if (fVar19 <= *(float *)(param_3 + 0x24)) goto LAB_18dfb4e50;
          goto LAB_18dfb4d70;
        }
LAB_18dfb4e4c:
        *param_4 = uVar17;
        goto LAB_18dfb4e50;
      }
LAB_18dfb4d70:
      uVar27 = *(undefined8 *)(param_3 + 0x70);
      uVar17 = NEON_fmaxnm(uVar27,uVar25,4);
      uVar17 = NEON_fminnm(uVar17,uVar24,4);
      fVar19 = (float)uVar27 - (float)uVar17;
      fVar22 = (float)((ulong)uVar27 >> 0x20) - (float)((ulong)uVar17 >> 0x20);
      if ((fVar19 <= 0.0) && (0.0 <= fVar22)) {
        fVar19 = fVar19 * fVar19 + fVar22 * fVar22;
        if ((uVar13 <= uVar9) && (fVar19 <= *(float *)(param_3 + 0x24))) goto LAB_18dfb4e4c;
        if (fVar19 <= *(float *)(param_3 + 0x24)) goto LAB_18dfb4e50;
      }
      uVar27 = *(undefined8 *)(param_3 + 0x78);
      uVar17 = NEON_fmaxnm(uVar27,uVar25,4);
      uVar17 = NEON_fminnm(uVar17,uVar24,4);
      fVar19 = (float)uVar27 - (float)uVar17;
      fVar22 = (float)((ulong)uVar27 >> 0x20) - (float)((ulong)uVar17 >> 0x20);
      if ((0.0 <= fVar19) && (fVar22 <= 0.0)) {
        fVar19 = fVar19 * fVar19 + fVar22 * fVar22;
        if ((uVar13 <= uVar9) && (fVar19 <= *(float *)(param_3 + 0x24))) goto LAB_18dfb4e4c;
        if (fVar19 <= *(float *)(param_3 + 0x24)) goto LAB_18dfb4e50;
      }
      bVar6 = false;
      uVar27 = *(undefined8 *)(param_3 + 0x80);
      uVar17 = NEON_fmaxnm(uVar27,uVar25,4);
      uVar17 = NEON_fminnm(uVar17,uVar24,4);
      fVar19 = (float)uVar27 - (float)uVar17;
      fVar22 = (float)((ulong)uVar27 >> 0x20) - (float)((ulong)uVar17 >> 0x20);
      if ((0.0 < fVar19) || (0.0 < fVar22)) goto LAB_18dfb4ea4;
      fVar19 = fVar19 * fVar19 + fVar22 * fVar22;
      bVar6 = fVar19 <= *(float *)(param_3 + 0x24);
      if ((uVar13 <= uVar9) && (fVar19 <= *(float *)(param_3 + 0x24))) goto LAB_18dfb4e4c;
    }
    else {
      lVar33 = -(ulong)(*(double *)(param_3 + 0x40) <= 0.0);
      if ((long)CONCAT81(lVar33,(byte)((ulong)lVar33 >> 0x38) |
                                (byte)(-(ulong)(*(double *)(param_3 + 0x38) <= 0.0) >> 0x38)) <<
          0x38 < 0) {
LAB_18dfb4ccc:
        lVar33 = -(ulong)(*(double *)(param_3 + 0x60) <= 0.0);
        if (-1 < (long)CONCAT81(lVar33,(byte)((ulong)lVar33 >> 0x38) |
                                       (byte)(-(ulong)(*(double *)(param_3 + 0x58) <= 0.0) >> 0x38))
                 << 0x38) {
          auVar26 = *(undefined1 (*) [16])(param_3 + 0x48);
          dVar4 = dStack_68 + dStack_58;
          auVar21._0_8_ = auVar26._0_8_ + *(double *)(param_3 + 0x58);
          auVar21._8_8_ = auVar26._8_8_ + *(double *)(param_3 + 0x60);
          auVar26 = NEON_fmaxnm(auVar18,auVar26,8);
          auVar3[8] = SUB81(dVar4,0);
          auVar3._0_8_ = local_70 + dStack_60;
          auVar3[9] = (char)((ulong)dVar4 >> 8);
          auVar3[10] = (char)((ulong)dVar4 >> 0x10);
          auVar3[0xb] = (char)((ulong)dVar4 >> 0x18);
          auVar3[0xc] = (char)((ulong)dVar4 >> 0x20);
          auVar3[0xd] = (char)((ulong)dVar4 >> 0x28);
          auVar3[0xe] = (char)((ulong)dVar4 >> 0x30);
          auVar3[0xf] = (char)((ulong)dVar4 >> 0x38);
          auVar18 = NEON_fminnm(auVar3,auVar21,8);
          lVar33 = -(ulong)(auVar18._0_8_ - auVar26._0_8_ <= 0.0);
          lVar23 = -(ulong)(auVar18._8_8_ - auVar26._8_8_ <= 0.0);
          auVar28[0] = (byte)lVar23 | (byte)lVar33;
          bVar29 = (byte)((ulong)lVar23 >> 8);
          auVar28[1] = bVar29 | (byte)((ulong)lVar33 >> 8);
          bVar30 = (byte)((ulong)lVar23 >> 0x10);
          auVar28[2] = bVar30 | (byte)((ulong)lVar33 >> 0x10);
          bVar31 = (byte)((ulong)lVar23 >> 0x18);
          auVar28[3] = bVar31 | (byte)((ulong)lVar33 >> 0x18);
          auVar28._4_3_ = 0;
          bVar32 = (byte)((ulong)lVar23 >> 0x38);
          auVar28[7] = bVar32 | (byte)((ulong)lVar33 >> 0x38);
          auVar28[8] = (byte)lVar23;
          auVar28[9] = bVar29;
          auVar28[10] = bVar30;
          auVar28[0xb] = bVar31;
          auVar28[0xc] = (char)((ulong)lVar23 >> 0x20);
          auVar28[0xd] = (char)((ulong)lVar23 >> 0x28);
          auVar28[0xe] = (char)((ulong)lVar23 >> 0x30);
          auVar28[0xf] = bVar32;
          if (-1 < (char)auVar28[7]) {
            if (uVar13 <= uVar9) {
              lVar33 = param_3 + 0x48;
              goto LAB_18dfb4e90;
            }
            goto LAB_18dfb4e50;
          }
        }
        goto LAB_18dfb4d1c;
      }
      auVar26 = *(undefined1 (*) [16])(param_3 + 0x28);
      dVar4 = dStack_68 + dStack_58;
      auVar20._0_8_ = auVar26._0_8_ + *(double *)(param_3 + 0x38);
      auVar20._8_8_ = auVar26._8_8_ + *(double *)(param_3 + 0x40);
      auVar28 = NEON_fmaxnm(auVar18,auVar26,8);
      auVar2[8] = SUB81(dVar4,0);
      auVar2._0_8_ = local_70 + dStack_60;
      auVar2[9] = (char)((ulong)dVar4 >> 8);
      auVar2[10] = (char)((ulong)dVar4 >> 0x10);
      auVar2[0xb] = (char)((ulong)dVar4 >> 0x18);
      auVar2[0xc] = (char)((ulong)dVar4 >> 0x20);
      auVar2[0xd] = (char)((ulong)dVar4 >> 0x28);
      auVar2[0xe] = (char)((ulong)dVar4 >> 0x30);
      auVar2[0xf] = (char)((ulong)dVar4 >> 0x38);
      auVar26 = NEON_fminnm(auVar2,auVar20,8);
      lVar33 = -(ulong)(auVar26._0_8_ - auVar28._0_8_ <= 0.0);
      lVar23 = -(ulong)(auVar26._8_8_ - auVar28._8_8_ <= 0.0);
      auVar28[0] = (byte)lVar23 | (byte)lVar33;
      bVar29 = (byte)((ulong)lVar23 >> 8);
      auVar28[1] = bVar29 | (byte)((ulong)lVar33 >> 8);
      bVar30 = (byte)((ulong)lVar23 >> 0x10);
      auVar28[2] = bVar30 | (byte)((ulong)lVar33 >> 0x10);
      bVar31 = (byte)((ulong)lVar23 >> 0x18);
      auVar28[3] = bVar31 | (byte)((ulong)lVar33 >> 0x18);
      auVar28._4_3_ = 0;
      bVar32 = (byte)((ulong)lVar23 >> 0x38);
      auVar28[7] = bVar32 | (byte)((ulong)lVar33 >> 0x38);
      auVar28[8] = (byte)lVar23;
      auVar28[9] = bVar29;
      auVar28[10] = bVar30;
      auVar28[0xb] = bVar31;
      auVar28[0xc] = (char)((ulong)lVar23 >> 0x20);
      auVar28[0xd] = (char)((ulong)lVar23 >> 0x28);
      auVar28[0xe] = (char)((ulong)lVar23 >> 0x30);
      auVar28[0xf] = bVar32;
      if ((char)auVar28[7] < '\0') goto LAB_18dfb4ccc;
      lVar33 = param_3 + 0x28;
      if (uVar13 <= uVar9) {
LAB_18dfb4e90:
        uVar16 = __ZN2CAL18corner_inside_rectERKNS_4RectES2_(&local_70,lVar33);
        bVar6 = true;
        *(undefined4 *)param_4 = uVar16;
        *(int *)((long)param_4 + 4) = auVar28._0_4_;
        goto LAB_18dfb4ea4;
      }
LAB_18dfb4e50:
      bVar6 = true;
    }
    if (uVar13 <= uVar9 || bVar6 == false) goto LAB_18dfb4ea4;
    param_2 = param_2 * 2 + 2;
    lVar11 = param_3;
    puVar12 = param_4;
    iVar7 = __ZN2CAL15intersects_heapINS_27RoundedRectangleIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                      (param_1);
  } while (iVar7 == 0);
  bVar6 = true;
LAB_18dfb4ea4:
  if (*_DAT_1e01cbd68 == local_48) {
    return bVar6;
  }
  auVar18 = func_0x0001900f5ac0(bVar6);
  uVar13 = auVar18._8_8_;
  plVar8 = auVar18._0_8_;
  while( true ) {
    uVar9 = plVar8[1] - *plVar8 >> 3;
    if (uVar9 <= (uVar13 & 0xffffffff)) {
      return false;
    }
    uVar10 = (ulong)((int)uVar13 << 1 | 1);
    puVar1 = (ushort *)(*plVar8 + (uVar13 & 0xffffffff) * 8);
    uVar25 = *(undefined8 *)(lVar11 + 0x28);
    uVar17 = NEON_fmaxnm(uVar25,CONCAT44((float)puVar1[1],(float)*puVar1),4);
    uVar17 = NEON_fminnm(uVar17,CONCAT44((float)((uint)puVar1[3] + (uint)puVar1[1]),
                                         (float)((uint)puVar1[2] + (uint)*puVar1)),4);
    fVar19 = (float)uVar25 - (float)uVar17;
    fVar22 = (float)((ulong)uVar25 >> 0x20) - (float)((ulong)uVar17 >> 0x20);
    fVar19 = fVar19 * fVar19 + fVar22 * fVar22;
    fVar22 = *(float *)(lVar11 + 0x24);
    if ((uVar9 <= uVar10) && (fVar19 <= fVar22)) {
      *puVar12 = uVar17;
    }
    if (fVar22 < fVar19 || uVar9 <= uVar10) break;
    uVar13 = (ulong)((int)uVar13 * 2 + 2);
    iVar7 = __ZN2CAL15intersects_heapINS_17CircleIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                      (plVar8,uVar10,lVar11,puVar12);
    if (iVar7 != 0) {
      return true;
    }
  }
  return fVar19 <= fVar22;
}

