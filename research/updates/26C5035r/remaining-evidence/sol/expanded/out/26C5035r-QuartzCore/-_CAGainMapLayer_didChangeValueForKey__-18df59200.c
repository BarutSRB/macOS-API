
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapLayer_didChangeValueForKey__
                (long param_1,undefined8 param_2,cfstringStruct *param_3,undefined8 param_4,
                long *param_5)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  ulong uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  cfstringStruct *pcVar10;
  undefined1 uVar11;
  long lVar12;
  long lVar13;
  undefined4 uVar14;
  undefined4 extraout_s0;
  undefined1 uStack_289;
  long lStack_288;
  undefined8 ****ppppuStack_280;
  code *pcStack_278;
  byte bStack_269;
  long lStack_268;
  undefined8 ****ppppuStack_260;
  code *pcStack_258;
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
  undefined4 uStack_1cc;
  long lStack_1c8;
  undefined8 ****ppppuStack_1c0;
  code *pcStack_1b8;
  undefined4 uStack_1ac;
  long lStack_1a8;
  undefined8 ****ppppuStack_1a0;
  code *pcStack_198;
  undefined1 uStack_189;
  long lStack_188;
  undefined8 ****ppppuStack_180;
  code *pcStack_178;
  byte bStack_169;
  long lStack_168;
  undefined8 ****ppppuStack_160;
  code *pcStack_158;
  undefined8 uStack_150;
  long lStack_148;
  undefined8 ****ppppuStack_140;
  code *pcStack_138;
  ulong uStack_130;
  long lStack_128;
  long ***ppplStack_120;
  code *pcStack_118;
  undefined8 uStack_108;
  undefined *puStack_100;
  long lStack_f8;
  long *plStack_f0;
  undefined8 uStack_e8;
  long ***ppplStack_e0;
  code *pcStack_d8;
  undefined8 uStack_c8;
  undefined *puStack_c0;
  long lStack_b8;
  long **pplStack_80;
  code *pcStack_78;
  undefined8 uStack_68;
  undefined *puStack_60;
  long lStack_58;
  long *plStack_50;
  code *pcStack_48;
  long local_38;
  undefined *puStack_30;
  long local_28;
  
  local_28 = *_DAT_1e01cbd68;
  uVar2 = _CAInternAtom(param_3,0);
  lVar12 = 0;
  lVar13 = 6;
  do {
    if (uVar2 == (ushort)(&__ZZ39__CAGainMapLayer_didChangeValueForKey__E5atoms)[lVar12]) {
      uVar8 = __ZN2CA11Transaction13ensure_compatEv();
      __ZN2CA5Layer17set_commit_neededEPNS_11TransactionEj
                (*(undefined8 *)(param_1 + 0x10),uVar8,0x10000);
      break;
    }
    lVar12 = lVar12 + 1;
    lVar13 = lVar13 + -1;
  } while (lVar13 != 0);
  puStack_30 = PTR_DAT_1e0824140;
  local_38 = param_1;
  uVar7 = func_0x000190108ea0(&local_38,0x1f4a1fcb0);
  if (*_DAT_1e01cbd68 == local_28) {
    return uVar7;
  }
  uVar8 = func_0x0001900f5ac0();
  pcStack_48 = __CAGainMapLayer__renderLayerDefinesProperty__;
  lVar12 = 0;
  lStack_58 = *_DAT_1e01cbd68;
  lVar13 = 6;
  do {
    plStack_50 = (long *)((long)register0x00000008 + -0x10);
    if ((uint)param_3 ==
        (uint)(ushort)(&__ZZ46__CAGainMapLayer__renderLayerDefinesProperty__E5atoms)[lVar12]) {
      uVar7 = 1;
      goto LAB_18df59330;
    }
    lVar12 = lVar12 + 1;
    lVar13 = lVar13 + -1;
  } while (lVar13 != 0);
  puStack_60 = PTR_DAT_1e0824140;
  uStack_68 = uVar8;
  uVar7 = func_0x000190108ea0(&uStack_68,0x1f495ec30);
LAB_18df59330:
  if (*_DAT_1e01cbd68 == lStack_58) {
    return uVar7;
  }
  uVar8 = func_0x0001900f5ac0(uVar7);
  pcStack_78 = __CAGainMapLayer__copyRenderLayer_layerFlags_commitFlags__;
  lStack_b8 = *_DAT_1e01cbd68;
  puStack_c0 = PTR_DAT_1e0824140;
  uStack_c8 = uVar8;
  pplStack_80 = &plStack_50;
  uVar7 = func_0x000190108ea0(&uStack_c8,0x1f4950745);
  if ((uVar7 == 0) || ((*param_5 & 0x10000) == 0)) goto LAB_18df59544;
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
  uVar9 = func_0x0001900bfbb0(uVar8);
  param_3 = &cfstringStruct_1e2d08740;
  iVar3 = func_0x00019005ece0();
  if (iVar3 == 0) {
    param_3 = &cfstringStruct_1e2d08760;
    iVar3 = func_0x00019005ece0(uVar9);
    if (iVar3 != 0) {
      uVar11 = 2;
      goto LAB_18df5948c;
    }
    param_3 = &cfstringStruct_1e2d08780;
    iVar3 = func_0x00019005ece0(uVar9);
    if (iVar3 != 0) {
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
  iVar3 = func_0x0001900bdf70(uVar8);
  uVar14 = func_0x0001900bfc50(uVar8);
  *(undefined4 *)((long)param_5 + 0x14) = uVar14;
  iVar4 = func_0x0001900bf060(uVar8);
  iVar5 = func_0x0001900beb80(uVar8);
  iVar6 = func_0x000190069300(uVar8);
  uVar2 = 0x100;
  if (iVar3 == 0) {
    uVar2 = 0;
  }
  uVar1 = uVar2 | 0x200;
  if (iVar4 == 0) {
    uVar1 = uVar2;
  }
  uVar2 = uVar1 | 0x400;
  if (iVar5 == 0) {
    uVar2 = uVar1;
  }
  uVar1 = uVar2 | 0x800;
  if (iVar6 == 0) {
    uVar1 = uVar2;
  }
  *(uint *)((long)param_5 + 0xc) = *(uint *)((long)param_5 + 0xc) | uVar1;
  __ZN2CA6Render5Layer12set_subclassEPNS0_13LayerSubclassE(uVar7,param_5);
  LOAcquire();
  iVar3 = (int)param_5[1];
  *(int *)(param_5 + 1) = iVar3 + -1;
  LORelease();
  if (iVar3 == 1) {
    (**(code **)(*param_5 + 0x10))(param_5);
  }
LAB_18df59544:
  if (*_DAT_1e01cbd68 == lStack_b8) {
    return uVar7;
  }
  uVar8 = func_0x0001900f5ac0();
  LOAcquire();
  iVar3 = (int)param_5[1];
  *(int *)(param_5 + 1) = iVar3 + -1;
  LORelease();
  if (iVar3 == 1) {
    (**(code **)(*param_5 + 0x10))(param_5);
  }
  uVar9 = func_0x0001900f44e0(uVar8);
  pcStack_d8 = __CAGainMapLayer_CA_automaticallyNotifiesObservers__;
  lStack_f8 = *_DAT_1e01cbd68;
  plStack_f0 = param_5;
  uStack_e8 = uVar8;
  ppplStack_e0 = &pplStack_80;
  pcVar10 = (cfstringStruct *)func_0x000190108eb0(DAT_1e0827e98);
  if (param_3 == pcVar10) {
    uVar7 = 0;
  }
  else {
    puStack_100 = PTR_DAT_1e0824138;
    uStack_108 = uVar9;
    uVar7 = func_0x000190108ea0(&uStack_108,0x1f50571c7,param_3);
  }
  if (*_DAT_1e01cbd68 == lStack_f8) {
    return uVar7;
  }
  lVar12 = func_0x0001900f5ac0(uVar7);
  pcStack_118 = __CAGainMapLayer_renderMode_;
  lStack_128 = *_DAT_1e01cbd68;
  uStack_130 = 0;
  uVar8 = 3;
  ppplStack_120 = (long ***)&ppplStack_e0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar12 + 0x10),0x27e,3,&uStack_130);
  if (*_DAT_1e01cbd68 == lStack_128) {
    return uStack_130;
  }
  lVar12 = func_0x0001900f5ac0(uStack_130);
  pcStack_138 = __CAGainMapLayer_setRenderMode__;
  lStack_148 = *_DAT_1e01cbd68;
  uStack_150 = uVar8;
  ppppuStack_140 = &ppplStack_120;
  uVar7 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar12 + 0x10),0x27e,3,&uStack_150);
  if (*_DAT_1e01cbd68 == lStack_148) {
    return uVar7;
  }
  lVar12 = func_0x0001900f5ac0();
  pcStack_158 = __CAGainMapLayer_disableResolutionTransition_;
  lStack_168 = *_DAT_1e01cbd68;
  bStack_169 = 0;
  uStack_189 = 6;
  ppppuStack_160 = &ppppuStack_140;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar12 + 0x10),0xce,6,&bStack_169);
  if (*_DAT_1e01cbd68 == lStack_168) {
    return (ulong)bStack_169;
  }
  lVar12 = func_0x0001900f5ac0((ulong)bStack_169);
  pcStack_178 = __CAGainMapLayer_setDisableResolutionTransition__;
  lStack_188 = *_DAT_1e01cbd68;
  ppppuStack_180 = &ppppuStack_160;
  uVar7 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar12 + 0x10),0xce,6,&uStack_189)
  ;
  if (*_DAT_1e01cbd68 == lStack_188) {
    return uVar7;
  }
  lVar12 = func_0x0001900f5ac0();
  pcStack_198 = __CAGainMapLayer_resolutionTransitionStrength_;
  lStack_1a8 = *_DAT_1e01cbd68;
  uStack_1ac = 0;
  ppppuStack_1a0 = &ppppuStack_180;
  uVar7 = __ZN2CA5Layer6getterEj12_CAValueTypePv
                    (*(undefined8 *)(lVar12 + 0x10),0x285,0x11,&uStack_1ac);
  if (*_DAT_1e01cbd68 == lStack_1a8) {
    return uVar7;
  }
  lVar12 = func_0x0001900f5ac0(uStack_1ac);
  pcStack_1b8 = __CAGainMapLayer_setResolutionTransitionStrength__;
  lStack_1c8 = *_DAT_1e01cbd68;
  uStack_1cc = extraout_s0;
  ppppuStack_1c0 = &ppppuStack_1a0;
  uVar7 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar12 + 0x10),0x285,0x11,&uStack_1cc);
  if (*_DAT_1e01cbd68 == lStack_1c8) {
    return uVar7;
  }
  lVar12 = func_0x0001900f5ac0();
  pcStack_1d8 = __CAGainMapLayer_maskableByExclusionLayers_;
  lStack_1e8 = *_DAT_1e01cbd68;
  bStack_1e9 = 0;
  uStack_209 = 6;
  ppppuStack_1e0 = &ppppuStack_1c0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar12 + 0x10),0x21b,6,&bStack_1e9);
  if (*_DAT_1e01cbd68 == lStack_1e8) {
    return (ulong)bStack_1e9;
  }
  lVar12 = func_0x0001900f5ac0((ulong)bStack_1e9);
  pcStack_1f8 = __CAGainMapLayer_setMaskableByExclusionLayers__;
  lStack_208 = *_DAT_1e01cbd68;
  ppppuStack_200 = &ppppuStack_1e0;
  uVar7 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar12 + 0x10),0x21b,6,&uStack_209);
  if (*_DAT_1e01cbd68 == lStack_208) {
    return uVar7;
  }
  lVar12 = func_0x0001900f5ac0();
  pcStack_218 = __CAGainMapLayer_intersectsContents_;
  lStack_228 = *_DAT_1e01cbd68;
  bStack_229 = 0;
  uStack_249 = 6;
  ppppuStack_220 = &ppppuStack_200;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar12 + 0x10),0x1e0,6,&bStack_229);
  if (*_DAT_1e01cbd68 == lStack_228) {
    return (ulong)bStack_229;
  }
  lVar12 = func_0x0001900f5ac0((ulong)bStack_229);
  pcStack_238 = __CAGainMapLayer_setIntersectsContents__;
  lStack_248 = *_DAT_1e01cbd68;
  ppppuStack_240 = &ppppuStack_220;
  uVar7 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar12 + 0x10),0x1e0,6,&uStack_249);
  if (*_DAT_1e01cbd68 == lStack_248) {
    return uVar7;
  }
  lVar12 = func_0x0001900f5ac0();
  pcStack_258 = __CAGainMapLayer_pinned_;
  lStack_268 = *_DAT_1e01cbd68;
  bStack_269 = 0;
  uStack_289 = 6;
  ppppuStack_260 = &ppppuStack_240;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar12 + 0x10),0x24f,6,&bStack_269);
  if (*_DAT_1e01cbd68 == lStack_268) {
    return (ulong)bStack_269;
  }
  lVar12 = func_0x0001900f5ac0((ulong)bStack_269);
  pcStack_278 = __CAGainMapLayer_setPinned__;
  lStack_288 = *_DAT_1e01cbd68;
  ppppuStack_280 = &ppppuStack_260;
  uVar7 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar12 + 0x10),0x24f,6,&uStack_289);
  if (*_DAT_1e01cbd68 == lStack_288) {
    return uVar7;
  }
  func_0x0001900f5ac0();
  return 1;
}

