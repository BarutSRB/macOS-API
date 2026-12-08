
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapExclusionLayer_exclusionBitmapSeed_(long param_1)

{
  int iVar1;
  long lVar2;
  ulong uVar3;
  int *piVar4;
  undefined4 uStack_3c;
  long lStack_38;
  long lStack_30;
  code *pcStack_28;
  uint local_1c;
  undefined8 local_18;
  
  local_18 = *_DAT_1e01cbd68;
  local_1c = 0;
  uStack_3c = 0xc;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(param_1 + 0x10),0xf9,0xc,&local_1c);
  if (*_DAT_1e01cbd68 == local_18) {
    return (ulong)local_1c;
  }
  lVar2 = func_0x0001900f5ac0((ulong)local_1c);
  pcStack_28 = __CAGainMapExclusionLayer_setExclusionBitmapSeed__;
  lStack_38 = *_DAT_1e01cbd68;
  lStack_30 = (long)register0x00000008 + -0x10;
  uVar3 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar2 + 0x10),0xf9,0xc,&uStack_3c)
  ;
  if (*_DAT_1e01cbd68 == lStack_38) {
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

