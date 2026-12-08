
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapExclusionLayer_didChangeValueForKey__
                (long param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,long *param_5
                )

{
  uint uVar1;
  int iVar2;
  undefined4 uVar3;
  ulong uVar4;
  undefined8 uVar5;
  int *piVar6;
  undefined1 uVar7;
  long lVar8;
  long lVar9;
  double dVar10;
  undefined8 extraout_d0;
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  undefined4 uStack_17c;
  long lStack_178;
  undefined8 *****pppppuStack_170;
  code *pcStack_168;
  uint uStack_15c;
  long lStack_158;
  undefined8 *****pppppuStack_150;
  code *pcStack_148;
  undefined8 uStack_140;
  long lStack_138;
  undefined8 *****pppppuStack_130;
  code *pcStack_128;
  undefined8 uStack_120;
  long lStack_118;
  long ****pppplStack_110;
  code *pcStack_108;
  undefined8 uStack_100;
  long lStack_f8;
  long ****pppplStack_f0;
  code *pcStack_e8;
  ulong uStack_e0;
  long lStack_d8;
  long ***ppplStack_d0;
  code *pcStack_c8;
  undefined8 uStack_b8;
  undefined *puStack_b0;
  long lStack_a8;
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
  uVar1 = _CAInternAtom(param_3,0);
  lVar8 = 0;
  lVar9 = 3;
  do {
    if (uVar1 == (ushort)(&__ZZ48__CAGainMapExclusionLayer_didChangeValueForKey__E5atoms)[lVar8]) {
      uVar5 = __ZN2CA11Transaction13ensure_compatEv();
      __ZN2CA5Layer17set_commit_neededEPNS_11TransactionEj
                (*(undefined8 *)(param_1 + 0x10),uVar5,0x10000);
      break;
    }
    lVar8 = lVar8 + 1;
    lVar9 = lVar9 + -1;
  } while (lVar9 != 0);
  puStack_30 = PTR_DAT_1e0824150;
  local_38 = param_1;
  uVar4 = func_0x000190108ea0(&local_38,0x1f4a1fcb0);
  uVar1 = (uint)param_3;
  if (*_DAT_1e01cbd68 == local_28) {
    return uVar4;
  }
  uVar5 = func_0x0001900f5ac0();
  pcStack_48 = __CAGainMapExclusionLayer__renderLayerDefinesProperty__;
  lVar8 = 0;
  lStack_58 = *_DAT_1e01cbd68;
  lVar9 = 3;
  do {
    plStack_50 = (long *)((long)register0x00000008 + -0x10);
    if (uVar1 == (ushort)(&__ZZ55__CAGainMapExclusionLayer__renderLayerDefinesProperty__E5atoms)
                         [lVar8]) {
      uVar4 = 1;
      goto LAB_18df59db0;
    }
    lVar8 = lVar8 + 1;
    lVar9 = lVar9 + -1;
  } while (lVar9 != 0);
  puStack_60 = PTR_DAT_1e0824150;
  uStack_68 = uVar5;
  uVar4 = func_0x000190108ea0(&uStack_68,0x1f495ec30);
LAB_18df59db0:
  if (*_DAT_1e01cbd68 == lStack_58) {
    return uVar4;
  }
  uVar5 = func_0x0001900f5ac0(uVar4);
  pcStack_78 = __CAGainMapExclusionLayer__copyRenderLayer_layerFlags_commitFlags__;
  lStack_a8 = *_DAT_1e01cbd68;
  puStack_b0 = PTR_DAT_1e0824150;
  uStack_b8 = uVar5;
  pplStack_80 = &plStack_50;
  uVar4 = func_0x000190108ea0(&uStack_b8,0x1f4950745);
  if ((uVar4 != 0) && ((*param_5 & 0x10000) != 0)) {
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
    auVar11 = func_0x0001900be3b0(uVar5);
    auVar12 = func_0x00019005ece0(auVar11._0_8_,auVar11._8_8_,&cfstringStruct_1e2d08860);
    if ((auVar12._0_8_ & 1) == 0) {
      iVar2 = func_0x00019005ece0(auVar11._0_8_,auVar12._8_8_,&cfstringStruct_1e2d08880);
      uVar7 = 2;
      if (iVar2 == 0) {
        uVar7 = 0;
      }
    }
    else {
      uVar7 = 1;
    }
    *(undefined1 *)(param_5 + 2) = uVar7;
    dVar10 = (double)func_0x0001900bd930(uVar5);
    *(float *)((long)param_5 + 0x14) = (float)dVar10;
    uVar3 = func_0x0001900be3a0(uVar5);
    *(undefined4 *)(param_5 + 3) = uVar3;
    __ZN2CA6Render5Layer12set_subclassEPNS0_13LayerSubclassE(uVar4,param_5);
    LOAcquire();
    iVar2 = (int)param_5[1];
    *(int *)(param_5 + 1) = iVar2 + -1;
    LORelease();
    if (iVar2 == 1) {
      (**(code **)(*param_5 + 0x10))(param_5);
    }
  }
  if (*_DAT_1e01cbd68 == lStack_a8) {
    return uVar4;
  }
  uVar5 = func_0x0001900f5ac0();
  if (param_5 != (long *)0x0) {
    LOAcquire();
    iVar2 = (int)param_5[1];
    *(int *)(param_5 + 1) = iVar2 + -1;
    LORelease();
    if (iVar2 == 1) {
      (**(code **)(*param_5 + 0x10))(param_5);
    }
  }
  lVar8 = func_0x0001900f44e0(uVar5);
  pcStack_c8 = __CAGainMapExclusionLayer_exclusionMode_;
  lStack_d8 = *_DAT_1e01cbd68;
  uStack_e0 = 0;
  uVar5 = 3;
  ppplStack_d0 = &pplStack_80;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar8 + 0x10),0xfa,3,&uStack_e0);
  if (*_DAT_1e01cbd68 == lStack_d8) {
    return uStack_e0;
  }
  lVar8 = func_0x0001900f5ac0(uStack_e0);
  pcStack_e8 = __CAGainMapExclusionLayer_setExclusionMode__;
  lStack_f8 = *_DAT_1e01cbd68;
  uStack_100 = uVar5;
  pppplStack_f0 = &ppplStack_d0;
  uVar4 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar8 + 0x10),0xfa,3,&uStack_100);
  if (*_DAT_1e01cbd68 == lStack_f8) {
    return uVar4;
  }
  lVar8 = func_0x0001900f5ac0();
  pcStack_108 = __CAGainMapExclusionLayer_bitmapSampleAlphaThreshold_;
  lStack_118 = *_DAT_1e01cbd68;
  uStack_120 = 0;
  pppplStack_110 = (long ****)&pppplStack_f0;
  uVar4 = __ZN2CA5Layer6getterEj12_CAValueTypePv
                    (*(undefined8 *)(lVar8 + 0x10),0x47,0x12,&uStack_120);
  if (*_DAT_1e01cbd68 == lStack_118) {
    return uVar4;
  }
  lVar8 = func_0x0001900f5ac0(uStack_120);
  pcStack_128 = __CAGainMapExclusionLayer_setBitmapSampleAlphaThreshold__;
  lStack_138 = *_DAT_1e01cbd68;
  uStack_140 = extraout_d0;
  pppppuStack_130 = &pppplStack_110;
  uVar4 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar8 + 0x10),0x47,0x12,&uStack_140);
  if (*_DAT_1e01cbd68 == lStack_138) {
    return uVar4;
  }
  lVar8 = func_0x0001900f5ac0();
  pcStack_148 = __CAGainMapExclusionLayer_exclusionBitmapSeed_;
  lStack_158 = *_DAT_1e01cbd68;
  uStack_15c = 0;
  uStack_17c = 0xc;
  pppppuStack_150 = &pppppuStack_130;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar8 + 0x10),0xf9,0xc,&uStack_15c);
  if (*_DAT_1e01cbd68 == lStack_158) {
    return (ulong)uStack_15c;
  }
  lVar8 = func_0x0001900f5ac0((ulong)uStack_15c);
  pcStack_168 = __CAGainMapExclusionLayer_setExclusionBitmapSeed__;
  lStack_178 = *_DAT_1e01cbd68;
  pppppuStack_170 = &pppppuStack_150;
  uVar4 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar8 + 0x10),0xf9,0xc,&uStack_17c);
  if (*_DAT_1e01cbd68 == lStack_178) {
    return uVar4;
  }
  piVar6 = (int *)func_0x0001900f5ac0();
  if (piVar6[2] != 0) {
    iVar2 = piVar6[3];
    if (iVar2 == 0x21787063) {
      return (ulong)(-2 < piVar6[1] && piVar6[1] != 0);
    }
    if (iVar2 == 0x706f7274) {
      return (ulong)(0 < piVar6[1]);
    }
    if ((iVar2 == 0x6c636964) && (*piVar6 == 0)) {
      return (ulong)(piVar6[1] == -1);
    }
  }
  return 0;
}

