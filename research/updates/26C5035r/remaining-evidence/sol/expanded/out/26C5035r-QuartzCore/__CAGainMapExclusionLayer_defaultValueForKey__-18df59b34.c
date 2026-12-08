
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

cfstringStruct *
__CAGainMapExclusionLayer_defaultValueForKey__
          (undefined8 param_1,undefined8 param_2,cfstringStruct *param_3,undefined8 param_4,
          long *param_5)

{
  uint uVar1;
  int iVar2;
  undefined4 uVar3;
  ulong uVar4;
  cfstringStruct *pcVar5;
  undefined8 uVar6;
  cfstringStruct *pcVar7;
  long lVar8;
  int *piVar9;
  cfstringStruct *pcVar10;
  undefined1 uVar11;
  long lVar12;
  long lVar13;
  double dVar14;
  undefined8 extraout_d0;
  undefined1 auVar15 [16];
  undefined1 auVar16 [16];
  undefined4 uStack_1fc;
  long lStack_1f8;
  undefined8 *****pppppuStack_1f0;
  code *pcStack_1e8;
  uint uStack_1dc;
  long lStack_1d8;
  undefined8 *****pppppuStack_1d0;
  code *pcStack_1c8;
  undefined8 uStack_1c0;
  long lStack_1b8;
  undefined8 *****pppppuStack_1b0;
  code *pcStack_1a8;
  undefined8 uStack_1a0;
  long lStack_198;
  undefined8 *****pppppuStack_190;
  code *pcStack_188;
  undefined8 uStack_180;
  long lStack_178;
  undefined8 *****pppppuStack_170;
  code *pcStack_168;
  cfstringStruct *pcStack_160;
  long lStack_158;
  long ****pppplStack_150;
  code *pcStack_148;
  undefined8 uStack_138;
  undefined *puStack_130;
  long lStack_128;
  long ****pppplStack_100;
  code *pcStack_f8;
  undefined8 uStack_e8;
  undefined *puStack_e0;
  long lStack_d8;
  long ***ppplStack_d0;
  code *pcStack_c8;
  long lStack_b8;
  undefined *puStack_b0;
  long lStack_a8;
  undefined8 uStack_a0;
  cfstringStruct *pcStack_98;
  long **pplStack_90;
  code *pcStack_88;
  undefined8 uStack_78;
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
  pcVar10 = &cfstringStruct_1e2d088a0;
  uVar4 = func_0x00019005ece0(param_3);
  if ((uVar4 & 1) == 0) {
    pcVar10 = &cfstringStruct_1e2d088c0;
    uVar4 = func_0x00019005ece0(param_3);
    if ((uVar4 & 1) == 0) {
      puStack_30 = PTR_DAT_1e0824148;
      pcVar10 = param_3;
      local_38 = param_1;
      pcVar5 = (cfstringStruct *)func_0x000190108ea0(&local_38,0x1f4973630);
    }
    else {
      pcVar5 = (cfstringStruct *)&DAT_1e2d2beb8;
    }
  }
  else {
    pcVar5 = &cfstringStruct_1e2d08840;
  }
  if (*_DAT_1e01cbd68 == local_28) {
    return pcVar5;
  }
  uVar6 = func_0x0001900f5ac0(pcVar5);
  pcStack_48 = __CAGainMapExclusionLayer_CA_automaticallyNotifiesObservers__;
  lStack_68 = *_DAT_1e01cbd68;
  pcVar5 = pcVar10;
  uStack_60 = param_1;
  pcStack_58 = param_3;
  plStack_50 = (long *)((long)register0x00000008 + -0x10);
  pcVar7 = (cfstringStruct *)func_0x000190108eb0(DAT_1e0827e90);
  if (pcVar10 == pcVar7) {
    pcVar7 = (cfstringStruct *)0x0;
  }
  else {
    puStack_70 = PTR_DAT_1e0824148;
    pcVar5 = pcVar10;
    uStack_78 = uVar6;
    pcVar7 = (cfstringStruct *)func_0x000190108ea0(&uStack_78,0x1f50571c7);
  }
  if (*_DAT_1e01cbd68 == lStack_68) {
    return pcVar7;
  }
  lVar8 = func_0x0001900f5ac0(pcVar7);
  pcStack_88 = __CAGainMapExclusionLayer_didChangeValueForKey__;
  lStack_a8 = *_DAT_1e01cbd68;
  uStack_a0 = uVar6;
  pcStack_98 = pcVar10;
  pplStack_90 = &plStack_50;
  uVar1 = _CAInternAtom(pcVar5,0);
  lVar12 = 0;
  lVar13 = 3;
  do {
    if (uVar1 == (ushort)(&__ZZ48__CAGainMapExclusionLayer_didChangeValueForKey__E5atoms)[lVar12]) {
      uVar6 = __ZN2CA11Transaction13ensure_compatEv();
      __ZN2CA5Layer17set_commit_neededEPNS_11TransactionEj
                (*(undefined8 *)(lVar8 + 0x10),uVar6,0x10000);
      break;
    }
    lVar12 = lVar12 + 1;
    lVar13 = lVar13 + -1;
  } while (lVar13 != 0);
  puStack_b0 = PTR_DAT_1e0824150;
  lStack_b8 = lVar8;
  pcVar10 = (cfstringStruct *)func_0x000190108ea0(&lStack_b8,0x1f4a1fcb0);
  uVar1 = (uint)pcVar5;
  if (*_DAT_1e01cbd68 == lStack_a8) {
    return pcVar10;
  }
  uVar6 = func_0x0001900f5ac0();
  pcStack_c8 = __CAGainMapExclusionLayer__renderLayerDefinesProperty__;
  lVar12 = 0;
  lStack_d8 = *_DAT_1e01cbd68;
  lVar13 = 3;
  do {
    ppplStack_d0 = &pplStack_90;
    if (uVar1 == (ushort)(&__ZZ55__CAGainMapExclusionLayer__renderLayerDefinesProperty__E5atoms)
                         [lVar12]) {
      pcVar10 = (cfstringStruct *)0x1;
      goto LAB_18df59db0;
    }
    lVar12 = lVar12 + 1;
    lVar13 = lVar13 + -1;
  } while (lVar13 != 0);
  puStack_e0 = PTR_DAT_1e0824150;
  uStack_e8 = uVar6;
  pcVar10 = (cfstringStruct *)func_0x000190108ea0(&uStack_e8,0x1f495ec30);
LAB_18df59db0:
  if (*_DAT_1e01cbd68 == lStack_d8) {
    return pcVar10;
  }
  uVar6 = func_0x0001900f5ac0(pcVar10);
  pcStack_f8 = __CAGainMapExclusionLayer__copyRenderLayer_layerFlags_commitFlags__;
  lStack_128 = *_DAT_1e01cbd68;
  puStack_130 = PTR_DAT_1e0824150;
  uStack_138 = uVar6;
  pppplStack_100 = &ppplStack_d0;
  pcVar10 = (cfstringStruct *)func_0x000190108ea0(&uStack_138,0x1f4950745);
  if ((pcVar10 != (cfstringStruct *)0x0) && ((*param_5 & 0x10000) != 0)) {
    if (__ZZ17x_malloc_get_zoneE4once != -1) {
      func_0x00019010b900(&__ZZ17x_malloc_get_zoneE4once,0,__ZL16malloc_zone_initv);
    }
    param_5 = (long *)func_0x00019011ab10(__ZL11malloc_zone,1,0x20,&DAT_deec3011);
    if (param_5 != (long *)0x0) {
      param_5[2] = 0;
      param_5[3] = 0;
      *(undefined4 *)(param_5 + 1) = 1;
      *(undefined4 *)((long)param_5 + 0xc) = 0x15;
      DAT_1ed9f335c = DAT_1ed9f335c + 1;
      *param_5 = (long)&DAT_1e2cf97d8;
    }
    auVar15 = func_0x0001900be3b0(uVar6);
    auVar16 = func_0x00019005ece0(auVar15._0_8_,auVar15._8_8_,&cfstringStruct_1e2d08860);
    if ((auVar16._0_8_ & 1) == 0) {
      iVar2 = func_0x00019005ece0(auVar15._0_8_,auVar16._8_8_,&cfstringStruct_1e2d08880);
      uVar11 = 2;
      if (iVar2 == 0) {
        uVar11 = 0;
      }
    }
    else {
      uVar11 = 1;
    }
    *(undefined1 *)(param_5 + 2) = uVar11;
    dVar14 = (double)func_0x0001900bd930(uVar6);
    *(float *)((long)param_5 + 0x14) = (float)dVar14;
    uVar3 = func_0x0001900be3a0(uVar6);
    *(undefined4 *)(param_5 + 3) = uVar3;
    __ZN2CA6Render5Layer12set_subclassEPNS0_13LayerSubclassE(pcVar10,param_5);
    LOAcquire();
    iVar2 = (int)param_5[1];
    *(int *)(param_5 + 1) = iVar2 + -1;
    LORelease();
    if (iVar2 == 1) {
      (**(code **)(*param_5 + 0x10))(param_5);
    }
  }
  if (*_DAT_1e01cbd68 == lStack_128) {
    return pcVar10;
  }
  uVar6 = func_0x0001900f5ac0();
  if (param_5 != (long *)0x0) {
    LOAcquire();
    iVar2 = (int)param_5[1];
    *(int *)(param_5 + 1) = iVar2 + -1;
    LORelease();
    if (iVar2 == 1) {
      (**(code **)(*param_5 + 0x10))(param_5);
    }
  }
  lVar12 = func_0x0001900f44e0(uVar6);
  pcStack_148 = __CAGainMapExclusionLayer_exclusionMode_;
  lStack_158 = *_DAT_1e01cbd68;
  pcStack_160 = (cfstringStruct *)0x0;
  uVar6 = 3;
  pppplStack_150 = (long ****)&pppplStack_100;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar12 + 0x10),0xfa,3,&pcStack_160);
  if (*_DAT_1e01cbd68 == lStack_158) {
    return pcStack_160;
  }
  lVar12 = func_0x0001900f5ac0(pcStack_160);
  pcStack_168 = __CAGainMapExclusionLayer_setExclusionMode__;
  lStack_178 = *_DAT_1e01cbd68;
  uStack_180 = uVar6;
  pppppuStack_170 = &pppplStack_150;
  pcVar10 = (cfstringStruct *)
            __ZN2CA5Layer6setterEj12_CAValueTypePKv
                      (*(undefined8 *)(lVar12 + 0x10),0xfa,3,&uStack_180);
  if (*_DAT_1e01cbd68 == lStack_178) {
    return pcVar10;
  }
  lVar12 = func_0x0001900f5ac0();
  pcStack_188 = __CAGainMapExclusionLayer_bitmapSampleAlphaThreshold_;
  lStack_198 = *_DAT_1e01cbd68;
  uStack_1a0 = 0;
  pppppuStack_190 = &pppppuStack_170;
  pcVar10 = (cfstringStruct *)
            __ZN2CA5Layer6getterEj12_CAValueTypePv
                      (*(undefined8 *)(lVar12 + 0x10),0x47,0x12,&uStack_1a0);
  if (*_DAT_1e01cbd68 == lStack_198) {
    return pcVar10;
  }
  lVar12 = func_0x0001900f5ac0(uStack_1a0);
  pcStack_1a8 = __CAGainMapExclusionLayer_setBitmapSampleAlphaThreshold__;
  lStack_1b8 = *_DAT_1e01cbd68;
  uStack_1c0 = extraout_d0;
  pppppuStack_1b0 = &pppppuStack_190;
  pcVar10 = (cfstringStruct *)
            __ZN2CA5Layer6setterEj12_CAValueTypePKv
                      (*(undefined8 *)(lVar12 + 0x10),0x47,0x12,&uStack_1c0);
  if (*_DAT_1e01cbd68 == lStack_1b8) {
    return pcVar10;
  }
  lVar12 = func_0x0001900f5ac0();
  pcStack_1c8 = __CAGainMapExclusionLayer_exclusionBitmapSeed_;
  lStack_1d8 = *_DAT_1e01cbd68;
  uStack_1dc = 0;
  uStack_1fc = 0xc;
  pppppuStack_1d0 = &pppppuStack_1b0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar12 + 0x10),0xf9,0xc,&uStack_1dc);
  if (*_DAT_1e01cbd68 == lStack_1d8) {
    return (cfstringStruct *)(ulong)uStack_1dc;
  }
  lVar12 = func_0x0001900f5ac0((cfstringStruct *)(ulong)uStack_1dc);
  pcStack_1e8 = __CAGainMapExclusionLayer_setExclusionBitmapSeed__;
  lStack_1f8 = *_DAT_1e01cbd68;
  pppppuStack_1f0 = &pppppuStack_1d0;
  pcVar10 = (cfstringStruct *)
            __ZN2CA5Layer6setterEj12_CAValueTypePKv
                      (*(undefined8 *)(lVar12 + 0x10),0xf9,0xc,&uStack_1fc);
  if (*_DAT_1e01cbd68 == lStack_1f8) {
    return pcVar10;
  }
  piVar9 = (int *)func_0x0001900f5ac0();
  if (piVar9[2] != 0) {
    iVar2 = piVar9[3];
    if (iVar2 == 0x21787063) {
      return (cfstringStruct *)(ulong)(-2 < piVar9[1] && piVar9[1] != 0);
    }
    if (iVar2 == 0x706f7274) {
      return (cfstringStruct *)(ulong)(0 < piVar9[1]);
    }
    if ((iVar2 == 0x6c636964) && (*piVar9 == 0)) {
      return (cfstringStruct *)(ulong)(piVar9[1] == -1);
    }
  }
  return (cfstringStruct *)0x0;
}

