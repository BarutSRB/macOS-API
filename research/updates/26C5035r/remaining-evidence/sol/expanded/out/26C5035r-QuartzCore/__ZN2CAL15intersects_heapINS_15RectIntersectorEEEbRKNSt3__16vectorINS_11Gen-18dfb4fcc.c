
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __ZN2CAL15intersects_heapINS_15RectIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
               (long *param_1,uint param_2,undefined8 *param_3,undefined4 *param_4)

{
  undefined1 auVar1 [16];
  double dVar2;
  undefined1 auVar3 [16];
  double dVar4;
  undefined1 auVar5 [14];
  uint uVar6;
  int iVar7;
  undefined8 *puVar8;
  double *pdVar9;
  ulong uVar10;
  ulong uVar11;
  undefined2 uVar12;
  undefined4 uVar13;
  undefined8 uVar14;
  byte bVar16;
  undefined1 auVar15 [16];
  long lVar17;
  undefined1 auVar18 [16];
  undefined1 auVar19 [16];
  undefined1 auVar20 [16];
  double local_70;
  double dStack_68;
  double dStack_60;
  double dStack_58;
  long local_48;
  
  local_48 = *_DAT_1e01cbd68;
  do {
    uVar11 = param_1[1] - *param_1 >> 3;
    if (uVar11 <= param_2) {
LAB_18dfb50f4:
      uVar6 = 0;
      goto LAB_18dfb50f8;
    }
    pdVar9 = (double *)*param_3;
    uVar14 = *(undefined8 *)(*param_1 + (ulong)param_2 * 8);
    uVar12 = (undefined2)((ulong)uVar14 >> 0x10);
    uVar10 = CONCAT26(0,CONCAT24(uVar12,(uint)(ushort)uVar14));
    auVar5._8_2_ = (short)((ulong)uVar14 >> 0x20);
    auVar5._0_8_ = uVar10;
    auVar5._10_2_ = 0;
    auVar5._12_2_ = (short)((ulong)uVar14 >> 0x30);
    auVar15._0_8_ = uVar10 & 0xffffffff;
    auVar15._8_2_ = uVar12;
    auVar15._10_6_ = 0;
    auVar15 = NEON_ucvtf(auVar15,8);
    auVar18._0_8_ = (ulong)auVar5._8_6_ & 0xffffffff;
    auVar18._8_6_ = auVar5._8_6_ >> 0x20;
    auVar18._14_2_ = 0;
    auVar18 = NEON_ucvtf(auVar18,8);
    dStack_68 = auVar15._8_8_;
    local_70 = auVar15._0_8_;
    dStack_58 = auVar18._8_8_;
    dStack_60 = auVar18._0_8_;
    if ((char)((byte)(-(ulong)(dStack_58 <= 0.0) >> 0x38) |
              (byte)(-(ulong)(dStack_60 <= 0.0) >> 0x38)) < '\0') goto LAB_18dfb50f4;
    if ((char)((byte)(-(ulong)(pdVar9[3] <= 0.0) >> 0x38) |
              (byte)(-(ulong)(pdVar9[2] <= 0.0) >> 0x38)) < '\0') goto LAB_18dfb50f4;
    uVar10 = (ulong)(param_2 << 1 | 1);
    dVar4 = pdVar9[1];
    auVar19._0_8_ = local_70 + dStack_60;
    auVar19._8_8_ = dStack_68 + dStack_58;
    dVar2 = dVar4 + pdVar9[3];
    auVar3[9] = (char)((ulong)dVar4 >> 8);
    auVar3._0_9_ = *(unkbyte9 *)pdVar9;
    auVar3[10] = (char)((ulong)dVar4 >> 0x10);
    auVar3[0xb] = (char)((ulong)dVar4 >> 0x18);
    auVar3[0xc] = (char)((ulong)dVar4 >> 0x20);
    auVar3[0xd] = (char)((ulong)dVar4 >> 0x28);
    auVar3[0xe] = (char)((ulong)dVar4 >> 0x30);
    auVar3[0xf] = (char)((ulong)dVar4 >> 0x38);
    auVar15 = NEON_fmaxnm(auVar15,auVar3,8);
    auVar1[8] = SUB81(dVar2,0);
    auVar1._0_8_ = *pdVar9 + pdVar9[2];
    auVar1[9] = (char)((ulong)dVar2 >> 8);
    auVar1[10] = (char)((ulong)dVar2 >> 0x10);
    auVar1[0xb] = (char)((ulong)dVar2 >> 0x18);
    auVar1[0xc] = (char)((ulong)dVar2 >> 0x20);
    auVar1[0xd] = (char)((ulong)dVar2 >> 0x28);
    auVar1[0xe] = (char)((ulong)dVar2 >> 0x30);
    auVar1[0xf] = (char)((ulong)dVar2 >> 0x38);
    auVar18 = NEON_fminnm(auVar19,auVar1,8);
    lVar17 = -(ulong)(auVar18._8_8_ - auVar15._8_8_ <= 0.0);
    auVar20._8_8_ = lVar17;
    auVar20._0_8_ = lVar17;
    bVar16 = (byte)((ulong)lVar17 >> 0x38) |
             (byte)(-(ulong)(auVar18._0_8_ - auVar15._0_8_ <= 0.0) >> 0x38);
    uVar6 = (uint)(((ulong)bVar16 << 0x38) >> 0x3f) ^ 1;
    if ((uVar11 <= uVar10) && (-1 < (char)bVar16)) {
      uVar13 = __ZN2CAL18corner_inside_rectERKNS_4RectES2_(&local_70);
      uVar6 = 1;
      *param_4 = uVar13;
      param_4[1] = auVar20._0_4_;
    }
    if ((uVar11 <= uVar10) || (uVar6 == 0)) goto LAB_18dfb50f8;
    param_2 = param_2 * 2 + 2;
    iVar7 = __ZN2CAL15intersects_heapINS_15RectIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                      (param_1,uVar10,param_3,param_4);
  } while (iVar7 == 0);
  uVar6 = 1;
LAB_18dfb50f8:
  if (*_DAT_1e01cbd68 == local_48) {
    return;
  }
  func_0x0001900f5ac0(uVar6);
  puVar8 = (undefined8 *)func_0x00019011a840(0x18,0x20c40960023a9);
  puVar8[1] = 0;
  puVar8[2] = 0;
  *puVar8 = 0;
  return;
}

