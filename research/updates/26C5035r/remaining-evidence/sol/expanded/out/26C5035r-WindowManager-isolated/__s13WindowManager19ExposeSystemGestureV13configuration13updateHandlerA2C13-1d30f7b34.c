
void __s13WindowManager19ExposeSystemGestureV13configuration13updateHandlerA2C13_1d30f7b34
               (undefined8 *param_1,undefined2 *param_2,undefined8 param_3,undefined8 param_4)

{
  undefined1 uVar1;
  undefined1 uVar2;
  undefined8 uVar3;
  
  uVar3 = *(undefined8 *)(param_2 + 4);
  uVar1 = *(undefined1 *)(param_2 + 8);
  uVar2 = *(undefined1 *)(param_2 + 0x14);
  *(undefined2 *)(param_1 + 2) = *param_2;
  param_1[3] = uVar3;
  *(undefined1 *)(param_1 + 4) = uVar1;
  uVar3 = *(undefined8 *)(param_2 + 0xc);
  param_1[6] = *(undefined8 *)(param_2 + 0x10);
  param_1[5] = uVar3;
  *(undefined1 *)(param_1 + 7) = uVar2;
  *param_1 = param_3;
  param_1[1] = param_4;
  return;
}

