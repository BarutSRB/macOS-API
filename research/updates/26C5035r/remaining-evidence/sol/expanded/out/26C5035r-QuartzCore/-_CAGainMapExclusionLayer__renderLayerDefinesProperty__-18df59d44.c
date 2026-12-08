
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapExclusionLayer__renderLayerDefinesProperty__
                (undefined8 param_1,undefined8 param_2,uint param_3,undefined8 param_4,long *param_5
                )

{
  int iVar1;
  undefined4 uVar2;
  ulong uVar3;
  undefined8 uVar4;
  int *piVar5;
  undefined1 uVar6;
  long lVar7;
  long lVar8;
  double dVar9;
  undefined8 extraout_d0;
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  undefined4 uStack_13c;
  long lStack_138;
  undefined8 *****pppppuStack_130;
  code *pcStack_128;
  uint uStack_11c;
  long lStack_118;
  undefined8 *****pppppuStack_110;
  code *pcStack_108;
  undefined8 uStack_100;
  long lStack_f8;
  long ****pppplStack_f0;
  code *pcStack_e8;
  undefined8 uStack_e0;
  long lStack_d8;
  long ****pppplStack_d0;
  code *pcStack_c8;
  undefined8 uStack_c0;
  long lStack_b8;
  long ***ppplStack_b0;
  code *pcStack_a8;
  ulong uStack_a0;
  long lStack_98;
  long **pplStack_90;
  code *pcStack_88;
  undefined8 uStack_78;
  undefined *puStack_70;
  long lStack_68;
  long *plStack_40;
  code *pcStack_38;
  undefined8 local_28;
  undefined *puStack_20;
  long local_18;
  
  lVar7 = 0;
  local_18 = *_DAT_1e01cbd68;
  lVar8 = 3;
  do {
    if (param_3 ==
        (ushort)(&__ZZ55__CAGainMapExclusionLayer__renderLayerDefinesProperty__E5atoms)[lVar7]) {
      uVar3 = 1;
      goto LAB_18df59db0;
    }
    lVar7 = lVar7 + 1;
    lVar8 = lVar8 + -1;
  } while (lVar8 != 0);
  puStack_20 = PTR_DAT_1e0824150;
  local_28 = param_1;
  uVar3 = func_0x000190108ea0(&local_28,0x1f495ec30);
LAB_18df59db0:
  if (*_DAT_1e01cbd68 == local_18) {
    return uVar3;
  }
  uVar4 = func_0x0001900f5ac0(uVar3);
  pcStack_38 = __CAGainMapExclusionLayer__copyRenderLayer_layerFlags_commitFlags__;
  lStack_68 = *_DAT_1e01cbd68;
  puStack_70 = PTR_DAT_1e0824150;
  uStack_78 = uVar4;
  plStack_40 = (long *)((long)register0x00000008 + -0x10);
  uVar3 = func_0x000190108ea0(&uStack_78,0x1f4950745);
  if ((uVar3 != 0) && ((*param_5 & 0x10000) != 0)) {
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
    auVar10 = func_0x0001900be3b0(uVar4);
    auVar11 = func_0x00019005ece0(auVar10._0_8_,auVar10._8_8_,&cfstringStruct_1e2d08860);
    if ((auVar11._0_8_ & 1) == 0) {
      iVar1 = func_0x00019005ece0(auVar10._0_8_,auVar11._8_8_,&cfstringStruct_1e2d08880);
      uVar6 = 2;
      if (iVar1 == 0) {
        uVar6 = 0;
      }
    }
    else {
      uVar6 = 1;
    }
    *(undefined1 *)(param_5 + 2) = uVar6;
    dVar9 = (double)func_0x0001900bd930(uVar4);
    *(float *)((long)param_5 + 0x14) = (float)dVar9;
    uVar2 = func_0x0001900be3a0(uVar4);
    *(undefined4 *)(param_5 + 3) = uVar2;
    __ZN2CA6Render5Layer12set_subclassEPNS0_13LayerSubclassE(uVar3,param_5);
    LOAcquire();
    iVar1 = (int)param_5[1];
    *(int *)(param_5 + 1) = iVar1 + -1;
    LORelease();
    if (iVar1 == 1) {
      (**(code **)(*param_5 + 0x10))(param_5);
    }
  }
  if (*_DAT_1e01cbd68 == lStack_68) {
    return uVar3;
  }
  uVar4 = func_0x0001900f5ac0();
  if (param_5 != (long *)0x0) {
    LOAcquire();
    iVar1 = (int)param_5[1];
    *(int *)(param_5 + 1) = iVar1 + -1;
    LORelease();
    if (iVar1 == 1) {
      (**(code **)(*param_5 + 0x10))(param_5);
    }
  }
  lVar7 = func_0x0001900f44e0(uVar4);
  pcStack_88 = __CAGainMapExclusionLayer_exclusionMode_;
  lStack_98 = *_DAT_1e01cbd68;
  uStack_a0 = 0;
  uVar4 = 3;
  pplStack_90 = &plStack_40;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar7 + 0x10),0xfa,3,&uStack_a0);
  if (*_DAT_1e01cbd68 == lStack_98) {
    return uStack_a0;
  }
  lVar7 = func_0x0001900f5ac0(uStack_a0);
  pcStack_a8 = __CAGainMapExclusionLayer_setExclusionMode__;
  lStack_b8 = *_DAT_1e01cbd68;
  uStack_c0 = uVar4;
  ppplStack_b0 = &pplStack_90;
  uVar3 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar7 + 0x10),0xfa,3,&uStack_c0);
  if (*_DAT_1e01cbd68 == lStack_b8) {
    return uVar3;
  }
  lVar7 = func_0x0001900f5ac0();
  pcStack_c8 = __CAGainMapExclusionLayer_bitmapSampleAlphaThreshold_;
  lStack_d8 = *_DAT_1e01cbd68;
  uStack_e0 = 0;
  pppplStack_d0 = &ppplStack_b0;
  uVar3 = __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar7 + 0x10),0x47,0x12,&uStack_e0)
  ;
  if (*_DAT_1e01cbd68 == lStack_d8) {
    return uVar3;
  }
  lVar7 = func_0x0001900f5ac0(uStack_e0);
  pcStack_e8 = __CAGainMapExclusionLayer_setBitmapSampleAlphaThreshold__;
  lStack_f8 = *_DAT_1e01cbd68;
  uStack_100 = extraout_d0;
  pppplStack_f0 = (long ****)&pppplStack_d0;
  uVar3 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar7 + 0x10),0x47,0x12,&uStack_100);
  if (*_DAT_1e01cbd68 == lStack_f8) {
    return uVar3;
  }
  lVar7 = func_0x0001900f5ac0();
  pcStack_108 = __CAGainMapExclusionLayer_exclusionBitmapSeed_;
  lStack_118 = *_DAT_1e01cbd68;
  uStack_11c = 0;
  uStack_13c = 0xc;
  pppppuStack_110 = &pppplStack_f0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar7 + 0x10),0xf9,0xc,&uStack_11c);
  if (*_DAT_1e01cbd68 == lStack_118) {
    return (ulong)uStack_11c;
  }
  lVar7 = func_0x0001900f5ac0((ulong)uStack_11c);
  pcStack_128 = __CAGainMapExclusionLayer_setExclusionBitmapSeed__;
  lStack_138 = *_DAT_1e01cbd68;
  pppppuStack_130 = &pppppuStack_110;
  uVar3 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar7 + 0x10),0xf9,0xc,&uStack_13c);
  if (*_DAT_1e01cbd68 == lStack_138) {
    return uVar3;
  }
  piVar5 = (int *)func_0x0001900f5ac0();
  if (piVar5[2] != 0) {
    iVar1 = piVar5[3];
    if (iVar1 == 0x21787063) {
      return (ulong)(-2 < piVar5[1] && piVar5[1] != 0);
    }
    if (iVar1 == 0x706f7274) {
      return (ulong)(0 < piVar5[1]);
    }
    if ((iVar1 == 0x6c636964) && (*piVar5 == 0)) {
      return (ulong)(piVar5[1] == -1);
    }
  }
  return 0;
}

