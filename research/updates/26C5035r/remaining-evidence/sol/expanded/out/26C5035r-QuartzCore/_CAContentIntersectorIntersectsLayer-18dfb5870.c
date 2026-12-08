
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _CAContentIntersectorIntersectsLayer
                (undefined1 *param_1,double param_2,double param_3,double param_4,float param_5,
                long param_6,double *param_7)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  bool bVar4;
  bool bVar5;
  bool bVar6;
  ulong uVar7;
  long *plVar8;
  uint uVar9;
  double dVar10;
  float fVar11;
  double dVar12;
  double dVar13;
  float fVar14;
  undefined1 auVar15 [12];
  undefined1 *local_e0;
  double dStack_d8;
  double local_d0;
  double dStack_c8;
  undefined8 local_b8;
  undefined1 *local_b0;
  double dStack_a8;
  double dStack_a0;
  double dStack_98;
  float local_90;
  float fStack_8c;
  double local_88;
  double dStack_80;
  double local_78;
  double dStack_70;
  undefined1 *local_68;
  double local_60;
  double local_58;
  double dStack_50;
  undefined8 local_48;
  undefined8 uStack_40;
  undefined8 local_38;
  undefined8 uStack_30;
  long local_28;
  
  local_28 = *_DAT_1e01cbd68;
  uVar7 = 0;
  if (param_6 != 0) {
    local_b8 = 0;
    dVar10 = param_3;
    if (param_4 <= param_3) {
      dVar10 = param_4;
    }
    local_e0 = param_1;
    dStack_d8 = param_2;
    local_d0 = param_3;
    dStack_c8 = param_4;
    if (dVar10 <= 0.0) {
      uVar7 = 0;
    }
    else {
      dVar10 = (double)(param_5 + param_5);
      local_b0 = param_1;
      if ((param_3 <= dVar10) || (DAT_18e25daf8 < ABS(param_4 - dVar10))) {
        dVar12 = (double)param_5;
        dVar13 = dVar12 + dVar12;
        bVar4 = false;
        bVar5 = true;
        bVar6 = false;
        if (dVar13 <= param_3) {
          bVar4 = false;
          bVar5 = false;
          bVar6 = true;
          if (!NAN(param_4) && !NAN(dVar13)) {
            bVar4 = param_4 < dVar13;
            bVar5 = param_4 == dVar13;
            bVar6 = false;
          }
        }
        if (bVar5 || bVar4 != bVar6) {
          if ((DAT_18e25daf8 < ABS(param_3 - dVar10)) || (DAT_18e25daf8 < ABS(param_4 - dVar10))) {
            local_b0 = (undefined1 *)&local_e0;
            uVar7 = __ZN2CAL15intersects_heapINS_15RectIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                              (param_6,0,&local_b0,&local_b8);
          }
          else {
            fStack_8c = param_5 * param_5;
            local_88 = (double)CONCAT44((float)(param_2 + dVar12),(float)((double)param_1 + dVar12))
            ;
            dStack_a8 = param_2;
            dStack_a0 = param_3;
            dStack_98 = param_4;
            local_90 = param_5;
            uVar7 = __ZN2CAL15intersects_heapINS_17CircleIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                              (param_6,0,&local_b0,&local_b8);
          }
        }
        else {
          fStack_8c = param_5 * param_5;
          local_88 = (double)param_1 + dVar12;
          local_60 = param_2 + dVar12;
          local_48 = CONCAT44((float)local_60,(float)local_88);
          fVar14 = (float)(((double)param_1 - dVar12) + param_3);
          uStack_40 = CONCAT44((float)local_60,fVar14);
          dStack_50 = param_4 - dVar10;
          fVar11 = (float)((param_2 - dVar12) + param_4);
          local_38 = CONCAT44(fVar11,(float)local_88);
          uStack_30 = CONCAT44(fVar11,fVar14);
          local_78 = param_3 - dVar10;
          dStack_a8 = param_2;
          dStack_a0 = param_3;
          dStack_98 = param_4;
          local_90 = param_5;
          dStack_80 = param_2;
          dStack_70 = param_4;
          local_68 = param_1;
          local_58 = param_3;
          uVar7 = __ZN2CAL15intersects_heapINS_27RoundedRectangleIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                            (param_6,0,&local_b0,&local_b8);
        }
      }
      else {
        fStack_8c = param_5 * param_5;
        dVar10 = (double)param_5;
        local_78 = param_3 + dVar10 * -2.0;
        local_88 = (double)param_1 + dVar10;
        local_68 = (undefined1 *)CONCAT44((float)(param_2 + dVar10),(float)local_88);
        local_60 = (double)CONCAT44((float)(param_2 + dVar10),
                                    (float)(local_78 + (double)(float)local_88));
        dStack_a8 = param_2;
        dStack_a0 = param_3;
        dStack_98 = param_4;
        local_90 = param_5;
        dStack_80 = param_2;
        dStack_70 = param_4;
        uVar7 = __ZN2CAL15intersects_heapINS_15PillIntersectorEEEbRKNSt3__16vectorINS_11GenericRectItEENS2_9allocatorIS5_EEEEjRKT_RNS_4Vec2IfEE
                          (param_6,0,&local_b0,&local_b8);
      }
      if ((param_7 != (double *)0x0) && ((int)uVar7 != 0)) {
        param_7[1] = (double)(float)((ulong)local_b8 >> 0x20);
        *param_7 = (double)(float)local_b8;
        uVar7 = 1;
      }
    }
  }
  if (*_DAT_1e01cbd68 == local_28) {
    return uVar7;
  }
  auVar15 = func_0x0001900f5ac0(uVar7);
  uVar9 = auVar15._8_4_;
  plVar8 = auVar15._0_8_;
  uVar7 = 0;
  if ((plVar8 != (long *)0x0) && (uVar9 < 0x20)) {
    uVar7 = plVar8[1] - *plVar8;
    if (uVar7 == 0) {
      return 0;
    }
    uVar2 = -1 << (ulong)(uVar9 & 0x1f);
    uVar3 = (int)(uVar7 >> 3) - 1;
    uVar1 = uVar3;
    if (uVar9 != 0x1f) {
      uVar1 = (1 << (ulong)(uVar9 + 1 & 0x1f)) - 2;
    }
    if (uVar1 <= uVar3) {
      uVar3 = uVar1;
    }
    uVar9 = 0;
    if ((ulong)~uVar2 < (ulong)((long)uVar7 >> 3)) {
      uVar9 = uVar2 + uVar3 + 2;
    }
    uVar7 = (ulong)uVar9;
  }
  return uVar7;
}

