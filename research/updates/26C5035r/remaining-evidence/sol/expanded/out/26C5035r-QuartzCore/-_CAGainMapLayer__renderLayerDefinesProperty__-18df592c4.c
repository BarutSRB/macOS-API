
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapLayer__renderLayerDefinesProperty__
                (undefined8 param_1,undefined8 param_2,cfstringStruct *param_3,undefined8 param_4,
                long *param_5)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  ulong uVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  cfstringStruct *pcVar9;
  undefined1 uVar10;
  long lVar11;
  uint uVar12;
  long lVar13;
  undefined4 uVar14;
  undefined4 extraout_s0;
  undefined1 uStack_249;
  long lStack_248;
  undefined8 ****ppppuStack_240;
  code *pcStack_238;
  byte bStack_229;
  long lStack_228;
  undefined8 ****ppppuStack_220;
  code *pcStack_218;
  undefined1 uStack_209;
  long lStack_208;
  undefined8 ****ppppuStack_200;
  code *pcStack_1f8;
  byte bStack_1e9;
  long lStack_1e8;
  undefined8 ****ppppuStack_1e0;
  code *pcStack_1d8;
  undefined1 uStack_1c9;
  long lStack_1c8;
  undefined8 ****ppppuStack_1c0;
  code *pcStack_1b8;
  byte bStack_1a9;
  long lStack_1a8;
  undefined8 ****ppppuStack_1a0;
  code *pcStack_198;
  undefined4 uStack_18c;
  long lStack_188;
  undefined8 ****ppppuStack_180;
  code *pcStack_178;
  undefined4 uStack_16c;
  long lStack_168;
  undefined8 ****ppppuStack_160;
  code *pcStack_158;
  undefined1 uStack_149;
  long lStack_148;
  undefined8 ****ppppuStack_140;
  code *pcStack_138;
  byte bStack_129;
  long lStack_128;
  undefined8 ****ppppuStack_120;
  code *pcStack_118;
  undefined8 uStack_110;
  long lStack_108;
  long ***ppplStack_100;
  code *pcStack_f8;
  ulong uStack_f0;
  long lStack_e8;
  long ***ppplStack_e0;
  code *pcStack_d8;
  undefined8 uStack_c8;
  undefined *puStack_c0;
  long lStack_b8;
  long *plStack_b0;
  undefined8 uStack_a8;
  long **pplStack_a0;
  code *pcStack_98;
  undefined8 uStack_88;
  undefined *puStack_80;
  long lStack_78;
  long *plStack_40;
  code *pcStack_38;
  undefined8 local_28;
  undefined *puStack_20;
  long local_18;
  
  lVar11 = 0;
  local_18 = *_DAT_1e01cbd68;
  lVar13 = 6;
  do {
    if ((uint)param_3 ==
        (uint)(ushort)(&__ZZ46__CAGainMapLayer__renderLayerDefinesProperty__E5atoms)[lVar11]) {
      uVar6 = 1;
      goto LAB_18df59330;
    }
    lVar11 = lVar11 + 1;
    lVar13 = lVar13 + -1;
  } while (lVar13 != 0);
  puStack_20 = PTR_DAT_1e0824140;
  local_28 = param_1;
  uVar6 = func_0x000190108ea0(&local_28,0x1f495ec30);
LAB_18df59330:
  if (*_DAT_1e01cbd68 == local_18) {
    return uVar6;
  }
  uVar7 = func_0x0001900f5ac0(uVar6);
  pcStack_38 = __CAGainMapLayer__copyRenderLayer_layerFlags_commitFlags__;
  lStack_78 = *_DAT_1e01cbd68;
  puStack_80 = PTR_DAT_1e0824140;
  uStack_88 = uVar7;
  plStack_40 = (long *)((long)register0x00000008 + -0x10);
  uVar6 = func_0x000190108ea0(&uStack_88,0x1f4950745);
  if ((uVar6 == 0) || ((*param_5 & 0x10000) == 0)) goto LAB_18df59544;
  if (__ZZ17x_malloc_get_zoneE4once != -1) {
    func_0x00019010b900(&__ZZ17x_malloc_get_zoneE4once,0,__ZL16malloc_zone_initv);
  }
  param_5 = (long *)func_0x00019011ab10(__ZL11malloc_zone,1,0x18,&DAT_deec3011);
  if (param_5 != (long *)0x0) {
    param_5[2] = 0;
    *(undefined4 *)(param_5 + 1) = 1;
    *(undefined4 *)((long)param_5 + 0xc) = 0x14;
    DAT_1ed9f3358 = DAT_1ed9f3358 + 1;
    *param_5 = (long)&DAT_1e2cf96c8;
    *(undefined4 *)((long)param_5 + 0x14) = 0x3f800000;
  }
  uVar8 = func_0x0001900bfbb0(uVar7);
  param_3 = &cfstringStruct_1e2d08740;
  iVar2 = func_0x00019005ece0();
  if (iVar2 == 0) {
    param_3 = &cfstringStruct_1e2d08760;
    iVar2 = func_0x00019005ece0(uVar8);
    if (iVar2 != 0) {
      uVar10 = 2;
      goto LAB_18df5948c;
    }
    param_3 = &cfstringStruct_1e2d08780;
    iVar2 = func_0x00019005ece0(uVar8);
    if (iVar2 != 0) {
      uVar10 = 3;
      goto LAB_18df5948c;
    }
    *(undefined1 *)(param_5 + 2) = 0;
  }
  else {
    uVar10 = 1;
LAB_18df5948c:
    *(undefined1 *)(param_5 + 2) = uVar10;
  }
  iVar2 = func_0x0001900bdf70(uVar7);
  uVar14 = func_0x0001900bfc50(uVar7);
  *(undefined4 *)((long)param_5 + 0x14) = uVar14;
  iVar3 = func_0x0001900bf060(uVar7);
  iVar4 = func_0x0001900beb80(uVar7);
  iVar5 = func_0x000190069300(uVar7);
  uVar12 = 0x100;
  if (iVar2 == 0) {
    uVar12 = 0;
  }
  uVar1 = uVar12 | 0x200;
  if (iVar3 == 0) {
    uVar1 = uVar12;
  }
  uVar12 = uVar1 | 0x400;
  if (iVar4 == 0) {
    uVar12 = uVar1;
  }
  uVar1 = uVar12 | 0x800;
  if (iVar5 == 0) {
    uVar1 = uVar12;
  }
  *(uint *)((long)param_5 + 0xc) = *(uint *)((long)param_5 + 0xc) | uVar1;
  __ZN2CA6Render5Layer12set_subclassEPNS0_13LayerSubclassE(uVar6,param_5);
  LOAcquire();
  iVar2 = (int)param_5[1];
  *(int *)(param_5 + 1) = iVar2 + -1;
  LORelease();
  if (iVar2 == 1) {
    (**(code **)(*param_5 + 0x10))(param_5);
  }
LAB_18df59544:
  if (*_DAT_1e01cbd68 == lStack_78) {
    return uVar6;
  }
  uVar7 = func_0x0001900f5ac0();
  LOAcquire();
  iVar2 = (int)param_5[1];
  *(int *)(param_5 + 1) = iVar2 + -1;
  LORelease();
  if (iVar2 == 1) {
    (**(code **)(*param_5 + 0x10))(param_5);
  }
  uVar8 = func_0x0001900f44e0(uVar7);
  pcStack_98 = __CAGainMapLayer_CA_automaticallyNotifiesObservers__;
  lStack_b8 = *_DAT_1e01cbd68;
  plStack_b0 = param_5;
  uStack_a8 = uVar7;
  pplStack_a0 = &plStack_40;
  pcVar9 = (cfstringStruct *)func_0x000190108eb0(DAT_1e0827e98);
  if (param_3 == pcVar9) {
    uVar6 = 0;
  }
  else {
    puStack_c0 = PTR_DAT_1e0824138;
    uStack_c8 = uVar8;
    uVar6 = func_0x000190108ea0(&uStack_c8,0x1f50571c7,param_3);
  }
  if (*_DAT_1e01cbd68 == lStack_b8) {
    return uVar6;
  }
  lVar11 = func_0x0001900f5ac0(uVar6);
  pcStack_d8 = __CAGainMapLayer_renderMode_;
  lStack_e8 = *_DAT_1e01cbd68;
  uStack_f0 = 0;
  uVar7 = 3;
  ppplStack_e0 = &pplStack_a0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar11 + 0x10),0x27e,3,&uStack_f0);
  if (*_DAT_1e01cbd68 == lStack_e8) {
    return uStack_f0;
  }
  lVar11 = func_0x0001900f5ac0(uStack_f0);
  pcStack_f8 = __CAGainMapLayer_setRenderMode__;
  lStack_108 = *_DAT_1e01cbd68;
  uStack_110 = uVar7;
  ppplStack_100 = (long ***)&ppplStack_e0;
  uVar6 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar11 + 0x10),0x27e,3,&uStack_110);
  if (*_DAT_1e01cbd68 == lStack_108) {
    return uVar6;
  }
  lVar11 = func_0x0001900f5ac0();
  pcStack_118 = __CAGainMapLayer_disableResolutionTransition_;
  lStack_128 = *_DAT_1e01cbd68;
  bStack_129 = 0;
  uStack_149 = 6;
  ppppuStack_120 = &ppplStack_100;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar11 + 0x10),0xce,6,&bStack_129);
  if (*_DAT_1e01cbd68 == lStack_128) {
    return (ulong)bStack_129;
  }
  lVar11 = func_0x0001900f5ac0((ulong)bStack_129);
  pcStack_138 = __CAGainMapLayer_setDisableResolutionTransition__;
  lStack_148 = *_DAT_1e01cbd68;
  ppppuStack_140 = &ppppuStack_120;
  uVar6 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar11 + 0x10),0xce,6,&uStack_149)
  ;
  if (*_DAT_1e01cbd68 == lStack_148) {
    return uVar6;
  }
  lVar11 = func_0x0001900f5ac0();
  pcStack_158 = __CAGainMapLayer_resolutionTransitionStrength_;
  lStack_168 = *_DAT_1e01cbd68;
  uStack_16c = 0;
  ppppuStack_160 = &ppppuStack_140;
  uVar6 = __ZN2CA5Layer6getterEj12_CAValueTypePv
                    (*(undefined8 *)(lVar11 + 0x10),0x285,0x11,&uStack_16c);
  if (*_DAT_1e01cbd68 == lStack_168) {
    return uVar6;
  }
  lVar11 = func_0x0001900f5ac0(uStack_16c);
  pcStack_178 = __CAGainMapLayer_setResolutionTransitionStrength__;
  lStack_188 = *_DAT_1e01cbd68;
  uStack_18c = extraout_s0;
  ppppuStack_180 = &ppppuStack_160;
  uVar6 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar11 + 0x10),0x285,0x11,&uStack_18c);
  if (*_DAT_1e01cbd68 == lStack_188) {
    return uVar6;
  }
  lVar11 = func_0x0001900f5ac0();
  pcStack_198 = __CAGainMapLayer_maskableByExclusionLayers_;
  lStack_1a8 = *_DAT_1e01cbd68;
  bStack_1a9 = 0;
  uStack_1c9 = 6;
  ppppuStack_1a0 = &ppppuStack_180;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar11 + 0x10),0x21b,6,&bStack_1a9);
  if (*_DAT_1e01cbd68 == lStack_1a8) {
    return (ulong)bStack_1a9;
  }
  lVar11 = func_0x0001900f5ac0((ulong)bStack_1a9);
  pcStack_1b8 = __CAGainMapLayer_setMaskableByExclusionLayers__;
  lStack_1c8 = *_DAT_1e01cbd68;
  ppppuStack_1c0 = &ppppuStack_1a0;
  uVar6 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar11 + 0x10),0x21b,6,&uStack_1c9);
  if (*_DAT_1e01cbd68 == lStack_1c8) {
    return uVar6;
  }
  lVar11 = func_0x0001900f5ac0();
  pcStack_1d8 = __CAGainMapLayer_intersectsContents_;
  lStack_1e8 = *_DAT_1e01cbd68;
  bStack_1e9 = 0;
  uStack_209 = 6;
  ppppuStack_1e0 = &ppppuStack_1c0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar11 + 0x10),0x1e0,6,&bStack_1e9);
  if (*_DAT_1e01cbd68 == lStack_1e8) {
    return (ulong)bStack_1e9;
  }
  lVar11 = func_0x0001900f5ac0((ulong)bStack_1e9);
  pcStack_1f8 = __CAGainMapLayer_setIntersectsContents__;
  lStack_208 = *_DAT_1e01cbd68;
  ppppuStack_200 = &ppppuStack_1e0;
  uVar6 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar11 + 0x10),0x1e0,6,&uStack_209);
  if (*_DAT_1e01cbd68 == lStack_208) {
    return uVar6;
  }
  lVar11 = func_0x0001900f5ac0();
  pcStack_218 = __CAGainMapLayer_pinned_;
  lStack_228 = *_DAT_1e01cbd68;
  bStack_229 = 0;
  uStack_249 = 6;
  ppppuStack_220 = &ppppuStack_200;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar11 + 0x10),0x24f,6,&bStack_229);
  if (*_DAT_1e01cbd68 == lStack_228) {
    return (ulong)bStack_229;
  }
  lVar11 = func_0x0001900f5ac0((ulong)bStack_229);
  pcStack_238 = __CAGainMapLayer_setPinned__;
  lStack_248 = *_DAT_1e01cbd68;
  ppppuStack_240 = &ppppuStack_220;
  uVar6 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar11 + 0x10),0x24f,6,&uStack_249);
  if (*_DAT_1e01cbd68 == lStack_248) {
    return uVar6;
  }
  func_0x0001900f5ac0();
  return 1;
}

