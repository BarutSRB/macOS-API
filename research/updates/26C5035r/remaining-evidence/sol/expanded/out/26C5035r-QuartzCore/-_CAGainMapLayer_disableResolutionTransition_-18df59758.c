
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapLayer_disableResolutionTransition_(long param_1)

{
  long lVar1;
  ulong uVar2;
  undefined4 extraout_s0;
  undefined1 uStack_139;
  long lStack_138;
  undefined8 ****ppppuStack_130;
  code *pcStack_128;
  byte bStack_119;
  long lStack_118;
  undefined8 ****ppppuStack_110;
  code *pcStack_108;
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
  undefined4 uStack_7c;
  long lStack_78;
  long ***ppplStack_70;
  code *pcStack_68;
  undefined4 uStack_5c;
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
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(param_1 + 0x10),0xce,6,&local_19);
  if (*_DAT_1e01cbd68 == local_18) {
    return (ulong)local_19;
  }
  lVar1 = func_0x0001900f5ac0((ulong)local_19);
  pcStack_28 = __CAGainMapLayer_setDisableResolutionTransition__;
  lStack_38 = *_DAT_1e01cbd68;
  plStack_30 = (long *)((long)register0x00000008 + -0x10);
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0xce,6,&uStack_39);
  if (*_DAT_1e01cbd68 == lStack_38) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_48 = __CAGainMapLayer_resolutionTransitionStrength_;
  lStack_58 = *_DAT_1e01cbd68;
  uStack_5c = 0;
  pplStack_50 = &plStack_30;
  uVar2 = __ZN2CA5Layer6getterEj12_CAValueTypePv
                    (*(undefined8 *)(lVar1 + 0x10),0x285,0x11,&uStack_5c);
  if (*_DAT_1e01cbd68 == lStack_58) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0(uStack_5c);
  pcStack_68 = __CAGainMapLayer_setResolutionTransitionStrength__;
  lStack_78 = *_DAT_1e01cbd68;
  uStack_7c = extraout_s0;
  ppplStack_70 = &pplStack_50;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar1 + 0x10),0x285,0x11,&uStack_7c);
  if (*_DAT_1e01cbd68 == lStack_78) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_88 = __CAGainMapLayer_maskableByExclusionLayers_;
  lStack_98 = *_DAT_1e01cbd68;
  bStack_99 = 0;
  uStack_b9 = 6;
  ppplStack_90 = (long ***)&ppplStack_70;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar1 + 0x10),0x21b,6,&bStack_99);
  if (*_DAT_1e01cbd68 == lStack_98) {
    return (ulong)bStack_99;
  }
  lVar1 = func_0x0001900f5ac0((ulong)bStack_99);
  pcStack_a8 = __CAGainMapLayer_setMaskableByExclusionLayers__;
  lStack_b8 = *_DAT_1e01cbd68;
  ppppuStack_b0 = &ppplStack_90;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x21b,6,&uStack_b9);
  if (*_DAT_1e01cbd68 == lStack_b8) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_c8 = __CAGainMapLayer_intersectsContents_;
  lStack_d8 = *_DAT_1e01cbd68;
  bStack_d9 = 0;
  uStack_f9 = 6;
  ppppuStack_d0 = &ppppuStack_b0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar1 + 0x10),0x1e0,6,&bStack_d9);
  if (*_DAT_1e01cbd68 == lStack_d8) {
    return (ulong)bStack_d9;
  }
  lVar1 = func_0x0001900f5ac0((ulong)bStack_d9);
  pcStack_e8 = __CAGainMapLayer_setIntersectsContents__;
  lStack_f8 = *_DAT_1e01cbd68;
  ppppuStack_f0 = &ppppuStack_d0;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x1e0,6,&uStack_f9);
  if (*_DAT_1e01cbd68 == lStack_f8) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_108 = __CAGainMapLayer_pinned_;
  lStack_118 = *_DAT_1e01cbd68;
  bStack_119 = 0;
  uStack_139 = 6;
  ppppuStack_110 = &ppppuStack_f0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar1 + 0x10),0x24f,6,&bStack_119);
  if (*_DAT_1e01cbd68 == lStack_118) {
    return (ulong)bStack_119;
  }
  lVar1 = func_0x0001900f5ac0((ulong)bStack_119);
  pcStack_128 = __CAGainMapLayer_setPinned__;
  lStack_138 = *_DAT_1e01cbd68;
  ppppuStack_130 = &ppppuStack_110;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x24f,6,&uStack_139)
  ;
  if (*_DAT_1e01cbd68 == lStack_138) {
    return uVar2;
  }
  func_0x0001900f5ac0();
  return 1;
}

