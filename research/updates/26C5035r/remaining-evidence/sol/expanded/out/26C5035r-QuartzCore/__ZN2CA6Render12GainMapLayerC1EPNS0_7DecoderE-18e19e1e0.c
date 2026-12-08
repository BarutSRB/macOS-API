
long __ZN2CA6Render12GainMapLayerC1EPNS0_7DecoderE(long param_1,undefined8 param_2)

{
  uint uVar1;
  undefined4 uVar2;
  undefined8 *puVar3;
  
  puVar3 = (undefined8 *)__ZN2CA6Render6ObjectC2EPNS0_7DecoderEj();
  *(undefined1 *)((long)puVar3 + 0xc) = 0x14;
  DAT_1ed9f3358 = DAT_1ed9f3358 + 1;
  *puVar3 = &DAT_1e2cf96c8;
  uVar1 = __ZN2CA6Render7Decoder11decode_int8Ev(param_2);
  if (3 < uVar1) {
    __ZN2CA6Render7Decoder15set_fatal_errorEPKcz(param_2,"%s - enum %u out of range of %u");
    uVar1 = 0;
  }
  *(char *)(param_1 + 0x10) = (char)uVar1;
  uVar2 = __ZN2CA6Render7Decoder12decode_int32Ev(param_2);
  *(undefined4 *)(param_1 + 0x14) = uVar2;
  __ZN2CA6Render7Decoder19decode_sanity_checkEPKci
            (param_2,
             "/AppleInternal/Library/BuildRoots/4~Cbz6ugDvnhG4v5d8xqcWzW7JMSuBxDnEu4P4iQg/Library/Caches/com.apple.xbs/TemporaryDirectory.qvpqec/Sources/QuartzCore/LayerKit/render/render-gain-map-layer.cpp"
             ,0xc2);
  return param_1;
}

