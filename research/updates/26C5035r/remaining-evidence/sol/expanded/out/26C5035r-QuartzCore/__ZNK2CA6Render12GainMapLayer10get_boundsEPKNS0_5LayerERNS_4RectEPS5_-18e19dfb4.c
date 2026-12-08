
void __ZNK2CA6Render12GainMapLayer10get_boundsEPKNS0_5LayerERNS_4RectEPS5_
               (long *param_1,long param_2,double *param_3,undefined8 *param_4)

{
  int iVar1;
  double dVar2;
  double dVar3;
  double dVar4;
  undefined1 auVar5 [16];
  
  iVar1 = (**(code **)(*param_1 + 0xd0))();
  if (iVar1 != 0) {
    dVar2 = *(double *)(param_2 + 0x48);
    dVar4 = *(double *)(param_2 + 0x60);
    dVar3 = *(double *)(param_2 + 0x58);
    param_3[1] = *(double *)(param_2 + 0x50);
    *param_3 = dVar2;
    param_3[3] = dVar4;
    param_3[2] = dVar3;
    dVar4 = param_3[2];
    dVar3 = param_3[3];
    dVar2 = dVar4;
    if (dVar4 <= dVar3) {
      dVar2 = dVar3;
    }
    if (dVar2 < 1.7976931348623157e+308) {
      dVar2 = dVar4;
      if (dVar3 <= dVar4) {
        dVar2 = dVar3;
      }
      if (0.0 < dVar2) {
        auVar5 = NEON_fmov(0xc000000000000000,8);
        param_3[1] = param_3[1] + auVar5._8_8_;
        *param_3 = *param_3 + auVar5._0_8_;
        param_3[2] = dVar4 + 4.0;
        param_3[3] = dVar3 + 4.0;
        if ((dVar4 + 4.0 <= 0.0) || (dVar3 + 4.0 <= 0.0)) {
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
  }
  return;
}

