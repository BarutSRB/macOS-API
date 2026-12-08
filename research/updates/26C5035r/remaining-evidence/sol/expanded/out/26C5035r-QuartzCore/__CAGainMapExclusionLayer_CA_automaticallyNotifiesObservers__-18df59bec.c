
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapExclusionLayer_CA_automaticallyNotifiesObservers__
                (undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4,long *param_5
                )

{
  uint uVar1;
  int iVar2;
  undefined4 uVar3;
  long lVar4;
  ulong uVar5;
  long lVar6;
  undefined8 uVar7;
  int *piVar8;
  undefined1 uVar9;
  long lVar10;
  long lVar11;
  double dVar12;
  undefined8 extraout_d0;
  undefined1 auVar13 [16];
  undefined1 auVar14 [16];
  undefined4 uStack_1bc;
  long lStack_1b8;
  undefined8 *****pppppuStack_1b0;
  code *pcStack_1a8;
  uint uStack_19c;
  long lStack_198;
  undefined8 *****pppppuStack_190;
  code *pcStack_188;
  undefined8 uStack_180;
  long lStack_178;
  undefined8 *****pppppuStack_170;
  code *pcStack_168;
  undefined8 uStack_160;
  long lStack_158;
  undefined8 *****pppppuStack_150;
  code *pcStack_148;
  undefined8 uStack_140;
  long lStack_138;
  long ****pppplStack_130;
  code *pcStack_128;
  ulong uStack_120;
  long lStack_118;
  long ****pppplStack_110;
  code *pcStack_108;
  undefined8 uStack_f8;
  undefined *puStack_f0;
  long lStack_e8;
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
  long lStack_58;
  long *plStack_50;
  code *pcStack_48;
  undefined8 local_38;
  undefined *puStack_30;
  long local_28;
  
  local_28 = *_DAT_1e01cbd68;
  lVar10 = param_3;
  lVar4 = func_0x000190108eb0(DAT_1e0827e90);
  if (param_3 == lVar4) {
    uVar5 = 0;
  }
  else {
    puStack_30 = PTR_DAT_1e0824148;
    lVar10 = param_3;
    local_38 = param_1;
    uVar5 = func_0x000190108ea0(&local_38,0x1f50571c7);
  }
  if (*_DAT_1e01cbd68 == local_28) {
    return uVar5;
  }
  lVar6 = func_0x0001900f5ac0(uVar5);
  pcStack_48 = __CAGainMapExclusionLayer_didChangeValueForKey__;
  lStack_68 = *_DAT_1e01cbd68;
  uStack_60 = param_1;
  lStack_58 = param_3;
  plStack_50 = (long *)((long)register0x00000008 + -0x10);
  uVar1 = _CAInternAtom(lVar10,0);
  lVar4 = 0;
  lVar11 = 3;
  do {
    if (uVar1 == (ushort)(&__ZZ48__CAGainMapExclusionLayer_didChangeValueForKey__E5atoms)[lVar4]) {
      uVar7 = __ZN2CA11Transaction13ensure_compatEv();
      __ZN2CA5Layer17set_commit_neededEPNS_11TransactionEj
                (*(undefined8 *)(lVar6 + 0x10),uVar7,0x10000);
      break;
    }
    lVar4 = lVar4 + 1;
    lVar11 = lVar11 + -1;
  } while (lVar11 != 0);
  puStack_70 = PTR_DAT_1e0824150;
  lStack_78 = lVar6;
  uVar5 = func_0x000190108ea0(&lStack_78,0x1f4a1fcb0);
  uVar1 = (uint)lVar10;
  if (*_DAT_1e01cbd68 == lStack_68) {
    return uVar5;
  }
  uVar7 = func_0x0001900f5ac0();
  pcStack_88 = __CAGainMapExclusionLayer__renderLayerDefinesProperty__;
  lVar10 = 0;
  lStack_98 = *_DAT_1e01cbd68;
  lVar4 = 3;
  do {
    pplStack_90 = &plStack_50;
    if (uVar1 == (ushort)(&__ZZ55__CAGainMapExclusionLayer__renderLayerDefinesProperty__E5atoms)
                         [lVar10]) {
      uVar5 = 1;
      goto LAB_18df59db0;
    }
    lVar10 = lVar10 + 1;
    lVar4 = lVar4 + -1;
  } while (lVar4 != 0);
  puStack_a0 = PTR_DAT_1e0824150;
  uStack_a8 = uVar7;
  uVar5 = func_0x000190108ea0(&uStack_a8,0x1f495ec30);
LAB_18df59db0:
  if (*_DAT_1e01cbd68 == lStack_98) {
    return uVar5;
  }
  uVar7 = func_0x0001900f5ac0(uVar5);
  pcStack_b8 = __CAGainMapExclusionLayer__copyRenderLayer_layerFlags_commitFlags__;
  lStack_e8 = *_DAT_1e01cbd68;
  puStack_f0 = PTR_DAT_1e0824150;
  uStack_f8 = uVar7;
  ppplStack_c0 = &pplStack_90;
  uVar5 = func_0x000190108ea0(&uStack_f8,0x1f4950745);
  if ((uVar5 != 0) && ((*param_5 & 0x10000) != 0)) {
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
    auVar13 = func_0x0001900be3b0(uVar7);
    auVar14 = func_0x00019005ece0(auVar13._0_8_,auVar13._8_8_,&cfstringStruct_1e2d08860);
    if ((auVar14._0_8_ & 1) == 0) {
      iVar2 = func_0x00019005ece0(auVar13._0_8_,auVar14._8_8_,&cfstringStruct_1e2d08880);
      uVar9 = 2;
      if (iVar2 == 0) {
        uVar9 = 0;
      }
    }
    else {
      uVar9 = 1;
    }
    *(undefined1 *)(param_5 + 2) = uVar9;
    dVar12 = (double)func_0x0001900bd930(uVar7);
    *(float *)((long)param_5 + 0x14) = (float)dVar12;
    uVar3 = func_0x0001900be3a0(uVar7);
    *(undefined4 *)(param_5 + 3) = uVar3;
    __ZN2CA6Render5Layer12set_subclassEPNS0_13LayerSubclassE(uVar5,param_5);
    LOAcquire();
    iVar2 = (int)param_5[1];
    *(int *)(param_5 + 1) = iVar2 + -1;
    LORelease();
    if (iVar2 == 1) {
      (**(code **)(*param_5 + 0x10))(param_5);
    }
  }
  if (*_DAT_1e01cbd68 == lStack_e8) {
    return uVar5;
  }
  uVar7 = func_0x0001900f5ac0();
  if (param_5 != (long *)0x0) {
    LOAcquire();
    iVar2 = (int)param_5[1];
    *(int *)(param_5 + 1) = iVar2 + -1;
    LORelease();
    if (iVar2 == 1) {
      (**(code **)(*param_5 + 0x10))(param_5);
    }
  }
  lVar10 = func_0x0001900f44e0(uVar7);
  pcStack_108 = __CAGainMapExclusionLayer_exclusionMode_;
  lStack_118 = *_DAT_1e01cbd68;
  uStack_120 = 0;
  uVar7 = 3;
  pppplStack_110 = &ppplStack_c0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar10 + 0x10),0xfa,3,&uStack_120);
  if (*_DAT_1e01cbd68 == lStack_118) {
    return uStack_120;
  }
  lVar10 = func_0x0001900f5ac0(uStack_120);
  pcStack_128 = __CAGainMapExclusionLayer_setExclusionMode__;
  lStack_138 = *_DAT_1e01cbd68;
  uStack_140 = uVar7;
  pppplStack_130 = (long ****)&pppplStack_110;
  uVar5 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar10 + 0x10),0xfa,3,&uStack_140)
  ;
  if (*_DAT_1e01cbd68 == lStack_138) {
    return uVar5;
  }
  lVar10 = func_0x0001900f5ac0();
  pcStack_148 = __CAGainMapExclusionLayer_bitmapSampleAlphaThreshold_;
  lStack_158 = *_DAT_1e01cbd68;
  uStack_160 = 0;
  pppppuStack_150 = &pppplStack_130;
  uVar5 = __ZN2CA5Layer6getterEj12_CAValueTypePv
                    (*(undefined8 *)(lVar10 + 0x10),0x47,0x12,&uStack_160);
  if (*_DAT_1e01cbd68 == lStack_158) {
    return uVar5;
  }
  lVar10 = func_0x0001900f5ac0(uStack_160);
  pcStack_168 = __CAGainMapExclusionLayer_setBitmapSampleAlphaThreshold__;
  lStack_178 = *_DAT_1e01cbd68;
  uStack_180 = extraout_d0;
  pppppuStack_170 = &pppppuStack_150;
  uVar5 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar10 + 0x10),0x47,0x12,&uStack_180);
  if (*_DAT_1e01cbd68 == lStack_178) {
    return uVar5;
  }
  lVar10 = func_0x0001900f5ac0();
  pcStack_188 = __CAGainMapExclusionLayer_exclusionBitmapSeed_;
  lStack_198 = *_DAT_1e01cbd68;
  uStack_19c = 0;
  uStack_1bc = 0xc;
  pppppuStack_190 = &pppppuStack_170;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar10 + 0x10),0xf9,0xc,&uStack_19c);
  if (*_DAT_1e01cbd68 == lStack_198) {
    return (ulong)uStack_19c;
  }
  lVar10 = func_0x0001900f5ac0((ulong)uStack_19c);
  pcStack_1a8 = __CAGainMapExclusionLayer_setExclusionBitmapSeed__;
  lStack_1b8 = *_DAT_1e01cbd68;
  pppppuStack_1b0 = &pppppuStack_190;
  uVar5 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar10 + 0x10),0xf9,0xc,&uStack_1bc);
  if (*_DAT_1e01cbd68 == lStack_1b8) {
    return uVar5;
  }
  piVar8 = (int *)func_0x0001900f5ac0();
  if (piVar8[2] != 0) {
    iVar2 = piVar8[3];
    if (iVar2 == 0x21787063) {
      return (ulong)(-2 < piVar8[1] && piVar8[1] != 0);
    }
    if (iVar2 == 0x706f7274) {
      return (ulong)(0 < piVar8[1]);
    }
    if ((iVar2 == 0x6c636964) && (*piVar8 == 0)) {
      return (ulong)(piVar8[1] == -1);
    }
  }
  return 0;
}

