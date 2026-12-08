
undefined8
__ZNK2CA6Render12GainMapLayer12get_propertyEmPKjmPdPS4_
          (long param_1,long param_2,int *param_3,long param_4,double *param_5,undefined8 *param_6)

{
  undefined8 uVar1;
  double dVar2;
  
  uVar1 = 0;
  if ((param_2 == 1) && (param_4 != 0)) {
    if (param_6 != (undefined8 *)0x0) {
      *param_6 = param_5;
    }
    if (*param_3 == 0x285) {
      dVar2 = (double)*(float *)(param_1 + 0x14);
    }
    else {
      if (*param_3 != 0xce) {
        return 0;
      }
      dVar2 = 1.0;
      if ((*(byte *)(param_1 + 0xd) & 1) == 0) {
        dVar2 = 0.0;
      }
    }
    *param_5 = dVar2;
    uVar1 = 1;
  }
  return uVar1;
}

