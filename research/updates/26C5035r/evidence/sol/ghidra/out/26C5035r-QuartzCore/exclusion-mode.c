
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapExclusionLayer_setExclusionMode__(long param_1,undefined8 param_2,long param_3)

{
  int iVar1;
  ulong uVar2;
  long lVar3;
  int *piVar4;
  undefined8 extraout_d0;
  undefined4 uStack_9c;
  long lStack_98;
  long ****pppplStack_90;
  code *pcStack_88;
  uint uStack_7c;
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
  long local_20;
  long local_18;
  
  local_18 = *_DAT_1e01cbd68;
  local_20 = param_3;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(param_1 + 0x10),0xfa,3,&local_20);
  if (*_DAT_1e01cbd68 == local_18) {
    return uVar2;
  }
  lVar3 = func_0x0001900f5ac0();
  pcStack_28 = __CAGainMapExclusionLayer_bitmapSampleAlphaThreshold_;
  lStack_38 = *_DAT_1e01cbd68;
  uStack_40 = 0;
  plStack_30 = (long *)((long)register0x00000008 + -0x10);
  uVar2 = __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar3 + 0x10),0x47,0x12,&uStack_40)
  ;
  if (*_DAT_1e01cbd68 == lStack_38) {
    return uVar2;
  }
  lVar3 = func_0x0001900f5ac0(uStack_40);
  pcStack_48 = __CAGainMapExclusionLayer_setBitmapSampleAlphaThreshold__;
  lStack_58 = *_DAT_1e01cbd68;
  uStack_60 = extraout_d0;
  pplStack_50 = &plStack_30;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar3 + 0x10),0x47,0x12,&uStack_60);
  if (*_DAT_1e01cbd68 == lStack_58) {
    return uVar2;
  }
  lVar3 = func_0x0001900f5ac0();
  pcStack_68 = __CAGainMapExclusionLayer_exclusionBitmapSeed_;
  lStack_78 = *_DAT_1e01cbd68;
  uStack_7c = 0;
  uStack_9c = 0xc;
  ppplStack_70 = &pplStack_50;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar3 + 0x10),0xf9,0xc,&uStack_7c);
  if (*_DAT_1e01cbd68 == lStack_78) {
    return (ulong)uStack_7c;
  }
  lVar3 = func_0x0001900f5ac0((ulong)uStack_7c);
  pcStack_88 = __CAGainMapExclusionLayer_setExclusionBitmapSeed__;
  lStack_98 = *_DAT_1e01cbd68;
  pppplStack_90 = &ppplStack_70;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar3 + 0x10),0xf9,0xc,&uStack_9c)
  ;
  if (*_DAT_1e01cbd68 == lStack_98) {
    return uVar2;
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

