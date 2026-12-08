
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapExclusionLayer_setExclusionBitmapSeed__
                (long param_1,undefined8 param_2,undefined4 param_3)

{
  int iVar1;
  ulong uVar2;
  int *piVar3;
  undefined4 local_1c;
  long local_18;
  
  local_18 = *_DAT_1e01cbd68;
  local_1c = param_3;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(param_1 + 0x10),0xf9,0xc,&local_1c);
  if (*_DAT_1e01cbd68 == local_18) {
    return uVar2;
  }
  piVar3 = (int *)func_0x0001900f5ac0();
  if (piVar3[2] != 0) {
    iVar1 = piVar3[3];
    if (iVar1 == 0x21787063) {
      return (ulong)(-2 < piVar3[1] && piVar3[1] != 0);
    }
    if (iVar1 == 0x706f7274) {
      return (ulong)(0 < piVar3[1]);
    }
    if ((iVar1 == 0x6c636964) && (*piVar3 == 0)) {
      return (ulong)(piVar3[1] == -1);
    }
  }
  return 0;
}

