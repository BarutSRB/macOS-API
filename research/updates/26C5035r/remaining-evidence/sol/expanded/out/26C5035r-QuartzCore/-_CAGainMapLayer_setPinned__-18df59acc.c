
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 __CAGainMapLayer_setPinned__(long param_1,undefined8 param_2,undefined1 param_3)

{
  undefined8 uVar1;
  undefined1 local_19;
  long local_18;
  
  local_18 = *_DAT_1e01cbd68;
  local_19 = param_3;
  uVar1 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(param_1 + 0x10),0x24f,6,&local_19)
  ;
  if (*_DAT_1e01cbd68 == local_18) {
    return uVar1;
  }
  func_0x0001900f5ac0();
  return 1;
}

