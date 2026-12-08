
undefined8 f011(undefined8 param_1,code *param_2)

{
  long lVar1;
  
  lVar1 = (*param_2)(0);
  (**(code **)(*(long *)(lVar1 + -8) + 8))(param_1,lVar1);
  return param_1;
}

