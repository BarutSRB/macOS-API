
undefined8
__ZN2CAL10build_heapERNSt3__16vectorINS_11GenericRectItEENS0_9allocatorIS3_EEEEj
          (long *param_1,uint param_2)

{
  ulong *puVar1;
  ushort uVar2;
  short sVar3;
  bool bVar4;
  undefined8 uVar5;
  ulong uVar6;
  long lVar7;
  ulong uVar8;
  ulong uVar9;
  uint uVar10;
  uint uVar11;
  short sVar12;
  ushort uVar13;
  short sVar14;
  undefined8 uVar15;
  
  lVar7 = *param_1;
  uVar8 = param_1[1] - lVar7 >> 3;
  if (uVar8 <= param_2) {
    return 0;
  }
  uVar9 = (ulong)param_2;
  uVar6 = (ulong)(param_2 << 1 | 1);
  if (uVar6 < uVar8) {
    uVar5 = __ZN2CAL10build_heapERNSt3__16vectorINS_11GenericRectItEENS0_9allocatorIS3_EEEEj
                      (param_1,uVar6);
    uVar10 = (uint)((ulong)uVar5 >> 0x20) & 0xffff;
    uVar8 = __ZN2CAL10build_heapERNSt3__16vectorINS_11GenericRectItEENS0_9allocatorIS3_EEEEj
                      (param_1,param_2 * 2 + 2);
    uVar11 = (uint)(ushort)((ulong)uVar5 >> 0x30);
    if (uVar11 <= uVar10) {
      uVar10 = uVar11;
    }
    if (uVar10 == 0) {
      *(ulong *)(*param_1 + uVar9 * 8) = uVar8;
    }
    else {
      uVar10 = (uint)(uVar8 >> 0x20) & 0xffff;
      uVar2 = (ushort)(uVar8 >> 0x30);
      if (uVar2 <= uVar10) {
        uVar10 = (uint)uVar2;
      }
      *(undefined8 *)(*param_1 + uVar9 * 8) = uVar5;
      if (uVar10 != 0) {
        puVar1 = (ulong *)(*param_1 + uVar9 * 8);
        sVar12 = (short)((uint)*(undefined4 *)((long)puVar1 + 4) >> 0x10);
        sVar3 = (short)*(undefined4 *)((long)puVar1 + 4);
        uVar13 = NEON_umaxv(CONCAT26(-(ushort)(sVar12 == 0),
                                     CONCAT24(-(ushort)(sVar3 == 0),
                                              CONCAT22(-(ushort)(sVar12 == 0),-(ushort)(sVar3 == 0))
                                             )),2);
        sVar14 = (short)(uVar8 >> 0x20);
        uVar6 = CONCAT26(-(ushort)(uVar2 == 0),
                         CONCAT24(-(ushort)(sVar14 == 0),
                                  CONCAT22(-(ushort)(uVar2 == 0),-(ushort)(sVar14 == 0)))) &
                DAT_18e25ded0;
        bVar4 = ((short)uVar6 + (short)(uVar6 >> 0x10) + (short)(uVar6 >> 0x20) +
                 (short)(uVar6 >> 0x30) & 0xfU) == 0;
        if ((uVar13 & 1) == 0) {
          if (bVar4) {
            uVar6 = *puVar1;
            uVar15 = NEON_umin(uVar6 & 0xffffffff,uVar8 & 0xffffffff,2);
            uVar5 = NEON_umax((ulong)CONCAT22((short)(uVar6 >> 0x10) + sVar12,(short)uVar6 + sVar3),
                              (ulong)CONCAT22(uVar2 + (short)(uVar8 >> 0x10),sVar14 + (short)uVar8),
                              2);
            *puVar1 = CONCAT44(CONCAT22((short)((ulong)uVar5 >> 0x10) -
                                        (short)((ulong)uVar15 >> 0x10),(short)uVar5 - (short)uVar15)
                               ,(int)uVar15);
          }
        }
        else if (bVar4) {
          *puVar1 = uVar8;
        }
      }
    }
    lVar7 = *param_1;
  }
  return *(undefined8 *)(lVar7 + uVar9 * 8);
}

