
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void _CARenderUpdateCopyGainMapsWithOptions
               (long param_1,undefined8 param_2,ulong *param_3,uint param_4)

{
  double dVar1;
  double dVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  int iVar6;
  byte bVar7;
  long *plVar8;
  long *plVar9;
  byte bVar10;
  undefined8 uVar11;
  undefined1 auVar12 [16];
  undefined8 uVar14;
  undefined1 auVar13 [16];
  double dVar15;
  double dVar16;
  double dVar17;
  undefined8 uVar18;
  double dVar19;
  undefined8 uVar20;
  undefined1 auVar21 [12];
  double local_1e0;
  double dStack_1d8;
  long local_1d0;
  long lStack_1c8;
  double local_1c0;
  double dStack_1b8;
  long local_1b0;
  long lStack_1a8;
  long local_1a0;
  long lStack_198;
  double local_190;
  long lStack_188;
  long local_180;
  double dStack_178;
  double local_170;
  double dStack_168;
  double local_160;
  long lStack_158;
  ulong local_150;
  double local_140;
  undefined8 uStack_138;
  undefined8 uStack_130;
  undefined8 uStack_128;
  undefined8 local_120;
  undefined8 uStack_118;
  undefined8 uStack_110;
  undefined8 uStack_108;
  undefined8 local_100;
  undefined8 uStack_f8;
  double dStack_f0;
  undefined8 uStack_e8;
  long local_e0;
  double dStack_d8;
  double dStack_d0;
  undefined8 uStack_c8;
  undefined8 local_c0;
  undefined8 uStack_b8;
  ulong local_b0;
  long local_a0;
  
  local_a0 = *_DAT_1e01cbd68;
  plVar9 = *(long **)(param_1 + 0x530);
  plVar8 = *(long **)(param_1 + 0x538);
  local_b0 = 0;
  uStack_f8 = _UNK_18e24af50;
  local_100 = _DAT_18e24af48;
  uStack_e8 = _UNK_18e24af60;
  dStack_f0 = _DAT_18e24af58;
  dStack_d8 = _UNK_18e24af70;
  local_e0 = _DAT_18e24af68;
  uStack_c8 = _UNK_18e24af80;
  dStack_d0 = _DAT_18e24af78;
  uStack_138 = _UNK_18e24af10;
  local_140 = ___ZN2CAL18identity_transformE;
  uStack_128 = _UNK_18e24af20;
  uStack_130 = _DAT_18e24af18;
  uStack_118 = _UNK_18e24af30;
  local_120 = _DAT_18e24af28;
  uStack_108 = _UNK_18e24af40;
  uStack_110 = _DAT_18e24af38;
  auVar12 = NEON_fmov(0x3ff0000000000000,8);
  uVar14 = auVar12._8_8_;
  uVar11 = auVar12._0_8_;
  local_c0 = uVar11;
  uStack_b8 = uVar14;
  if ((param_4 >> 1 & 1) == 0) {
    if (param_3 != (ulong *)0x0) {
      auVar12._0_8_ = *param_3;
      auVar12._8_8_ = 0;
      __ZN2CA9Transform10set_affineEdddddd
                (auVar12,param_3[1],param_3[2],param_3[3],param_3[4],param_3[5],&local_1e0);
      uStack_f8 = lStack_198;
      local_100 = local_1a0;
      uStack_e8 = lStack_188;
      dStack_f0 = local_190;
      dStack_d8 = dStack_178;
      local_e0 = local_180;
      uStack_c8 = dStack_168;
      dStack_d0 = local_170;
      uStack_138 = dStack_1d8;
      local_140 = local_1e0;
      uStack_128 = lStack_1c8;
      uStack_130 = local_1d0;
      uStack_118 = dStack_1b8;
      local_120 = local_1c0;
      uStack_108 = lStack_1a8;
      uStack_110 = local_1b0;
      uStack_b8 = lStack_158;
      local_c0 = local_160;
      local_b0 = CONCAT71(local_b0._1_7_,(byte)local_150) & 0xffffffffffffff1f;
    }
    uVar5 = _UNK_18e25ef18;
    uVar4 = _DAT_18e25ef10;
    uVar3 = _UNK_18e25ed58;
    dVar2 = _DAT_18e25ed50;
    dVar1 = DAT_18e25e088;
    if (plVar9 != (long *)0x0) {
      do {
        if (((param_4 & 1) == 0) || ((*(byte *)((long)plVar9 + 0xad) & 1) != 0)) {
          local_1a0 = plVar9[10];
          lStack_198 = plVar9[0xb];
          lStack_188 = plVar9[0xd];
          local_190 = (double)plVar9[0xc];
          local_180 = plVar9[0xe];
          dStack_178 = (double)plVar9[0xf];
          dStack_168 = (double)plVar9[0x11];
          local_170 = (double)plVar9[0x10];
          local_1e0 = (double)plVar9[2];
          dStack_1d8 = (double)plVar9[3];
          lStack_1c8 = plVar9[5];
          local_1d0 = plVar9[4];
          local_1c0 = (double)plVar9[6];
          dStack_1b8 = (double)plVar9[7];
          lStack_1a8 = plVar9[9];
          local_1b0 = plVar9[8];
          local_160 = (double)plVar9[0x12];
          lStack_158 = plVar9[0x13];
          local_150 = (ulong)(*(byte *)(plVar9 + 0x14) & 0x1f);
          if (dStack_1b8 <= dVar1) {
            bVar7 = 0;
          }
          else {
            __ZN2CA9Transform9translateEddd
                      (ZEXT816(0),*(undefined8 *)(plVar9[1] + 0x60),0,&local_1e0);
            bVar7 = (byte)local_150 & 0xe0;
          }
          dStack_178 = -dStack_178;
          dStack_1d8 = (double)uVar3;
          local_1e0 = dVar2;
          local_1d0 = 0;
          lStack_1c8 = 0;
          lStack_1a8 = 0;
          local_1b0 = 0;
          lStack_198 = 0;
          local_1a0 = 0;
          dStack_1b8 = (double)uVar5;
          local_1c0 = (double)uVar4;
          lStack_188 = uVar3;
          local_190 = dVar2;
          dStack_168 = (double)uVar5;
          bVar10 = 0x10;
          if (local_170 == 0.0) {
            bVar10 = 0;
          }
          local_150 = CONCAT71(local_150._1_7_,bVar7 | bVar10);
          local_160 = (double)uVar11;
          lStack_158 = uVar14;
          __ZN2CA9Transform6concatERKS0_(&local_1e0,&local_140);
          __ZN2CA6Render6Update18add_gain_map_layerEPKNS0_5LayerERNS_9TransformEb
                    (param_2,plVar9[1],&local_1e0,param_4 >> 2 & 1);
        }
        plVar9 = (long *)*plVar9;
      } while (plVar9 != (long *)0x0);
    }
    uVar5 = _UNK_18e25ef18;
    uVar4 = _DAT_18e25ef10;
    uVar3 = _UNK_18e25ed58;
    dVar2 = _DAT_18e25ed50;
    dVar1 = DAT_18e25e088;
    if ((param_4 >> 3 & 1) == 0) {
      for (; plVar8 != (long *)0x0; plVar8 = (long *)*plVar8) {
        local_1a0 = plVar8[10];
        lStack_198 = plVar8[0xb];
        lStack_188 = plVar8[0xd];
        local_190 = (double)plVar8[0xc];
        local_180 = plVar8[0xe];
        dStack_178 = (double)plVar8[0xf];
        dStack_168 = (double)plVar8[0x11];
        local_170 = (double)plVar8[0x10];
        local_1e0 = (double)plVar8[2];
        dStack_1d8 = (double)plVar8[3];
        lStack_1c8 = plVar8[5];
        local_1d0 = plVar8[4];
        lStack_1a8 = plVar8[9];
        local_1b0 = plVar8[8];
        dStack_1b8 = SUB168(*(undefined1 (*) [16])(plVar8 + 6),8);
        local_1c0 = SUB168(*(undefined1 (*) [16])(plVar8 + 6),0);
        lStack_158 = plVar8[0x13];
        local_160 = (double)plVar8[0x12];
        local_150 = (ulong)(*(byte *)(plVar8 + 0x14) & 0x1f);
        if ((*(byte *)(plVar8 + 0x14) >> 4 & 1) == 0) {
          dVar15 = 1.0;
          dVar16 = 1.0;
          uVar20 = 0;
          if (local_1e0 <= dVar1) goto LAB_18e020400;
          dVar17 = 1.0;
          uVar18 = 0;
          dVar19 = 1.0;
          dVar15 = local_160;
          dVar16 = local_160;
          uVar20 = lStack_158;
          if (dVar1 < dStack_1b8) goto LAB_18e020400;
        }
        else {
          iVar6 = __ZN2CA8Mat4Impl19mat4_is_rectilinearEPKd(&local_1e0);
          uVar20 = 0;
          dVar16 = 1.0;
          if ((iVar6 == 0) ||
             (iVar6 = __ZN2CA8Mat4Impl17mat4_is_2d_affineEPKd(&local_1e0), iVar6 == 0)) {
            dVar15 = 1.0;
          }
          else {
            dVar15 = 1.0;
            if (dVar1 < local_1e0) {
              dVar17 = 1.0;
              uVar18 = 0;
              dVar19 = 1.0;
              if (dStack_1b8 <= dVar1) goto LAB_18e02040c;
              dVar19 = local_1c0 * local_1c0 + dStack_1b8 * dStack_1b8;
              dVar17 = local_1e0 * local_1e0 + dStack_1d8 * dStack_1d8;
              if (dStack_168 != 1.0) {
                dVar16 = 1.0 / (dStack_168 * dStack_168);
                dVar19 = dVar19 * dVar16;
                dVar17 = dVar17 * dVar16;
              }
              dVar16 = SQRT(dVar17);
              dVar15 = SQRT(dVar19);
              if (dVar19 == 1.0 && dVar17 == 1.0) {
                dVar16 = dVar17;
                dVar15 = dVar19;
              }
              uVar20 = 0;
            }
          }
LAB_18e020400:
          uVar18 = uVar20;
          dVar17 = dVar16;
          dVar19 = dVar15;
        }
LAB_18e02040c:
        if (dStack_1b8 <= dVar1) {
          bVar7 = 0;
        }
        else {
          __ZN2CA9Transform9translateEddd(ZEXT816(0),*(undefined8 *)(plVar8[1] + 0x60),0,&local_1e0)
          ;
          bVar7 = (byte)local_150 & 0xe0;
        }
        dStack_178 = -dStack_178;
        dStack_1d8 = (double)uVar3;
        local_1e0 = dVar2;
        local_1d0 = 0;
        lStack_1c8 = 0;
        lStack_1a8 = 0;
        local_1b0 = 0;
        lStack_198 = 0;
        local_1a0 = 0;
        dStack_1b8 = (double)uVar5;
        local_1c0 = (double)uVar4;
        lStack_188 = uVar3;
        local_190 = dVar2;
        dStack_168 = (double)uVar5;
        bVar10 = 0x10;
        if (local_170 == 0.0) {
          bVar10 = 0;
        }
        local_150 = CONCAT71(local_150._1_7_,bVar7 | bVar10);
        local_160 = (double)uVar11;
        lStack_158 = uVar14;
        __ZN2CA9Transform6concatERKS0_(&local_1e0,&local_140);
        auVar13._8_8_ = uVar18;
        auVar13._0_8_ = dVar17;
        __ZN2CA9Transform5scaleEddd(auVar13,dVar19,0x3ff0000000000000,&local_1e0);
        __ZN2CA6Render6Update28add_gain_map_exclusion_layerEPKNS0_5LayerERNS_9TransformE
                  (param_2,plVar8[1],&local_1e0);
      }
    }
  }
  if (*_DAT_1e01cbd68 == local_a0) {
    return;
  }
  auVar21 = func_0x0001900f5ac0();
  bVar7 = 2;
  if (auVar21._8_4_ == 0) {
    bVar7 = 0;
  }
  *(byte *)(auVar21._0_8_ + 0x540) = *(byte *)(auVar21._0_8_ + 0x540) & 0xfd | bVar7;
  return;
}

