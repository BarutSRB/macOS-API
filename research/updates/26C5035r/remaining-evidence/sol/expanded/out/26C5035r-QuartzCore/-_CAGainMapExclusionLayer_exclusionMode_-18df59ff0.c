
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapExclusionLayer_exclusionMode_(long param_1)

{
  int iVar1;
  long lVar2;
  ulong uVar3;
  int *piVar4;
  undefined8 uVar5;
  undefined8 extraout_d0;
  undefined4 uStack_bc;
  long lStack_b8;
  long ****pppplStack_b0;
  code *pcStack_a8;
  uint uStack_9c;
  long lStack_98;
  long ****pppplStack_90;
  code *pcStack_88;
  undefined8 uStack_80;
  long lStack_78;
  long ***ppplStack_70;
  code *pcStack_68;
  undefined8 uStack_60;
  long lStack_58;
  long **pplStack_50;
  code *pcStack_48;
  undefined8 uStack_40;
  long lStack_38;
  long *plStack_30;
  code *pcStack_28;
  ulong local_20;
  long local_18;
  
  local_18 = *_DAT_1e01cbd68;
  local_20 = 0;
  uVar5 = 3;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(param_1 + 0x10),0xfa,3,&local_20);
  if (*_DAT_1e01cbd68 == local_18) {
    return local_20;
  }
  lVar2 = func_0x0001900f5ac0(local_20);
  pcStack_28 = __CAGainMapExclusionLayer_setExclusionMode__;
  lStack_38 = *_DAT_1e01cbd68;
  uStack_40 = uVar5;
  plStack_30 = (long *)((long)register0x00000008 + -0x10);
  uVar3 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar2 + 0x10),0xfa,3,&uStack_40);
  if (*_DAT_1e01cbd68 == lStack_38) {
    return uVar3;
  }
  lVar2 = func_0x0001900f5ac0();
  pcStack_48 = __CAGainMapExclusionLayer_bitmapSampleAlphaThreshold_;
  lStack_58 = *_DAT_1e01cbd68;
  uStack_60 = 0;
  pplStack_50 = &plStack_30;
  uVar3 = __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar2 + 0x10),0x47,0x12,&uStack_60)
  ;
  if (*_DAT_1e01cbd68 == lStack_58) {
    return uVar3;
  }
  lVar2 = func_0x0001900f5ac0(uStack_60);
  pcStack_68 = __CAGainMapExclusionLayer_setBitmapSampleAlphaThreshold__;
  lStack_78 = *_DAT_1e01cbd68;
  uStack_80 = extraout_d0;
  ppplStack_70 = &pplStack_50;
  uVar3 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar2 + 0x10),0x47,0x12,&uStack_80);
  if (*_DAT_1e01cbd68 == lStack_78) {
    return uVar3;
  }
  lVar2 = func_0x0001900f5ac0();
  pcStack_88 = __CAGainMapExclusionLayer_exclusionBitmapSeed_;
  lStack_98 = *_DAT_1e01cbd68;
  uStack_9c = 0;
  uStack_bc = 0xc;
  pppplStack_90 = &ppplStack_70;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar2 + 0x10),0xf9,0xc,&uStack_9c);
  if (*_DAT_1e01cbd68 == lStack_98) {
    return (ulong)uStack_9c;
  }
  lVar2 = func_0x0001900f5ac0((ulong)uStack_9c);
  pcStack_a8 = __CAGainMapExclusionLayer_setExclusionBitmapSeed__;
  lStack_b8 = *_DAT_1e01cbd68;
  pppplStack_b0 = (long ****)&pppplStack_90;
  uVar3 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar2 + 0x10),0xf9,0xc,&uStack_bc)
  ;
  if (*_DAT_1e01cbd68 == lStack_b8) {
    return uVar3;
  }
  piVar4 = (int *)func_0x0001900f5ac0();
  if (piVar4[2] != 0) {
    iVar1 = piVar4[3];
    if (iVar1 == 0x21787063) {
      return (ulong)(-2 < piVar4[1] && piVar4[1] != 0);
    }
    if (iVar1 == 0x706f7274) {
      return (ulong)(0 < piVar4[1]);
    }
    if ((iVar1 == 0x6c636964) && (*piVar4 == 0)) {
      return (ulong)(piVar4[1] == -1);
    }
  }
  return 0;
}

