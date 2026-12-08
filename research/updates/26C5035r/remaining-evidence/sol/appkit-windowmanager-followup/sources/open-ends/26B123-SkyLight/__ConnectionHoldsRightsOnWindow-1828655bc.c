
undefined8
__ConnectionHoldsRightsOnWindow
          (undefined8 param_1,uint param_2,undefined8 param_3,undefined8 param_4)

{
  undefined8 uVar1;
  uint uVar2;
  
  if ((param_2 & 0x30007) == 0 || (param_2 & 0xfffcfff8) != 0) {
    param_4 = 0;
  }
  else {
    uVar2 = 1;
    do {
      if (((uVar2 & param_2) != 0) &&
         (uVar1 = __ConnectionHoldsSingleRightOnWindow(param_1,uVar2,param_3,0),
         (int)param_4 != (int)uVar1)) {
        return uVar1;
      }
      uVar2 = uVar2 << 1;
    } while (uVar2 != 0);
  }
  return param_4;
}

