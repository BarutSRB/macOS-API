
undefined8
__ZNK2CA6Render21GainMapExclusionLayer10get_boundsEPKNS0_5LayerERNS_4RectEPS5_
          (undefined8 param_1,long param_2,double *param_3,undefined8 *param_4)

{
  double dVar1;
  double dVar2;
  double dVar3;
  undefined1 auVar4 [16];
  
  dVar1 = *(double *)(param_2 + 0x48);
  dVar3 = *(double *)(param_2 + 0x60);
  dVar2 = *(double *)(param_2 + 0x58);
  param_3[1] = *(double *)(param_2 + 0x50);
  *param_3 = dVar1;
  param_3[3] = dVar3;
  param_3[2] = dVar2;
  dVar3 = param_3[2];
  dVar2 = param_3[3];
  dVar1 = dVar3;
  if (dVar3 <= dVar2) {
    dVar1 = dVar2;
  }
  if (dVar1 < 1.7976931348623157e+308) {
    dVar1 = dVar3;
    if (dVar2 <= dVar3) {
      dVar1 = dVar2;
    }
    if (0.0 < dVar1) {
      auVar4 = NEON_fmov(0xc000000000000000,8);
      param_3[1] = param_3[1] + auVar4._8_8_;
      *param_3 = *param_3 + auVar4._0_8_;
      param_3[2] = dVar3 + 4.0;
      param_3[3] = dVar2 + 4.0;
      if ((dVar3 + 4.0 <= 0.0) || (dVar2 + 4.0 <= 0.0)) {
        param_3[2] = 0.0;
        param_3[3] = 0.0;
      }
    }
  }
  if (param_4 != (undefined8 *)0x0) {
    param_4[1] = 0;
    *param_4 = 0;
    param_4[3] = 0;
    param_4[2] = 0;
  }
  return 1;
}

