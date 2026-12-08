
ulong _AXShouldCheckPerTargetAccess(ulong param_1,long param_2)

{
  int iVar1;
  
  if ((int)param_1 != 0) {
    iVar1 = (**(code **)(param_2 + 0x10))(param_2);
    param_1 = (ulong)(iVar1 == 0);
  }
  return param_1;
}

