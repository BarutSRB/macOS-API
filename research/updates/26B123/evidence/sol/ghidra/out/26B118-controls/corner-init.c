
void ___WMCornerRadii_initWithMinXMinY_maxXMinY_minXMaxY_maxXMaxY__
               (undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
               undefined8 param_5)

{
  long lVar1;
  undefined8 local_40;
  undefined *puStack_38;
  
  puStack_38 = PTR_DAT_1e0883e68;
  local_40 = param_5;
  lVar1 = func_0x00019010ce60(&local_40,0x1f5225d20);
  if (lVar1 != 0) {
    *(undefined8 *)(lVar1 + 8) = param_1;
    *(undefined8 *)(lVar1 + 0x10) = param_2;
    *(undefined8 *)(lVar1 + 0x18) = param_3;
    *(undefined8 *)(lVar1 + 0x20) = param_4;
  }
  return;
}

