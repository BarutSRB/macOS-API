
void __ZNK2CA6Render21GainMapExclusionLayer4showEP15x_stream_structjj
               (long param_1,undefined8 param_2,undefined8 param_3,uint param_4)

{
  code *pcVar1;
  ulong unaff_x30;
  
  if ((param_4 & 1) != 0) {
    _x_stream_printf(param_2,"gain-map-exclusion-layer");
    if (*(byte *)(param_1 + 0x10) < 3) {
      _x_stream_printf(param_2," %s");
    }
    return;
  }
  _x_stream_printf(param_2,"(gain-map-exclusion-layer");
  if (*(byte *)(param_1 + 0x10) < 3) {
    _x_stream_printf(param_2,"\n%*s");
    _x_stream_printf(param_2,"(mode %s)");
  }
  _x_stream_printf(param_2,"\n%*s");
  _x_stream_printf(param_2,"(alphaThreshold %g)");
  _x_stream_printf(param_2,"\n%*s");
  _x_stream_printf(param_2,"(exclusionBitmapSeed %u)");
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18e19e4a4);
    (*pcVar1)();
  }
  _x_stream_printf(param_2,")");
  return;
}

