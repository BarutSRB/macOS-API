
void ___WMWindowConstraints_initWithMinSize_maxSize_preferredSize__
               (undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
               undefined8 param_5,undefined8 param_6,undefined8 param_7)

{
  long lVar1;
  undefined8 local_50;
  undefined *puStack_48;
  
  puStack_48 = PTR_DAT_1e088bd30;
  local_50 = param_7;
  lVar1 = func_0x00019010ce60(&local_50,0x1f520dd20);
  if (lVar1 != 0) {
    *(undefined8 *)(lVar1 + 8) = param_1;
    *(undefined8 *)(lVar1 + 0x10) = param_2;
    *(undefined8 *)(lVar1 + 0x18) = param_3;
    *(undefined8 *)(lVar1 + 0x20) = param_4;
    *(undefined8 *)(lVar1 + 0x28) = param_5;
    *(undefined8 *)(lVar1 + 0x30) = param_6;
  }
  return;
}

