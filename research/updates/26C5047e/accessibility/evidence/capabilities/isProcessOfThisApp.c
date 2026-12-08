
bool _isProcessOfThisApp(undefined8 *param_1)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  undefined8 local_60;
  undefined8 uStack_58;
  undefined8 uStack_50;
  undefined8 uStack_48;
  undefined8 local_40;
  undefined8 uStack_38;
  undefined8 uStack_30;
  undefined8 uStack_28;
  
  uStack_38 = 0;
  local_40 = 0;
  uStack_28 = 0;
  uStack_30 = 0;
  uStack_58 = param_1[1];
  local_60 = *param_1;
  uStack_48 = param_1[3];
  uStack_50 = param_1[2];
  iVar2 = func_0x00019810dea0(&local_60,&local_40,0,0);
  if ((iVar2 == 0) && (iVar2 = _ourResponsiblePid(), 0 < iVar2)) {
    uStack_58 = uStack_38;
    local_60 = local_40;
    uStack_48 = uStack_28;
    uStack_50 = uStack_30;
    iVar3 = func_0x000198106680(&local_60);
    bVar1 = iVar3 == iVar2;
  }
  else {
    bVar1 = false;
  }
  return bVar1;
}

