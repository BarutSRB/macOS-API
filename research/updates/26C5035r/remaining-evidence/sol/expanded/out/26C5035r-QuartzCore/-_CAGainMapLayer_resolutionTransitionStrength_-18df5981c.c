
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapLayer_resolutionTransitionStrength_(long param_1)

{
  ulong uVar1;
  long lVar2;
  undefined4 extraout_s0;
  undefined1 uStack_f9;
  long lStack_f8;
  undefined8 ****ppppuStack_f0;
  code *pcStack_e8;
  byte bStack_d9;
  long lStack_d8;
  undefined8 ****ppppuStack_d0;
  code *pcStack_c8;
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
  undefined4 uStack_3c;
  long lStack_38;
  long *plStack_30;
  code *pcStack_28;
  undefined4 local_1c;
  long local_18;
  
  local_18 = *_DAT_1e01cbd68;
  local_1c = 0;
  uVar1 = __ZN2CA5Layer6getterEj12_CAValueTypePv
                    (*(undefined8 *)(param_1 + 0x10),0x285,0x11,&local_1c);
  if (*_DAT_1e01cbd68 == local_18) {
    return uVar1;
  }
  lVar2 = func_0x0001900f5ac0(local_1c);
  pcStack_28 = __CAGainMapLayer_setResolutionTransitionStrength__;
  lStack_38 = *_DAT_1e01cbd68;
  uStack_3c = extraout_s0;
  plStack_30 = (long *)((long)register0x00000008 + -0x10);
  uVar1 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar2 + 0x10),0x285,0x11,&uStack_3c);
  if (*_DAT_1e01cbd68 == lStack_38) {
    return uVar1;
  }
  lVar2 = func_0x0001900f5ac0();
  pcStack_48 = __CAGainMapLayer_maskableByExclusionLayers_;
  lStack_58 = *_DAT_1e01cbd68;
  bStack_59 = 0;
  uStack_79 = 6;
  pplStack_50 = &plStack_30;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar2 + 0x10),0x21b,6,&bStack_59);
  if (*_DAT_1e01cbd68 == lStack_58) {
    return (ulong)bStack_59;
  }
  lVar2 = func_0x0001900f5ac0((ulong)bStack_59);
  pcStack_68 = __CAGainMapLayer_setMaskableByExclusionLayers__;
  lStack_78 = *_DAT_1e01cbd68;
  ppplStack_70 = &pplStack_50;
  uVar1 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar2 + 0x10),0x21b,6,&uStack_79);
  if (*_DAT_1e01cbd68 == lStack_78) {
    return uVar1;
  }
  lVar2 = func_0x0001900f5ac0();
  pcStack_88 = __CAGainMapLayer_intersectsContents_;
  lStack_98 = *_DAT_1e01cbd68;
  bStack_99 = 0;
  uStack_b9 = 6;
  ppplStack_90 = (long ***)&ppplStack_70;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar2 + 0x10),0x1e0,6,&bStack_99);
  if (*_DAT_1e01cbd68 == lStack_98) {
    return (ulong)bStack_99;
  }
  lVar2 = func_0x0001900f5ac0((ulong)bStack_99);
  pcStack_a8 = __CAGainMapLayer_setIntersectsContents__;
  lStack_b8 = *_DAT_1e01cbd68;
  ppppuStack_b0 = &ppplStack_90;
  uVar1 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar2 + 0x10),0x1e0,6,&uStack_b9);
  if (*_DAT_1e01cbd68 == lStack_b8) {
    return uVar1;
  }
  lVar2 = func_0x0001900f5ac0();
  pcStack_c8 = __CAGainMapLayer_pinned_;
  lStack_d8 = *_DAT_1e01cbd68;
  bStack_d9 = 0;
  uStack_f9 = 6;
  ppppuStack_d0 = &ppppuStack_b0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar2 + 0x10),0x24f,6,&bStack_d9);
  if (*_DAT_1e01cbd68 == lStack_d8) {
    return (ulong)bStack_d9;
  }
  lVar2 = func_0x0001900f5ac0((ulong)bStack_d9);
  pcStack_e8 = __CAGainMapLayer_setPinned__;
  lStack_f8 = *_DAT_1e01cbd68;
  ppppuStack_f0 = &ppppuStack_d0;
  uVar1 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar2 + 0x10),0x24f,6,&uStack_f9);
  if (*_DAT_1e01cbd68 == lStack_f8) {
    return uVar1;
  }
  func_0x0001900f5ac0();
  return 1;
}

