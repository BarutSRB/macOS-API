
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapLayer_setDisableResolutionTransition__
                (long param_1,undefined8 param_2,undefined1 param_3)

{
  ulong uVar1;
  long lVar2;
  undefined4 extraout_s0;
  undefined1 uStack_119;
  long lStack_118;
  undefined8 ****ppppuStack_110;
  code *pcStack_108;
  byte bStack_f9;
  long lStack_f8;
  undefined8 ****ppppuStack_f0;
  code *pcStack_e8;
  undefined1 uStack_d9;
  long lStack_d8;
  undefined8 ****ppppuStack_d0;
  code *pcStack_c8;
  byte bStack_b9;
  long lStack_b8;
  undefined8 ****ppppuStack_b0;
  code *pcStack_a8;
  undefined1 uStack_99;
  long lStack_98;
  long ***ppplStack_90;
  code *pcStack_88;
  byte bStack_79;
  long lStack_78;
  long ***ppplStack_70;
  code *pcStack_68;
  undefined4 uStack_5c;
  long lStack_58;
  long **pplStack_50;
  code *pcStack_48;
  undefined4 uStack_3c;
  long lStack_38;
  long *plStack_30;
  code *pcStack_28;
  undefined1 local_19;
  long local_18;
  
  local_18 = *_DAT_1e01cbd68;
  local_19 = param_3;
  uVar1 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(param_1 + 0x10),0xce,6,&local_19);
  if (*_DAT_1e01cbd68 == local_18) {
    return uVar1;
  }
  lVar2 = func_0x0001900f5ac0();
  pcStack_28 = __CAGainMapLayer_resolutionTransitionStrength_;
  lStack_38 = *_DAT_1e01cbd68;
  uStack_3c = 0;
  plStack_30 = (long *)((long)register0x00000008 + -0x10);
  uVar1 = __ZN2CA5Layer6getterEj12_CAValueTypePv
                    (*(undefined8 *)(lVar2 + 0x10),0x285,0x11,&uStack_3c);
  if (*_DAT_1e01cbd68 == lStack_38) {
    return uVar1;
  }
  lVar2 = func_0x0001900f5ac0(uStack_3c);
  pcStack_48 = __CAGainMapLayer_setResolutionTransitionStrength__;
  lStack_58 = *_DAT_1e01cbd68;
  uStack_5c = extraout_s0;
  pplStack_50 = &plStack_30;
  uVar1 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar2 + 0x10),0x285,0x11,&uStack_5c);
  if (*_DAT_1e01cbd68 == lStack_58) {
    return uVar1;
  }
  lVar2 = func_0x0001900f5ac0();
  pcStack_68 = __CAGainMapLayer_maskableByExclusionLayers_;
  lStack_78 = *_DAT_1e01cbd68;
  bStack_79 = 0;
  uStack_99 = 6;
  ppplStack_70 = &pplStack_50;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar2 + 0x10),0x21b,6,&bStack_79);
  if (*_DAT_1e01cbd68 == lStack_78) {
    return (ulong)bStack_79;
  }
  lVar2 = func_0x0001900f5ac0((ulong)bStack_79);
  pcStack_88 = __CAGainMapLayer_setMaskableByExclusionLayers__;
  lStack_98 = *_DAT_1e01cbd68;
  ppplStack_90 = (long ***)&ppplStack_70;
  uVar1 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar2 + 0x10),0x21b,6,&uStack_99);
  if (*_DAT_1e01cbd68 == lStack_98) {
    return uVar1;
  }
  lVar2 = func_0x0001900f5ac0();
  pcStack_a8 = __CAGainMapLayer_intersectsContents_;
  lStack_b8 = *_DAT_1e01cbd68;
  bStack_b9 = 0;
  uStack_d9 = 6;
  ppppuStack_b0 = &ppplStack_90;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar2 + 0x10),0x1e0,6,&bStack_b9);
  if (*_DAT_1e01cbd68 == lStack_b8) {
    return (ulong)bStack_b9;
  }
  lVar2 = func_0x0001900f5ac0((ulong)bStack_b9);
  pcStack_c8 = __CAGainMapLayer_setIntersectsContents__;
  lStack_d8 = *_DAT_1e01cbd68;
  ppppuStack_d0 = &ppppuStack_b0;
  uVar1 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar2 + 0x10),0x1e0,6,&uStack_d9);
  if (*_DAT_1e01cbd68 == lStack_d8) {
    return uVar1;
  }
  lVar2 = func_0x0001900f5ac0();
  pcStack_e8 = __CAGainMapLayer_pinned_;
  lStack_f8 = *_DAT_1e01cbd68;
  bStack_f9 = 0;
  uStack_119 = 6;
  ppppuStack_f0 = &ppppuStack_d0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar2 + 0x10),0x24f,6,&bStack_f9);
  if (*_DAT_1e01cbd68 == lStack_f8) {
    return (ulong)bStack_f9;
  }
  lVar2 = func_0x0001900f5ac0((ulong)bStack_f9);
  pcStack_108 = __CAGainMapLayer_setPinned__;
  lStack_118 = *_DAT_1e01cbd68;
  ppppuStack_110 = &ppppuStack_f0;
  uVar1 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar2 + 0x10),0x24f,6,&uStack_119)
  ;
  if (*_DAT_1e01cbd68 == lStack_118) {
    return uVar1;
  }
  func_0x0001900f5ac0();
  return 1;
}

