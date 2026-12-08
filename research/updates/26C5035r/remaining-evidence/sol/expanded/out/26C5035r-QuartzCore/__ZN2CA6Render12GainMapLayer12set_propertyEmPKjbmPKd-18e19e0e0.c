
void __ZN2CA6Render12GainMapLayer12set_propertyEmPKjbmPKd
               (long param_1,long param_2,int *param_3,undefined8 param_4,long param_5,
               double *param_6)

{
  uint uVar1;
  
  if ((param_2 == 1) && (param_5 != 0)) {
    if (*param_3 == 0x285) {
      *(float *)(param_1 + 0x14) = (float)*param_6;
    }
    else if (*param_3 == 0xce) {
      if (*param_6 <= 0.5) {
        uVar1 = *(uint *)(param_1 + 0xc) & 0xfffffeff;
      }
      else {
        uVar1 = *(uint *)(param_1 + 0xc) | 0x100;
      }
      *(uint *)(param_1 + 0xc) = uVar1;
      return;
    }
  }
  return;
}

