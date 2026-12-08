
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong __CAGainMapLayer_CA_automaticallyNotifiesObservers__
                (undefined8 param_1,undefined8 param_2,long param_3)

{
  long lVar1;
  ulong uVar2;
  undefined8 uVar3;
  undefined4 extraout_s0;
  undefined1 uStack_1b9;
  long lStack_1b8;
  undefined8 ****ppppuStack_1b0;
  code *pcStack_1a8;
  byte bStack_199;
  long lStack_198;
  undefined8 ****ppppuStack_190;
  code *pcStack_188;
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
  undefined4 uStack_fc;
  long lStack_f8;
  undefined8 ****ppppuStack_f0;
  code *pcStack_e8;
  undefined4 uStack_dc;
  long lStack_d8;
  undefined8 ****ppppuStack_d0;
  code *pcStack_c8;
  undefined1 uStack_b9;
  long lStack_b8;
  long ***ppplStack_b0;
  code *pcStack_a8;
  byte bStack_99;
  long lStack_98;
  long ***ppplStack_90;
  code *pcStack_88;
  undefined8 uStack_80;
  long lStack_78;
  long **pplStack_70;
  code *pcStack_68;
  ulong uStack_60;
  long lStack_58;
  long *plStack_50;
  code *pcStack_48;
  undefined8 local_38;
  undefined *puStack_30;
  long local_28;
  
  local_28 = *_DAT_1e01cbd68;
  lVar1 = func_0x000190108eb0(DAT_1e0827e98);
  if (param_3 == lVar1) {
    uVar2 = 0;
  }
  else {
    puStack_30 = PTR_DAT_1e0824138;
    local_38 = param_1;
    uVar2 = func_0x000190108ea0(&local_38,0x1f50571c7,param_3);
  }
  if (*_DAT_1e01cbd68 == local_28) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0(uVar2);
  pcStack_48 = __CAGainMapLayer_renderMode_;
  lStack_58 = *_DAT_1e01cbd68;
  uStack_60 = 0;
  uVar3 = 3;
  plStack_50 = (long *)((long)register0x00000008 + -0x10);
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar1 + 0x10),0x27e,3,&uStack_60);
  if (*_DAT_1e01cbd68 == lStack_58) {
    return uStack_60;
  }
  lVar1 = func_0x0001900f5ac0(uStack_60);
  pcStack_68 = __CAGainMapLayer_setRenderMode__;
  lStack_78 = *_DAT_1e01cbd68;
  uStack_80 = uVar3;
  pplStack_70 = &plStack_50;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x27e,3,&uStack_80);
  if (*_DAT_1e01cbd68 == lStack_78) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_88 = __CAGainMapLayer_disableResolutionTransition_;
  lStack_98 = *_DAT_1e01cbd68;
  bStack_99 = 0;
  uStack_b9 = 6;
  ppplStack_90 = &pplStack_70;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar1 + 0x10),0xce,6,&bStack_99);
  if (*_DAT_1e01cbd68 == lStack_98) {
    return (ulong)bStack_99;
  }
  lVar1 = func_0x0001900f5ac0((ulong)bStack_99);
  pcStack_a8 = __CAGainMapLayer_setDisableResolutionTransition__;
  lStack_b8 = *_DAT_1e01cbd68;
  ppplStack_b0 = (long ***)&ppplStack_90;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0xce,6,&uStack_b9);
  if (*_DAT_1e01cbd68 == lStack_b8) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_c8 = __CAGainMapLayer_resolutionTransitionStrength_;
  lStack_d8 = *_DAT_1e01cbd68;
  uStack_dc = 0;
  ppppuStack_d0 = &ppplStack_b0;
  uVar2 = __ZN2CA5Layer6getterEj12_CAValueTypePv
                    (*(undefined8 *)(lVar1 + 0x10),0x285,0x11,&uStack_dc);
  if (*_DAT_1e01cbd68 == lStack_d8) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0(uStack_dc);
  pcStack_e8 = __CAGainMapLayer_setResolutionTransitionStrength__;
  lStack_f8 = *_DAT_1e01cbd68;
  uStack_fc = extraout_s0;
  ppppuStack_f0 = &ppppuStack_d0;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv
                    (*(undefined8 *)(lVar1 + 0x10),0x285,0x11,&uStack_fc);
  if (*_DAT_1e01cbd68 == lStack_f8) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_108 = __CAGainMapLayer_maskableByExclusionLayers_;
  lStack_118 = *_DAT_1e01cbd68;
  bStack_119 = 0;
  uStack_139 = 6;
  ppppuStack_110 = &ppppuStack_f0;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar1 + 0x10),0x21b,6,&bStack_119);
  if (*_DAT_1e01cbd68 == lStack_118) {
    return (ulong)bStack_119;
  }
  lVar1 = func_0x0001900f5ac0((ulong)bStack_119);
  pcStack_128 = __CAGainMapLayer_setMaskableByExclusionLayers__;
  lStack_138 = *_DAT_1e01cbd68;
  ppppuStack_130 = &ppppuStack_110;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x21b,6,&uStack_139)
  ;
  if (*_DAT_1e01cbd68 == lStack_138) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_148 = __CAGainMapLayer_intersectsContents_;
  lStack_158 = *_DAT_1e01cbd68;
  bStack_159 = 0;
  uStack_179 = 6;
  ppppuStack_150 = &ppppuStack_130;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar1 + 0x10),0x1e0,6,&bStack_159);
  if (*_DAT_1e01cbd68 == lStack_158) {
    return (ulong)bStack_159;
  }
  lVar1 = func_0x0001900f5ac0((ulong)bStack_159);
  pcStack_168 = __CAGainMapLayer_setIntersectsContents__;
  lStack_178 = *_DAT_1e01cbd68;
  ppppuStack_170 = &ppppuStack_150;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x1e0,6,&uStack_179)
  ;
  if (*_DAT_1e01cbd68 == lStack_178) {
    return uVar2;
  }
  lVar1 = func_0x0001900f5ac0();
  pcStack_188 = __CAGainMapLayer_pinned_;
  lStack_198 = *_DAT_1e01cbd68;
  bStack_199 = 0;
  uStack_1b9 = 6;
  ppppuStack_190 = &ppppuStack_170;
  __ZN2CA5Layer6getterEj12_CAValueTypePv(*(undefined8 *)(lVar1 + 0x10),0x24f,6,&bStack_199);
  if (*_DAT_1e01cbd68 == lStack_198) {
    return (ulong)bStack_199;
  }
  lVar1 = func_0x0001900f5ac0((ulong)bStack_199);
  pcStack_1a8 = __CAGainMapLayer_setPinned__;
  lStack_1b8 = *_DAT_1e01cbd68;
  ppppuStack_1b0 = &ppppuStack_190;
  uVar2 = __ZN2CA5Layer6setterEj12_CAValueTypePKv(*(undefined8 *)(lVar1 + 0x10),0x24f,6,&uStack_1b9)
  ;
  if (*_DAT_1e01cbd68 == lStack_1b8) {
    return uVar2;
  }
  func_0x0001900f5ac0();
  return 1;
}

