
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapLayer_maskableByExclusionLayers_(long param_1)

{
  long lVar1;
  ulong uVar2;
  undefined1 uStack_b9;
  long lStack_b8;
  undefined8 ****ppppuStack_b0;
  code *pcStack_a8;
  byte bStack_99;
  long lStack_98;
  long ***ppplStack_90;
  code *pcStack_88;
  undefined1 uStack_79;
  long lStack_78;
  long ***ppplStack_70;
  code *pcStack_68;
  byte bStack_59;
  long lStack_58;
  long **pplStack_50;
  code *pcStack_48;
  undefined1 uStack_39;
  long lStack_38;
  long *plStack_30;
  code *pcStack_28;
  byte local_19;
  long local_18;
  
  local_18 = *_DAT_1e01cbd68;
  local_19 = 0;
  uStack_39 = 6;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(param_1 + 0x10),0x21b,6,&local_19);
  if (*_DAT_1e01cbd68 == local_18) {
    return (ulong)local_19;
  }
  lVar1 = func_0x0001900f5ac0((ulong)local_19);
  pcStack_28 = __CAGainMapLayer_setMaskableByExclusionLayers__;
  lStack_38 = *_DAT_1e01cbd68;
  plStack_30 = (long *)((long)register0x00000008 + -0x10);
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x21b,6,&uStack_39);
  if (*_DAT_1e01cbd68 == lStack_38) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_48 = __CAGainMapLayer_intersectsContents_;
  lStack_58 = *_DAT_1e01cbd68;
  bStack_59 = 0;
  uStack_79 = 6;
  pplStack_50 = &plStack_30;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar1 + 0x10),0x1e0,6,&bStack_59);
  if (*_DAT_1e01cbd68 == lStack_58) {
    return (ulong)bStack_59;
  }
  lVar1 = func_0x0001900f5ac0((ulong)bStack_59);
  pcStack_68 = __CAGainMapLayer_setIntersectsContents__;
  lStack_78 = *_DAT_1e01cbd68;
  ppplStack_70 = &pplStack_50;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x1e0,6,&uStack_79);
  if (*_DAT_1e01cbd68 == lStack_78) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_88 = __CAGainMapLayer_pinned_;
  lStack_98 = *_DAT_1e01cbd68;
  bStack_99 = 0;
  uStack_b9 = 6;
  ppplStack_90 = (long ***)&ppplStack_70;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar1 + 0x10),0x24f,6,&bStack_99);
  if (*_DAT_1e01cbd68 == lStack_98) {
    return (ulong)bStack_99;
  }
  lVar1 = func_0x0001900f5ac0((ulong)bStack_99);
  pcStack_a8 = __CAGainMapLayer_setPinned__;
  lStack_b8 = *_DAT_1e01cbd68;
  ppppuStack_b0 = &ppplStack_90;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x24f,6,&uStack_b9);
  if (*_DAT_1e01cbd68 == lStack_b8) {
    return uVar2;
  }
  func_0x0001900f5ac0();
  return 1;
}

