
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapLayer__copyRenderLayer_layerFlags_commitFlags__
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
  long lVar10;
  undefined1 uVar11;
  uint uVar12;
  undefined4 uVar13;
  undefined4 extraout_s0;
  undefined1 uStack_219;
  long lStack_218;
  undefined8 ****ppppuStack_210;
  code *pcStack_208;
  byte bStack_1f9;
  long lStack_1f8;
  undefined8 ****ppppuStack_1f0;
  code *pcStack_1e8;
  undefined1 uStack_1d9;
  long lStack_1d8;
  undefined8 ****ppppuStack_1d0;
  code *pcStack_1c8;
  byte bStack_1b9;
  long lStack_1b8;
  undefined8 ****ppppuStack_1b0;
  code *pcStack_1a8;
  undefined1 uStack_199;
  long lStack_198;
  undefined8 ****ppppuStack_190;
  code *pcStack_188;
  byte bStack_179;
  long lStack_178;
  undefined8 ****ppppuStack_170;
  code *pcStack_168;
  undefined4 uStack_15c;
  long lStack_158;
  undefined8 ****ppppuStack_150;
  code *pcStack_148;
  undefined4 uStack_13c;
  long lStack_138;
  undefined8 ****ppppuStack_130;
  code *pcStack_128;
  undefined1 uStack_119;
  long lStack_118;
  undefined8 ****ppppuStack_110;
  code *pcStack_108;
  byte bStack_f9;
  long lStack_f8;
  long ***ppplStack_f0;
  code *pcStack_e8;
  undefined8 uStack_e0;
  long lStack_d8;
  long ***ppplStack_d0;
  code *pcStack_c8;
  ulong uStack_c0;
  long lStack_b8;
  long **pplStack_b0;
  code *pcStack_a8;
  undefined8 uStack_98;
  undefined *puStack_90;
  long lStack_88;
  long *plStack_80;
  undefined8 uStack_78;
  long *plStack_70;
  code *pcStack_68;
  undefined8 local_58;
  undefined *puStack_50;
  long local_48;
  
  local_48 = *_DAT_1e01cbd68;
  puStack_50 = PTR_DAT_1e0824140;
  local_58 = param_1;
  uVar6 = func_0x000190108ea0(&local_58,0x1f4950745);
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
  uVar7 = func_0x0001900bfbb0(param_1);
  param_3 = &cfstringStruct_1e2d08740;
  iVar2 = func_0x00019005ece0();
  if (iVar2 == 0) {
    param_3 = &cfstringStruct_1e2d08760;
    iVar2 = func_0x00019005ece0(uVar7);
    if (iVar2 != 0) {
      uVar11 = 2;
      goto LAB_18df5948c;
    }
    param_3 = &cfstringStruct_1e2d08780;
    iVar2 = func_0x00019005ece0(uVar7);
    if (iVar2 != 0) {
      uVar11 = 3;
      goto LAB_18df5948c;
    }
    *(undefined1 *)(param_5 + 2) = 0;
  }
  else {
    uVar11 = 1;
LAB_18df5948c:
    *(undefined1 *)(param_5 + 2) = uVar11;
  }
  iVar2 = func_0x0001900bdf70(param_1);
  uVar13 = func_0x0001900bfc50(param_1);
  *(undefined4 *)((long)param_5 + 0x14) = uVar13;
  iVar3 = func_0x0001900bf060(param_1);
  iVar4 = func_0x0001900beb80(param_1);
  iVar5 = func_0x000190069300(param_1);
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
  if (*_DAT_1e01cbd68 == local_48) {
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
  pcStack_68 = __CAGainMapLayer_CA_automaticallyNotifiesObservers__;
  lStack_88 = *_DAT_1e01cbd68;
  plStack_80 = param_5;
  uStack_78 = uVar7;
  plStack_70 = (long *)((long)register0x00000008 + -0x10);
  pcVar9 = (cfstringStruct *)func_0x000190108eb0(DAT_1e0827e98);
  if (param_3 == pcVar9) {
    uVar6 = 0;
  }
  else {
    puStack_90 = PTR_DAT_1e0824138;
    uStack_98 = uVar8;
    uVar6 = func_0x000190108ea0(&uStack_98,0x1f50571c7,param_3);
  }
  if (*_DAT_1e01cbd68 == lStack_88) {
    return uVar6;
  }
  lVar10 = func_0x0001900f5ac0(uVar6);
  pcStack_a8 = __CAGainMapLayer_renderMode_;
  lStack_b8 = *_DAT_1e01cbd68;
  uStack_c0 = 0;
  uVar7 = 3;
  pplStack_b0 = &plStack_70;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar10 + 0x10),0x27e,3,&uStack_c0);
  if (*_DAT_1e01cbd68 == lStack_b8) {
    return uStack_c0;
  }
  lVar10 = func_0x0001900f5ac0(uStack_c0);
  pcStack_c8 = __CAGainMapLayer_setRenderMode__;
  lStack_d8 = *_DAT_1e01cbd68;
  uStack_e0 = uVar7;
  ppplStack_d0 = &pplStack_b0;
  uVar6 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar10 + 0x10),0x27e,3,&uStack_e0)
  ;
  if (*_DAT_1e01cbd68 == lStack_d8) {
    return uVar6;
  }
  lVar10 = func_0x0001900f5ac0();
  pcStack_e8 = __CAGainMapLayer_disableResolutionTransition_;
  lStack_f8 = *_DAT_1e01cbd68;
  bStack_f9 = 0;
  uStack_119 = 6;
  ppplStack_f0 = (long ***)&ppplStack_d0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar10 + 0x10),0xce,6,&bStack_f9);
  if (*_DAT_1e01cbd68 == lStack_f8) {
    return (ulong)bStack_f9;
  }
  lVar10 = func_0x0001900f5ac0((ulong)bStack_f9);
  pcStack_108 = __CAGainMapLayer_setDisableResolutionTransition__;
  lStack_118 = *_DAT_1e01cbd68;
  ppppuStack_110 = &ppplStack_f0;
  uVar6 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar10 + 0x10),0xce,6,&uStack_119)
  ;
  if (*_DAT_1e01cbd68 == lStack_118) {
    return uVar6;
  }
  lVar10 = func_0x0001900f5ac0();
  pcStack_128 = __CAGainMapLayer_resolutionTransitionStrength_;
  lStack_138 = *_DAT_1e01cbd68;
  uStack_13c = 0;
  ppppuStack_130 = &ppppuStack_110;
  uVar6 = __ZN2CA5Layer6getterEj12_CAValueTypePv
                    (*(undefined8 *)(lVar10 + 0x10),0x285,0x11,&uStack_13c);
  if (*_DAT_1e01cbd68 == lStack_138) {
    return uVar6;
  }
  lVar10 = func_0x0001900f5ac0(uStack_13c);
  pcStack_148 = __CAGainMapLayer_setResolutionTransitionStrength__;
  lStack_158 = *_DAT_1e01cbd68;
  uStack_15c = extraout_s0;
  ppppuStack_150 = &ppppuStack_130;
  uVar6 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar10 + 0x10),0x285,0x11,&uStack_15c);
  if (*_DAT_1e01cbd68 == lStack_158) {
    return uVar6;
  }
  lVar10 = func_0x0001900f5ac0();
  pcStack_168 = __CAGainMapLayer_maskableByExclusionLayers_;
  lStack_178 = *_DAT_1e01cbd68;
  bStack_179 = 0;
  uStack_199 = 6;
  ppppuStack_170 = &ppppuStack_150;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar10 + 0x10),0x21b,6,&bStack_179);
  if (*_DAT_1e01cbd68 == lStack_178) {
    return (ulong)bStack_179;
  }
  lVar10 = func_0x0001900f5ac0((ulong)bStack_179);
  pcStack_188 = __CAGainMapLayer_setMaskableByExclusionLayers__;
  lStack_198 = *_DAT_1e01cbd68;
  ppppuStack_190 = &ppppuStack_170;
  uVar6 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar10 + 0x10),0x21b,6,&uStack_199);
  if (*_DAT_1e01cbd68 == lStack_198) {
    return uVar6;
  }
  lVar10 = func_0x0001900f5ac0();
  pcStack_1a8 = __CAGainMapLayer_intersectsContents_;
  lStack_1b8 = *_DAT_1e01cbd68;
  bStack_1b9 = 0;
  uStack_1d9 = 6;
  ppppuStack_1b0 = &ppppuStack_190;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar10 + 0x10),0x1e0,6,&bStack_1b9);
  if (*_DAT_1e01cbd68 == lStack_1b8) {
    return (ulong)bStack_1b9;
  }
  lVar10 = func_0x0001900f5ac0((ulong)bStack_1b9);
  pcStack_1c8 = __CAGainMapLayer_setIntersectsContents__;
  lStack_1d8 = *_DAT_1e01cbd68;
  ppppuStack_1d0 = &ppppuStack_1b0;
  uVar6 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar10 + 0x10),0x1e0,6,&uStack_1d9);
  if (*_DAT_1e01cbd68 == lStack_1d8) {
    return uVar6;
  }
  lVar10 = func_0x0001900f5ac0();
  pcStack_1e8 = __CAGainMapLayer_pinned_;
  lStack_1f8 = *_DAT_1e01cbd68;
  bStack_1f9 = 0;
  uStack_219 = 6;
  ppppuStack_1f0 = &ppppuStack_1d0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar10 + 0x10),0x24f,6,&bStack_1f9);
  if (*_DAT_1e01cbd68 == lStack_1f8) {
    return (ulong)bStack_1f9;
  }
  lVar10 = func_0x0001900f5ac0((ulong)bStack_1f9);
  pcStack_208 = __CAGainMapLayer_setPinned__;
  lStack_218 = *_DAT_1e01cbd68;
  ppppuStack_210 = &ppppuStack_1f0;
  uVar6 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar10 + 0x10),0x24f,6,&uStack_219);
  if (*_DAT_1e01cbd68 == lStack_218) {
    return uVar6;
  }
  func_0x0001900f5ac0();
  return 1;
}

