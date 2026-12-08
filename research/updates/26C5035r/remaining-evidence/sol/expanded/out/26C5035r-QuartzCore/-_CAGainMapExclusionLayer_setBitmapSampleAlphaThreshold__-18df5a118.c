
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapExclusionLayer_setBitmapSampleAlphaThreshold__(long param_1,long param_2)

{
  int iVar1;
  ulong uVar2;
  long lVar3;
  int *piVar4;
  undefined4 uStack_5c;
  long lStack_58;
  long **pplStack_50;
  code *pcStack_48;
  uint uStack_3c;
  long lStack_38;
  long *plStack_30;
  code *pcStack_28;
  long local_20;
  long local_18;
  
  local_18 = *_DAT_1e01cbd68;
  local_20 = param_1;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(param_2 + 0x10),0x47,0x12,&local_20);
  if (*_DAT_1e01cbd68 == local_18) {
    return uVar2;
  }
  lVar3 = func_0x0001900f5ac0();
  pcStack_28 = __CAGainMapExclusionLayer_exclusionBitmapSeed_;
  lStack_38 = *_DAT_1e01cbd68;
  uStack_3c = 0;
  uStack_5c = 0xc;
  plStack_30 = (long *)((long)register0x00000008 + -0x10);
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar3 + 0x10),0xf9,0xc,&uStack_3c);
  if (*_DAT_1e01cbd68 == lStack_38) {
    return (ulong)uStack_3c;
  }
  lVar3 = func_0x0001900f5ac0((ulong)uStack_3c);
  pcStack_48 = __CAGainMapExclusionLayer_setExclusionBitmapSeed__;
  lStack_58 = *_DAT_1e01cbd68;
  pplStack_50 = &plStack_30;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar3 + 0x10),0xf9,0xc,&uStack_5c)
  ;
  if (*_DAT_1e01cbd68 == lStack_58) {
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

