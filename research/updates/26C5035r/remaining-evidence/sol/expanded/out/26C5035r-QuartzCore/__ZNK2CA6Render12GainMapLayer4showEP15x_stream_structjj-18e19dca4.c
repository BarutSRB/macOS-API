
void __ZNK2CA6Render12GainMapLayer4showEP15x_stream_structjj
               (long param_1,undefined8 param_2,undefined8 param_3,uint param_4)

{
  uint uVar1;
  code *pcVar2;
  ulong unaff_x30;
  
  if ((param_4 & 1) != 0) {
    _x_stream_printf(param_2,"gain-map-layer");
    if (*(byte *)(param_1 + 0x10) < 4) {
      _x_stream_printf(param_2," %s");
    }
    _x_stream_printf(param_2," %s");
    return;
  }
  _x_stream_printf(param_2,"(gain-map-layer");
  if (*(byte *)(param_1 + 0x10) < 4) {
    _x_stream_printf(param_2,"\n%*s");
    _x_stream_printf(param_2,"(mode %s)");
  }
  if ((*(byte *)(param_1 + 0xd) & 1) != 0) {
    _x_stream_printf(param_2,"\n%*s");
    _x_stream_printf(param_2,"(disableResolutionTransition true)");
  }
  if (*(float *)(param_1 + 0x14) < 1.0) {
    _x_stream_printf(param_2,"\n%*s");
    _x_stream_printf(param_2,"(resolutionTransitionStrength %g)");
  }
  uVar1 = *(uint *)(param_1 + 0xc);
  if ((uVar1 >> 9 & 1) != 0) {
    _x_stream_printf(param_2,"\n%*s");
    _x_stream_printf(param_2,"(maskableByExclusionLayers true)");
    uVar1 = *(uint *)(param_1 + 0xc);
  }
  if ((uVar1 >> 10 & 1) != 0) {
    _x_stream_printf(param_2,"\n%*s");
    _x_stream_printf(param_2,"(intersectsContents true)");
    uVar1 = *(uint *)(param_1 + 0xc);
  }
  if ((uVar1 >> 0xb & 1) != 0) {
    _x_stream_printf(param_2,"\n%*s");
    _x_stream_printf(param_2,"(pinned true)");
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18e19de20);
    (*pcVar2)();
  }
  _x_stream_printf(param_2,")");
  return;
}

