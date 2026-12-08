
void FUN_1d29e6fd0(undefined1 *param_1,undefined8 param_2,undefined1 *param_3,undefined1 *param_4,
                  undefined8 param_5)

{
  undefined1 uVar1;
  
  uVar1 = *param_4;
  *param_1 = *param_3;
  param_1[1] = uVar1;
  *(undefined8 *)(param_1 + 8) = param_5;
  *(undefined8 *)(param_1 + 0x10) = param_2;
  return;
}

