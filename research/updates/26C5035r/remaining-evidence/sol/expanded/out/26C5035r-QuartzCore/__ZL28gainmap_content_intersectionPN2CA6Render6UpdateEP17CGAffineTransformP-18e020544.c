
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
__ZL28gainmap_content_intersectionPN2CA6Render6UpdateEP17CGAffineTransformP20CAContentIntersectorP7CGPointP18CAGainMapLayerInfo
          (long *param_1,undefined8 *param_2,long param_3,long param_4,long param_5)

{
  byte bVar1;
  int iVar2;
  undefined8 uVar3;
  long lVar4;
  long lVar5;
  long lVar6;
  byte bVar7;
  long lVar8;
  float fVar9;
  float fVar10;
  double dVar11;
  double dVar12;
  double dVar13;
  double dVar14;
  undefined1 auVar15 [16];
  undefined8 local_1d0;
  undefined8 uStack_1c8;
  undefined8 local_1c0;
  undefined8 uStack_1b8;
  double local_1b0;
  double dStack_1a8;
  long lStack_1a0;
  long lStack_198;
  double local_190;
  double dStack_188;
  long lStack_180;
  long lStack_178;
  long local_170;
  long lStack_168;
  long lStack_160;
  long lStack_158;
  long local_150;
  long lStack_148;
  long lStack_140;
  double local_138;
  long local_130;
  long lStack_128;
  ulong local_120;
  double local_110;
  double dStack_108;
  long lStack_100;
  long lStack_f8;
  double local_f0;
  double dStack_e8;
  long lStack_e0;
  long lStack_d8;
  long local_d0;
  long lStack_c8;
  long lStack_c0;
  long lStack_b8;
  long local_b0;
  long lStack_a8;
  long lStack_a0;
  double dStack_98;
  long local_90;
  long lStack_88;
  ulong local_80;
  long local_78;
  
  local_78 = *_DAT_1e01cbd68;
  local_80 = 0;
  lVar4 = param_3;
  lVar5 = param_4;
  lVar6 = param_5;
  __ZN2CA9Transform10set_affineEdddddd
            (*param_2,param_2[1],param_2[2],param_2[3],param_2[4],param_2[5],&local_1b0);
  bVar1 = DAT_1ed9f8624;
  lStack_c8 = lStack_168;
  local_d0 = local_170;
  lStack_b8 = lStack_158;
  lStack_c0 = lStack_160;
  lStack_a8 = lStack_148;
  local_b0 = local_150;
  dStack_98 = local_138;
  lStack_a0 = lStack_140;
  dStack_108 = dStack_1a8;
  local_110 = local_1b0;
  lStack_f8 = lStack_198;
  lStack_100 = lStack_1a0;
  dStack_e8 = dStack_188;
  local_f0 = local_190;
  lStack_d8 = lStack_178;
  lStack_e0 = lStack_180;
  lStack_88 = lStack_128;
  local_90 = local_130;
  local_80 = CONCAT71(local_80._1_7_,(undefined1)local_120) & 0xffffffffffffff1f;
  if (param_1 != (long *)0x0) {
    bVar7 = DAT_1ed9f8624;
    do {
      if ((bVar7 & 1) == 0) {
        if (*(char *)((long)param_1 + 0xac) == '\x01') {
LAB_18e020604:
          lStack_168 = param_1[0xb];
          local_170 = param_1[10];
          lStack_158 = param_1[0xd];
          lStack_160 = param_1[0xc];
          lStack_148 = param_1[0xf];
          local_150 = param_1[0xe];
          local_138 = (double)param_1[0x11];
          lStack_140 = param_1[0x10];
          dStack_1a8 = (double)param_1[3];
          local_1b0 = (double)param_1[2];
          lStack_198 = param_1[5];
          lStack_1a0 = param_1[4];
          dStack_188 = (double)param_1[7];
          local_190 = (double)param_1[6];
          lStack_178 = param_1[9];
          lStack_180 = param_1[8];
          lStack_128 = param_1[0x13];
          local_130 = param_1[0x12];
          local_120 = (ulong)(*(byte *)(param_1 + 0x14) & 0x1f);
          __ZN2CA9Transform6concatERKS0_(&local_1b0,&local_110);
          lVar8 = param_1[1];
          uStack_1c8 = *(undefined8 *)(lVar8 + 0x50);
          local_1d0 = *(undefined8 *)(lVar8 + 0x48);
          uStack_1b8 = *(undefined8 *)(lVar8 + 0x60);
          local_1c0 = *(undefined8 *)(lVar8 + 0x58);
          fVar9 = 0.0;
          if (*(long *)(lVar8 + 0x88) != 0) {
            fVar10 = *(float *)(*(long *)(lVar8 + 0x88) + 0x100);
            if (NAN(fVar10)) {
              if (fVar10 == NAN) {
                dVar11 = *(double *)(lVar8 + 0x58);
                if (*(double *)(lVar8 + 0x60) <= *(double *)(lVar8 + 0x58)) {
                  dVar11 = *(double *)(lVar8 + 0x60);
                }
                fVar9 = (float)(dVar11 * 0.5);
              }
            }
            else {
              fVar9 = fVar10;
            }
          }
          dVar11 = local_190 * local_190 + dStack_188 * dStack_188;
          dVar13 = local_1b0 * local_1b0 + dStack_1a8 * dStack_1a8;
          if (local_138 != 1.0) {
            dVar14 = 1.0 / (local_138 * local_138);
            dVar11 = dVar11 * dVar14;
            dVar13 = dVar13 * dVar14;
          }
          dVar12 = SQRT(dVar13);
          dVar14 = SQRT(dVar11);
          if (dVar11 == 1.0 && dVar13 == 1.0) {
            dVar12 = dVar13;
            dVar14 = dVar11;
          }
          if (dVar12 <= dVar14) {
            dVar12 = dVar14;
          }
          __ZN2CA8Mat4Impl18mat4_apply_to_rectEPKdPd(&local_1b0,&local_1d0);
          iVar2 = _CAContentIntersectorIntersectsLayer
                            (local_1d0,uStack_1c8,local_1c0,uStack_1b8,
                             (float)(dVar12 * (double)fVar9),param_3,param_4);
          bVar7 = bVar1;
          if (iVar2 != 0) {
            __ZL21gainmap_layer_to_infoPN2CA6Render6Update12GainMapLayerEP18CAGainMapLayerInfo
                      (param_1,param_5);
            uVar3 = 1;
            goto LAB_18e02076c;
          }
        }
        else {
          bVar7 = 0;
        }
      }
      else {
        if ((*(byte *)((long)param_1 + 0xab) & 1) == 0) goto LAB_18e020604;
        bVar7 = 1;
      }
      param_1 = (long *)*param_1;
    } while (param_1 != (long *)0x0);
  }
  uVar3 = 0;
LAB_18e02076c:
  if (*_DAT_1e01cbd68 == local_78) {
    return uVar3;
  }
  auVar15 = func_0x0001900f5ac0(uVar3);
  if ((((auVar15._0_8_ == 0) || (auVar15._8_8_ == 0)) || (lVar4 == 0)) ||
     ((lVar5 == 0 || (lVar6 == 0)))) {
    return 0;
  }
  uVar3 = __ZL28gainmap_content_intersectionPN2CA6Render6UpdateEP17CGAffineTransformP20CAContentIntersectorP7CGPointP18CAGainMapLayerInfo
                    (*(undefined8 *)(auVar15._0_8_ + 0x530));
  return uVar3;
}

