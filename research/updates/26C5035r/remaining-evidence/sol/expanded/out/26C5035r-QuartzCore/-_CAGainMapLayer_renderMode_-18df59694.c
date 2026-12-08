
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapLayer_renderMode_(long param_1)

{
  long lVar1;
  ulong uVar2;
  undefined8 uVar3;
  undefined4 extraout_s0;
  undefined1 uStack_179;
  long lStack_178;
  undefined8 ****ppppuStack_170;
  code *pcStack_168;
  byte bStack_159;
  long lStack_158;
  undefined8 ****ppppuStack_150;
  code *pcStack_148;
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
  undefined4 uStack_bc;
  long lStack_b8;
  undefined8 ****ppppuStack_b0;
  code *pcStack_a8;
  undefined4 uStack_9c;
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
  undefined8 uStack_40;
  long lStack_38;
  long *plStack_30;
  code *pcStack_28;
  ulong local_20;
  long local_18;
  
  local_18 = *_DAT_1e01cbd68;
  local_20 = 0;
  uVar3 = 3;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(param_1 + 0x10),0x27e,3,&local_20);
  if (*_DAT_1e01cbd68 == local_18) {
    return local_20;
  }
  lVar1 = func_0x0001900f5ac0(local_20);
  pcStack_28 = __CAGainMapLayer_setRenderMode__;
  lStack_38 = *_DAT_1e01cbd68;
  uStack_40 = uVar3;
  plStack_30 = (long *)((long)register0x00000008 + -0x10);
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x27e,3,&uStack_40);
  if (*_DAT_1e01cbd68 == lStack_38) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_48 = __CAGainMapLayer_disableResolutionTransition_;
  lStack_58 = *_DAT_1e01cbd68;
  bStack_59 = 0;
  uStack_79 = 6;
  pplStack_50 = &plStack_30;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar1 + 0x10),0xce,6,&bStack_59);
  if (*_DAT_1e01cbd68 == lStack_58) {
    return (ulong)bStack_59;
  }
  lVar1 = func_0x0001900f5ac0((ulong)bStack_59);
  pcStack_68 = __CAGainMapLayer_setDisableResolutionTransition__;
  lStack_78 = *_DAT_1e01cbd68;
  ppplStack_70 = &pplStack_50;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0xce,6,&uStack_79);
  if (*_DAT_1e01cbd68 == lStack_78) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_88 = __CAGainMapLayer_resolutionTransitionStrength_;
  lStack_98 = *_DAT_1e01cbd68;
  uStack_9c = 0;
  ppplStack_90 = (long ***)&ppplStack_70;
  uVar2 = __ZN2CA5Layer6getterEj12_CAValueTypePv
                    (*(undefined8 *)(lVar1 + 0x10),0x285,0x11,&uStack_9c);
  if (*_DAT_1e01cbd68 == lStack_98) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0(uStack_9c);
  pcStack_a8 = __CAGainMapLayer_setResolutionTransitionStrength__;
  lStack_b8 = *_DAT_1e01cbd68;
  uStack_bc = extraout_s0;
  ppppuStack_b0 = &ppplStack_90;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar1 + 0x10),0x285,0x11,&uStack_bc);
  if (*_DAT_1e01cbd68 == lStack_b8) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_c8 = __CAGainMapLayer_maskableByExclusionLayers_;
  lStack_d8 = *_DAT_1e01cbd68;
  bStack_d9 = 0;
  uStack_f9 = 6;
  ppppuStack_d0 = &ppppuStack_b0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar1 + 0x10),0x21b,6,&bStack_d9);
  if (*_DAT_1e01cbd68 == lStack_d8) {
    return (ulong)bStack_d9;
  }
  lVar1 = func_0x0001900f5ac0((ulong)bStack_d9);
  pcStack_e8 = __CAGainMapLayer_setMaskableByExclusionLayers__;
  lStack_f8 = *_DAT_1e01cbd68;
  ppppuStack_f0 = &ppppuStack_d0;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x21b,6,&uStack_f9);
  if (*_DAT_1e01cbd68 == lStack_f8) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_108 = __CAGainMapLayer_intersectsContents_;
  lStack_118 = *_DAT_1e01cbd68;
  bStack_119 = 0;
  uStack_139 = 6;
  ppppuStack_110 = &ppppuStack_f0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar1 + 0x10),0x1e0,6,&bStack_119);
  if (*_DAT_1e01cbd68 == lStack_118) {
    return (ulong)bStack_119;
  }
  lVar1 = func_0x0001900f5ac0((ulong)bStack_119);
  pcStack_128 = __CAGainMapLayer_setIntersectsContents__;
  lStack_138 = *_DAT_1e01cbd68;
  ppppuStack_130 = &ppppuStack_110;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x1e0,6,&uStack_139)
  ;
  if (*_DAT_1e01cbd68 == lStack_138) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_148 = __CAGainMapLayer_pinned_;
  lStack_158 = *_DAT_1e01cbd68;
  bStack_159 = 0;
  uStack_179 = 6;
  ppppuStack_150 = &ppppuStack_130;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar1 + 0x10),0x24f,6,&bStack_159);
  if (*_DAT_1e01cbd68 == lStack_158) {
    return (ulong)bStack_159;
  }
  lVar1 = func_0x0001900f5ac0((ulong)bStack_159);
  pcStack_168 = __CAGainMapLayer_setPinned__;
  lStack_178 = *_DAT_1e01cbd68;
  ppppuStack_170 = &ppppuStack_150;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x24f,6,&uStack_179)
  ;
  if (*_DAT_1e01cbd68 == lStack_178) {
    return uVar2;
  }
  func_0x0001900f5ac0();
  return 1;
}

