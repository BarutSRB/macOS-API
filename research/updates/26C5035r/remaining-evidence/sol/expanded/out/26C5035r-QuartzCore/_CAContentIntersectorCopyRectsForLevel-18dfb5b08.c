
ulong _CAContentIntersectorCopyRectsForLevel(long *param_1,uint param_2,long param_3,uint param_4)

{
  undefined8 *puVar1;
  uint uVar2;
  long lVar3;
  uint uVar4;
  uint uVar5;
  undefined1 auVar6 [14];
  ulong uVar7;
  long lVar8;
  ulong uVar9;
  undefined2 uVar10;
  undefined8 uVar11;
  ulong uVar12;
  undefined1 auVar13 [16];
  undefined1 auVar14 [16];
  
  if (((param_1 == (long *)0x0) || (0x1f < param_2)) || (param_3 == 0)) {
    return 0;
  }
  lVar3 = *param_1;
  uVar9 = param_1[1] - lVar3;
  if (uVar9 != 0) {
    uVar4 = -1 << (ulong)(param_2 & 0x1f);
    uVar7 = (ulong)~uVar4;
    if (uVar7 < (ulong)((long)uVar9 >> 3)) {
      uVar5 = (int)(uVar9 >> 3) - 1;
      uVar2 = uVar5;
      if (param_2 < 0x1f) {
        uVar2 = (1 << (ulong)(param_2 + 1 & 0x1f)) - 2;
      }
      if (uVar2 <= uVar5) {
        uVar5 = uVar2;
      }
      uVar4 = uVar4 + uVar5 + 2;
      if (uVar4 <= param_4) {
        param_4 = uVar4;
      }
      if (param_4 == 0) {
        return 0;
      }
      lVar8 = 0;
      uVar9 = (ulong)param_4;
      do {
        puVar1 = (undefined8 *)(param_3 + lVar8 * 0x20);
        lVar8 = lVar8 + 1;
        uVar11 = *(undefined8 *)(lVar3 + uVar7 * 8);
        uVar10 = (undefined2)((ulong)uVar11 >> 0x10);
        uVar12 = CONCAT26(0,CONCAT24(uVar10,(uint)(ushort)uVar11));
        auVar6._8_2_ = (short)((ulong)uVar11 >> 0x20);
        auVar6._0_8_ = uVar12;
        auVar6._10_2_ = 0;
        auVar6._12_2_ = (short)((ulong)uVar11 >> 0x30);
        auVar14._0_8_ = uVar12 & 0xffffffff;
        auVar14._8_2_ = uVar10;
        auVar14._10_6_ = 0;
        auVar14 = NEON_ucvtf(auVar14,8);
        auVar13._0_8_ = (ulong)auVar6._8_6_ & 0xffffffff;
        auVar13._8_6_ = auVar6._8_6_ >> 0x20;
        auVar13._14_2_ = 0;
        auVar13 = NEON_ucvtf(auVar13,8);
        puVar1[1] = auVar14._8_8_;
        *puVar1 = auVar14._0_8_;
        puVar1[3] = auVar13._8_8_;
        puVar1[2] = auVar13._0_8_;
        uVar7 = (ulong)((int)uVar7 + 1);
        uVar9 = uVar9 - 1;
      } while (uVar9 != 0);
      return (ulong)param_4;
    }
  }
  return 0;
}

