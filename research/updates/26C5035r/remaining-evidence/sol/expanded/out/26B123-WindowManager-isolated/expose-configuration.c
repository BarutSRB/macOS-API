
void expose_configuration
               (undefined1 *param_1,undefined8 param_2,undefined1 *param_3,undefined8 param_4,
               undefined1 param_5,undefined8 param_6,undefined8 param_7,undefined1 param_8)

{
  *param_1 = *param_3;
  *(undefined8 *)(param_1 + 8) = param_4;
  param_1[0x10] = param_5;
  *(undefined8 *)(param_1 + 0x18) = param_6;
  *(undefined8 *)(param_1 + 0x20) = param_7;
  param_1[0x28] = param_8;
  return;
}

