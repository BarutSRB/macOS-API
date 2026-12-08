
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

cfstringStruct *
__CAGainMapLayer_defaultValueForKey__
          (undefined8 param_1,undefined8 param_2,cfstringStruct *param_3,undefined8 param_4,
          long *param_5)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  ulong uVar7;
  cfstringStruct *pcVar8;
  long lVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  cfstringStruct *pcVar12;
  undefined1 uVar13;
  long lVar14;
  long lVar15;
  undefined4 uVar16;
  undefined4 extraout_s0;
  undefined1 uStack_2c9;
  long lStack_2c8;
  undefined8 ****ppppuStack_2c0;
  code *pcStack_2b8;
  byte bStack_2a9;
  long lStack_2a8;
  undefined8 ****ppppuStack_2a0;
  code *pcStack_298;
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
  undefined4 uStack_20c;
  long lStack_208;
  undefined8 ****ppppuStack_200;
  code *pcStack_1f8;
  undefined4 uStack_1ec;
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
  undefined8 uStack_190;
  long lStack_188;
  undefined8 ****ppppuStack_180;
  code *pcStack_178;
  cfstringStruct *pcStack_170;
  long lStack_168;
  undefined8 ****ppppuStack_160;
  code *pcStack_158;
  undefined8 uStack_148;
  undefined *puStack_140;
  long lStack_138;
  long *plStack_130;
  undefined8 uStack_128;
  long ***ppplStack_120;
  code *pcStack_118;
  undefined8 uStack_108;
  undefined *puStack_100;
  long lStack_f8;
  long ***ppplStack_c0;
  code *pcStack_b8;
  undefined8 uStack_a8;
  undefined *puStack_a0;
  long lStack_98;
  long **pplStack_90;
  code *pcStack_88;
  long lStack_78;
  undefined *puStack_70;
  long lStack_68;
  undefined8 uStack_60;
  cfstringStruct *pcStack_58;
  long *plStack_50;
  code *pcStack_48;
  undefined8 local_38;
  undefined *puStack_30;
  long local_28;
  
  local_28 = *_DAT_1e01cbd68;
  pcVar12 = &cfstringStruct_1e2d032a0;
  uVar7 = func_0x00019005ece0(param_3);
  if ((uVar7 & 1) == 0) {
    pcVar12 = &cfstringStruct_1e2d087a0;
    iVar3 = func_0x00019005ece0(param_3);
    if (iVar3 == 0) {
      pcVar12 = &cfstringStruct_1e2d087c0;
      uVar7 = func_0x00019005ece0(param_3);
      if ((uVar7 & 1) != 0) {
        pcVar8 = (cfstringStruct *)&DAT_1e2d30258;
        goto LAB_18df59174;
      }
      pcVar12 = &cfstringStruct_1e2d087e0;
      iVar3 = func_0x00019005ece0(param_3);
      if (iVar3 == 0) {
        pcVar12 = &cfstringStruct_1e2d08800;
        iVar3 = func_0x00019005ece0(param_3);
        if (iVar3 == 0) {
          pcVar12 = &cfstringStruct_1e2d08820;
          iVar3 = func_0x00019005ece0(param_3);
          if (iVar3 == 0) {
            puStack_30 = PTR_DAT_1e0824138;
            pcVar12 = param_3;
            local_38 = param_1;
            pcVar8 = (cfstringStruct *)func_0x000190108ea0(&local_38,0x1f4973630);
            goto LAB_18df59174;
          }
        }
      }
    }
    pcVar8 = (cfstringStruct *)*_DAT_1e0164000;
  }
  else {
    pcVar8 = &cfstringStruct_1e2d08740;
  }
LAB_18df59174:
  if (*_DAT_1e01cbd68 == local_28) {
    return pcVar8;
  }
  lVar9 = func_0x0001900f5ac0(pcVar8);
  pcStack_48 = __CAGainMapLayer_didChangeValueForKey__;
  lStack_68 = *_DAT_1e01cbd68;
  uStack_60 = param_1;
  pcStack_58 = param_3;
  plStack_50 = (long *)((long)register0x00000008 + -0x10);
  uVar2 = _CAInternAtom(pcVar12,0);
  lVar14 = 0;
  lVar15 = 6;
  do {
    if (uVar2 == (ushort)(&__ZZ39__CAGainMapLayer_didChangeValueForKey__E5atoms)[lVar14]) {
      uVar10 = __ZN2CA11Transaction13ensure_compatEv();
      __ZN2CA5Layer17set_commit_neededEPNS_11TransactionEj
                (*(undefined8 *)(lVar9 + 0x10),uVar10,0x10000);
      break;
    }
    lVar14 = lVar14 + 1;
    lVar15 = lVar15 + -1;
  } while (lVar15 != 0);
  puStack_70 = PTR_DAT_1e0824140;
  lStack_78 = lVar9;
  pcVar8 = (cfstringStruct *)func_0x000190108ea0(&lStack_78,0x1f4a1fcb0);
  if (*_DAT_1e01cbd68 == lStack_68) {
    return pcVar8;
  }
  uVar10 = func_0x0001900f5ac0();
  pcStack_88 = __CAGainMapLayer__renderLayerDefinesProperty__;
  lVar14 = 0;
  lStack_98 = *_DAT_1e01cbd68;
  lVar15 = 6;
  do {
    pplStack_90 = &plStack_50;
    if ((uint)pcVar12 ==
        (uint)(ushort)(&__ZZ46__CAGainMapLayer__renderLayerDefinesProperty__E5atoms)[lVar14]) {
      pcVar8 = (cfstringStruct *)0x1;
      goto LAB_18df59330;
    }
    lVar14 = lVar14 + 1;
    lVar15 = lVar15 + -1;
  } while (lVar15 != 0);
  puStack_a0 = PTR_DAT_1e0824140;
  uStack_a8 = uVar10;
  pcVar8 = (cfstringStruct *)func_0x000190108ea0(&uStack_a8,0x1f495ec30);
LAB_18df59330:
  if (*_DAT_1e01cbd68 == lStack_98) {
    return pcVar8;
  }
  uVar10 = func_0x0001900f5ac0(pcVar8);
  pcStack_b8 = __CAGainMapLayer__copyRenderLayer_layerFlags_commitFlags__;
  lStack_f8 = *_DAT_1e01cbd68;
  puStack_100 = PTR_DAT_1e0824140;
  uStack_108 = uVar10;
  ppplStack_c0 = &pplStack_90;
  pcVar8 = (cfstringStruct *)func_0x000190108ea0(&uStack_108,0x1f4950745);
  if ((pcVar8 == (cfstringStruct *)0x0) || ((*param_5 & 0x10000) == 0)) goto LAB_18df59544;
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
  uVar11 = func_0x0001900bfbb0(uVar10);
  pcVar12 = &cfstringStruct_1e2d08740;
  iVar3 = func_0x00019005ece0();
  if (iVar3 == 0) {
    pcVar12 = &cfstringStruct_1e2d08760;
    iVar3 = func_0x00019005ece0(uVar11);
    if (iVar3 != 0) {
      uVar13 = 2;
      goto LAB_18df5948c;
    }
    pcVar12 = &cfstringStruct_1e2d08780;
    iVar3 = func_0x00019005ece0(uVar11);
    if (iVar3 != 0) {
      uVar13 = 3;
      goto LAB_18df5948c;
    }
    *(undefined1 *)(param_5 + 2) = 0;
  }
  else {
    uVar13 = 1;
LAB_18df5948c:
    *(undefined1 *)(param_5 + 2) = uVar13;
  }
  iVar3 = func_0x0001900bdf70(uVar10);
  uVar16 = func_0x0001900bfc50(uVar10);
  *(undefined4 *)((long)param_5 + 0x14) = uVar16;
  iVar4 = func_0x0001900bf060(uVar10);
  iVar5 = func_0x0001900beb80(uVar10);
  iVar6 = func_0x000190069300(uVar10);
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
  __ZN2CA6Render5Layer12set_subclassEPNS0_13LayerSubclassE(pcVar8,param_5);
  LOAcquire();
  iVar3 = (int)param_5[1];
  *(int *)(param_5 + 1) = iVar3 + -1;
  LORelease();
  if (iVar3 == 1) {
    (**(code **)(*param_5 + 0x10))(param_5);
  }
LAB_18df59544:
  if (*_DAT_1e01cbd68 == lStack_f8) {
    return pcVar8;
  }
  uVar10 = func_0x0001900f5ac0();
  LOAcquire();
  iVar3 = (int)param_5[1];
  *(int *)(param_5 + 1) = iVar3 + -1;
  LORelease();
  if (iVar3 == 1) {
    (**(code **)(*param_5 + 0x10))(param_5);
  }
  uVar11 = func_0x0001900f44e0(uVar10);
  pcStack_118 = __CAGainMapLayer_CA_automaticallyNotifiesObservers__;
  lStack_138 = *_DAT_1e01cbd68;
  plStack_130 = param_5;
  uStack_128 = uVar10;
  ppplStack_120 = (long ***)&ppplStack_c0;
  pcVar8 = (cfstringStruct *)func_0x000190108eb0(DAT_1e0827e98);
  if (pcVar12 == pcVar8) {
    pcVar12 = (cfstringStruct *)0x0;
  }
  else {
    puStack_140 = PTR_DAT_1e0824138;
    uStack_148 = uVar11;
    pcVar12 = (cfstringStruct *)func_0x000190108ea0(&uStack_148,0x1f50571c7,pcVar12);
  }
  if (*_DAT_1e01cbd68 == lStack_138) {
    return pcVar12;
  }
  lVar14 = func_0x0001900f5ac0(pcVar12);
  pcStack_158 = __CAGainMapLayer_renderMode_;
  lStack_168 = *_DAT_1e01cbd68;
  pcStack_170 = (cfstringStruct *)0x0;
  uVar10 = 3;
  ppppuStack_160 = &ppplStack_120;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar14 + 0x10),0x27e,3,&pcStack_170);
  if (*_DAT_1e01cbd68 == lStack_168) {
    return pcStack_170;
  }
  lVar14 = func_0x0001900f5ac0(pcStack_170);
  pcStack_178 = __CAGainMapLayer_setRenderMode__;
  lStack_188 = *_DAT_1e01cbd68;
  uStack_190 = uVar10;
  ppppuStack_180 = &ppppuStack_160;
  pcVar12 = (cfstringStruct *)
            __ZN2CA5Layer6setterEj12_CAValueTypePKv
                      (*(undefined8 *)(lVar14 + 0x10),0x27e,3,&uStack_190);
  if (*_DAT_1e01cbd68 == lStack_188) {
    return pcVar12;
  }
  lVar14 = func_0x0001900f5ac0();
  pcStack_198 = __CAGainMapLayer_disableResolutionTransition_;
  lStack_1a8 = *_DAT_1e01cbd68;
  bStack_1a9 = 0;
  uStack_1c9 = 6;
  ppppuStack_1a0 = &ppppuStack_180;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar14 + 0x10),0xce,6,&bStack_1a9);
  if (*_DAT_1e01cbd68 == lStack_1a8) {
    return (cfstringStruct *)(ulong)bStack_1a9;
  }
  lVar14 = func_0x0001900f5ac0((cfstringStruct *)(ulong)bStack_1a9);
  pcStack_1b8 = __CAGainMapLayer_setDisableResolutionTransition__;
  lStack_1c8 = *_DAT_1e01cbd68;
  ppppuStack_1c0 = &ppppuStack_1a0;
  pcVar12 = (cfstringStruct *)
            __ZN2CA5Layer6setterEj12_CAValueTypePKv
                      (*(undefined8 *)(lVar14 + 0x10),0xce,6,&uStack_1c9);
  if (*_DAT_1e01cbd68 == lStack_1c8) {
    return pcVar12;
  }
  lVar14 = func_0x0001900f5ac0();
  pcStack_1d8 = __CAGainMapLayer_resolutionTransitionStrength_;
  lStack_1e8 = *_DAT_1e01cbd68;
  uStack_1ec = 0;
  ppppuStack_1e0 = &ppppuStack_1c0;
  pcVar12 = (cfstringStruct *)
            __ZN2CA5Layer6getterEj12_CAValueTypePv
                      (*(undefined8 *)(lVar14 + 0x10),0x285,0x11,&uStack_1ec);
  if (*_DAT_1e01cbd68 == lStack_1e8) {
    return pcVar12;
  }
  lVar14 = func_0x0001900f5ac0(uStack_1ec);
  pcStack_1f8 = __CAGainMapLayer_setResolutionTransitionStrength__;
  lStack_208 = *_DAT_1e01cbd68;
  uStack_20c = extraout_s0;
  ppppuStack_200 = &ppppuStack_1e0;
  pcVar12 = (cfstringStruct *)
            __ZN2CA5Layer6setterEj12_CAValueTypePKv
                      (*(undefined8 *)(lVar14 + 0x10),0x285,0x11,&uStack_20c);
  if (*_DAT_1e01cbd68 == lStack_208) {
    return pcVar12;
  }
  lVar14 = func_0x0001900f5ac0();
  pcStack_218 = __CAGainMapLayer_maskableByExclusionLayers_;
  lStack_228 = *_DAT_1e01cbd68;
  bStack_229 = 0;
  uStack_249 = 6;
  ppppuStack_220 = &ppppuStack_200;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar14 + 0x10),0x21b,6,&bStack_229);
  if (*_DAT_1e01cbd68 == lStack_228) {
    return (cfstringStruct *)(ulong)bStack_229;
  }
  lVar14 = func_0x0001900f5ac0((cfstringStruct *)(ulong)bStack_229);
  pcStack_238 = __CAGainMapLayer_setMaskableByExclusionLayers__;
  lStack_248 = *_DAT_1e01cbd68;
  ppppuStack_240 = &ppppuStack_220;
  pcVar12 = (cfstringStruct *)
            __ZN2CA5Layer6setterEj12_CAValueTypePKv
                      (*(undefined8 *)(lVar14 + 0x10),0x21b,6,&uStack_249);
  if (*_DAT_1e01cbd68 == lStack_248) {
    return pcVar12;
  }
  lVar14 = func_0x0001900f5ac0();
  pcStack_258 = __CAGainMapLayer_intersectsContents_;
  lStack_268 = *_DAT_1e01cbd68;
  bStack_269 = 0;
  uStack_289 = 6;
  ppppuStack_260 = &ppppuStack_240;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar14 + 0x10),0x1e0,6,&bStack_269);
  if (*_DAT_1e01cbd68 == lStack_268) {
    return (cfstringStruct *)(ulong)bStack_269;
  }
  lVar14 = func_0x0001900f5ac0((cfstringStruct *)(ulong)bStack_269);
  pcStack_278 = __CAGainMapLayer_setIntersectsContents__;
  lStack_288 = *_DAT_1e01cbd68;
  ppppuStack_280 = &ppppuStack_260;
  pcVar12 = (cfstringStruct *)
            __ZN2CA5Layer6setterEj12_CAValueTypePKv
                      (*(undefined8 *)(lVar14 + 0x10),0x1e0,6,&uStack_289);
  if (*_DAT_1e01cbd68 == lStack_288) {
    return pcVar12;
  }
  lVar14 = func_0x0001900f5ac0();
  pcStack_298 = __CAGainMapLayer_pinned_;
  lStack_2a8 = *_DAT_1e01cbd68;
  bStack_2a9 = 0;
  uStack_2c9 = 6;
  ppppuStack_2a0 = &ppppuStack_280;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar14 + 0x10),0x24f,6,&bStack_2a9);
  if (*_DAT_1e01cbd68 == lStack_2a8) {
    return (cfstringStruct *)(ulong)bStack_2a9;
  }
  lVar14 = func_0x0001900f5ac0((cfstringStruct *)(ulong)bStack_2a9);
  pcStack_2b8 = __CAGainMapLayer_setPinned__;
  lStack_2c8 = *_DAT_1e01cbd68;
  ppppuStack_2c0 = &ppppuStack_2a0;
  pcVar12 = (cfstringStruct *)
            __ZN2CA5Layer6setterEj12_CAValueTypePKv
                      (*(undefined8 *)(lVar14 + 0x10),0x24f,6,&uStack_2c9);
  if (*_DAT_1e01cbd68 == lStack_2c8) {
    return pcVar12;
  }
  func_0x0001900f5ac0();
  return (cfstringStruct *)0x1;
}

