
void __s13WindowManager24ShowDesktopSystemGestureV13configuration13updateHandler_1d3105950
               (undefined8 *param_1,undefined2 *param_2,undefined8 param_3,undefined8 param_4)

{
  undefined1 uVar1;
  undefined8 uVar2;
  
  uVar1 = *(undefined1 *)(param_2 + 0xc);
  *(undefined2 *)(param_1 + 2) = *param_2;
  uVar2 = *(undefined8 *)(param_2 + 4);
  param_1[4] = *(undefined8 *)(param_2 + 8);
  param_1[3] = uVar2;
  *(undefined1 *)(param_1 + 5) = uVar1;
  *param_1 = param_3;
  param_1[1] = param_4;
  return;
}

