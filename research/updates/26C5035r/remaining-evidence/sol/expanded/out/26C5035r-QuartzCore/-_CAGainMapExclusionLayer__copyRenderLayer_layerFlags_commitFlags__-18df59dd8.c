
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapExclusionLayer__copyRenderLayer_layerFlags_commitFlags__(undefined8 param_1)

{
  int iVar1;
  undefined4 uVar2;
  ulong uVar3;
  undefined8 uVar4;
  long lVar5;
  int *piVar6;
  long *in_x4;
  undefined1 uVar7;
  double dVar8;
  undefined8 extraout_d0;
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined4 uStack_10c;
  long lStack_108;
  undefined8 *****pppppuStack_100;
  code *pcStack_f8;
  uint uStack_ec;
  long lStack_e8;
  long ****pppplStack_e0;
  code *pcStack_d8;
  undefined8 uStack_d0;
  long lStack_c8;
  long ****pppplStack_c0;
  code *pcStack_b8;
  undefined8 uStack_b0;
  long lStack_a8;
  long ***ppplStack_a0;
  code *pcStack_98;
  undefined8 uStack_90;
  long lStack_88;
  long **pplStack_80;
  code *pcStack_78;
  ulong uStack_70;
  long lStack_68;
  long *plStack_60;
  code *pcStack_58;
  undefined8 local_48;
  undefined *puStack_40;
  long local_38;
  
  local_38 = *_DAT_1e01cbd68;
  puStack_40 = PTR_DAT_1e0824150;
  local_48 = param_1;
  uVar3 = func_0x000190108ea0(&local_48,0x1f4950745);
  if ((uVar3 != 0) && ((*in_x4 & 0x10000) != 0)) {
    if (__ZZ17x_malloc_get_zoneE4once != -1) {
      func_0x00019010b900(&__ZZ17x_malloc_get_zoneE4once,0,__ZL16malloc_zone_initv);
    }
    in_x4 = (long *)func_0x00019011ab10(__ZL11malloc_zone,1,0x20,&DAT_deec3011);
    if (in_x4 != (long *)0x0) {
      in_x4[2] = 0;
      in_x4[3] = 0;
      *(undefined4 *)(in_x4 + 1) = 1;
      *(undefined4 *)((long)in_x4 + 0xc) = 0x15;
      DAT_1ed9f335c = DAT_1ed9f335c + 1;
      *in_x4 = (long)&DAT_1e2cf97d8;
    }
    auVar9 = func_0x0001900be3b0(param_1);
    auVar10 = func_0x00019005ece0(auVar9._0_8_,auVar9._8_8_,&cfstringStruct_1e2d08860);
    if ((auVar10._0_8_ & 1) == 0) {
      iVar1 = func_0x00019005ece0(auVar9._0_8_,auVar10._8_8_,&cfstringStruct_1e2d08880);
      uVar7 = 2;
      if (iVar1 == 0) {
        uVar7 = 0;
      }
    }
    else {
      uVar7 = 1;
    }
    *(undefined1 *)(in_x4 + 2) = uVar7;
    dVar8 = (double)func_0x0001900bd930(param_1);
    *(float *)((long)in_x4 + 0x14) = (float)dVar8;
    uVar2 = func_0x0001900be3a0(param_1);
    *(undefined4 *)(in_x4 + 3) = uVar2;
    __ZN2CA6Render5Layer12set_subclassEPNS0_13LayerSubclassE(uVar3,in_x4);
    LOAcquire();
    iVar1 = (int)in_x4[1];
    *(int *)(in_x4 + 1) = iVar1 + -1;
    LORelease();
    if (iVar1 == 1) {
      (**(code **)(*in_x4 + 0x10))(in_x4);
    }
  }
  if (*_DAT_1e01cbd68 == local_38) {
    return uVar3;
  }
  uVar4 = func_0x0001900f5ac0();
  if (in_x4 != (long *)0x0) {
    LOAcquire();
    iVar1 = (int)in_x4[1];
    *(int *)(in_x4 + 1) = iVar1 + -1;
    LORelease();
    if (iVar1 == 1) {
      (**(code **)(*in_x4 + 0x10))(in_x4);
    }
  }
  lVar5 = func_0x0001900f44e0(uVar4);
  pcStack_58 = __CAGainMapExclusionLayer_exclusionMode_;
  lStack_68 = *_DAT_1e01cbd68;
  uStack_70 = 0;
  uVar4 = 3;
  plStack_60 = (long *)((long)register0x00000008 + -0x10);
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar5 + 0x10),0xfa,3,&uStack_70);
  if (*_DAT_1e01cbd68 == lStack_68) {
    return uStack_70;
  }
  lVar5 = func_0x0001900f5ac0(uStack_70);
  pcStack_78 = __CAGainMapExclusionLayer_setExclusionMode__;
  lStack_88 = *_DAT_1e01cbd68;
  uStack_90 = uVar4;
  pplStack_80 = &plStack_60;
  uVar3 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar5 + 0x10),0xfa,3,&uStack_90);
  if (*_DAT_1e01cbd68 == lStack_88) {
    return uVar3;
  }
  lVar5 = func_0x0001900f5ac0();
  pcStack_98 = __CAGainMapExclusionLayer_bitmapSampleAlphaThreshold_;
  lStack_a8 = *_DAT_1e01cbd68;
  uStack_b0 = 0;
  ppplStack_a0 = &pplStack_80;
  uVar3 = __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar5 + 0x10),0x47,0x12,&uStack_b0)
  ;
  if (*_DAT_1e01cbd68 == lStack_a8) {
    return uVar3;
  }
  lVar5 = func_0x0001900f5ac0(uStack_b0);
  pcStack_b8 = __CAGainMapExclusionLayer_setBitmapSampleAlphaThreshold__;
  lStack_c8 = *_DAT_1e01cbd68;
  uStack_d0 = extraout_d0;
  pppplStack_c0 = &ppplStack_a0;
  uVar3 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar5 + 0x10),0x47,0x12,&uStack_d0);
  if (*_DAT_1e01cbd68 == lStack_c8) {
    return uVar3;
  }
  lVar5 = func_0x0001900f5ac0();
  pcStack_d8 = __CAGainMapExclusionLayer_exclusionBitmapSeed_;
  lStack_e8 = *_DAT_1e01cbd68;
  uStack_ec = 0;
  uStack_10c = 0xc;
  pppplStack_e0 = (long ****)&pppplStack_c0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar5 + 0x10),0xf9,0xc,&uStack_ec);
  if (*_DAT_1e01cbd68 == lStack_e8) {
    return (ulong)uStack_ec;
  }
  lVar5 = func_0x0001900f5ac0((ulong)uStack_ec);
  pcStack_f8 = __CAGainMapExclusionLayer_setExclusionBitmapSeed__;
  lStack_108 = *_DAT_1e01cbd68;
  pppppuStack_100 = &pppplStack_e0;
  uVar3 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar5 + 0x10),0xf9,0xc,&uStack_10c);
  if (*_DAT_1e01cbd68 == lStack_108) {
    return uVar3;
  }
  piVar6 = (int *)func_0x0001900f5ac0();
  if (piVar6[2] != 0) {
    iVar1 = piVar6[3];
    if (iVar1 == 0x21787063) {
      return (ulong)(-2 < piVar6[1] && piVar6[1] != 0);
    }
    if (iVar1 == 0x706f7274) {
      return (ulong)(0 < piVar6[1]);
    }
    if ((iVar1 == 0x6c636964) && (*piVar6 == 0)) {
      return (ulong)(piVar6[1] == -1);
    }
  }
  return 0;
}

