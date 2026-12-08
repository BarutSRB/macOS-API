
void desktop_configuration
               (undefined1 *param_1,undefined8 param_2,undefined1 *param_3,undefined8 param_4,
               undefined8 param_5,undefined1 param_6)

{
  *param_1 = *param_3;
  *(undefined8 *)(param_1 + 8) = param_4;
  *(undefined8 *)(param_1 + 0x10) = param_5;
  param_1[0x18] = param_6;
  return;
}

