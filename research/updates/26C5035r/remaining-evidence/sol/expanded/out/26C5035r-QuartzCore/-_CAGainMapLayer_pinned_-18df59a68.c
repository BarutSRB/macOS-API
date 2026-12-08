
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapLayer_pinned_(long param_1)

{
  long lVar1;
  ulong uVar2;
  undefined1 uStack_39;
  long lStack_38;
  long lStack_30;
  code *pcStack_28;
  byte local_19;
  undefined8 local_18;
  
  local_18 = *_DAT_1e01cbd68;
  local_19 = 0;
  uStack_39 = 6;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(param_1 + 0x10),0x24f,6,&local_19);
  if (*_DAT_1e01cbd68 == local_18) {
    return (ulong)local_19;
  }
  lVar1 = func_0x0001900f5ac0((ulong)local_19);
  pcStack_28 = __CAGainMapLayer_setPinned__;
  lStack_38 = *_DAT_1e01cbd68;
  lStack_30 = (long)register0x00000008 + -0x10;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x24f,6,&uStack_39);
  if (*_DAT_1e01cbd68 == lStack_38) {
    return uVar2;
  }
  func_0x0001900f5ac0();
  return 1;
}

