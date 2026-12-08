
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
__CGXWindowListSetLockedBounds
          (undefined8 param_1,undefined8 param_2,undefined8 param_3,long param_4,ulong param_5)

{
  double *pdVar1;
  double *pdVar2;
  int iVar3;
  undefined4 *puVar4;
  long lVar5;
  long lVar6;
  undefined8 uVar7;
  long lVar8;
  ulong uVar9;
  double dVar10;
  double dVar11;
  double dVar12;
  double dVar13;
  double dVar14;
  double dVar15;
  double dVar16;
  double dVar17;
  double dVar18;
  double dVar19;
  double dVar20;
  double dVar21;
  double dVar22;
  double dVar23;
  double dVar24;
  double dVar25;
  
  lVar5 = _CGXConnectionForPort();
  if ((lVar5 == 0) ||
     (((*(byte *)(lVar5 + 0x8b) >> 1 & 1) == 0 && ((*(ushort *)(lVar5 + 0x2e0) & 0x18) == 0)))) {
    uVar7 = 0x3ea;
  }
  else {
    if ((param_5 >> 0x1a & 0x3f) == 0) {
      iVar3 = (int)param_5 << 5;
      lVar6 = func_0x00018806c4f0(iVar3,0x1000040e0eab150);
      if (lVar6 != 0) {
        if ((int)param_5 != 0) {
          lVar8 = 0;
          uVar9 = param_5 & 0xffffffff;
          dVar11 = _DAT_1e0164e08[1];
          dVar10 = *_DAT_1e0164e08;
          dVar13 = _DAT_1e0164e08[3];
          dVar12 = _DAT_1e0164e08[2];
          dVar15 = _DAT_1e0164df8[1];
          dVar14 = *_DAT_1e0164df8;
          dVar17 = _DAT_1e0164df8[3];
          dVar16 = _DAT_1e0164df8[2];
          do {
            pdVar1 = (double *)(lVar6 + lVar8 * 0x20);
            pdVar2 = (double *)(param_4 + lVar8 * 0x20);
            dVar21 = pdVar2[1];
            dVar20 = *pdVar2;
            dVar19 = pdVar2[3];
            dVar18 = pdVar2[2];
            if (((ABS(dVar20) == INFINITY) && (ABS(dVar21) == INFINITY)) && (dVar18 == 0.0)) {
              dVar22 = dVar10;
              dVar23 = dVar11;
              dVar24 = dVar12;
              dVar25 = dVar13;
              if (dVar19 != 0.0) goto LAB_182a1ce20;
            }
            else {
LAB_182a1ce20:
              dVar22 = dVar20;
              dVar23 = dVar21;
              dVar24 = dVar18;
              dVar25 = dVar19;
              if (((ABS(dVar18) == INFINITY) && (dVar20 == 0.0 && ABS(dVar19) == INFINITY)) &&
                 (dVar21 == 0.0)) {
                dVar22 = dVar14;
                dVar23 = dVar15;
                dVar24 = dVar16;
                dVar25 = dVar17;
              }
            }
            pdVar1[1] = dVar23;
            *pdVar1 = dVar22;
            pdVar1[3] = dVar25;
            pdVar1[2] = dVar24;
            lVar8 = lVar8 + 1;
            uVar9 = uVar9 - 1;
          } while (uVar9 != 0);
          _window_list_set_locked_bounds(lVar5,param_2,param_3,lVar6,param_5,0x7ffffeff);
        }
        func_0x00018806c3d0(lVar6);
        puVar4 = _DAT_1e01cca78;
        func_0x00018806c8c0(*_DAT_1e01cca78,param_2,(int)param_3 << 2);
        func_0x00018806c8c0(*puVar4,param_4,iVar3);
        return 0;
      }
    }
    uVar7 = 1000;
  }
  return uVar7;
}

