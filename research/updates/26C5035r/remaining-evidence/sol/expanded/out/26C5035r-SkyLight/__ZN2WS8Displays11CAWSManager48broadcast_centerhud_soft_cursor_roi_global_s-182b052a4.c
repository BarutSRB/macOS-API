
void __ZN2WS8Displays11CAWSManager48broadcast_centerhud_soft_cursor_roi_global_spaceE6CGRect
               (undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
               long *param_5)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  
  puVar2 = (undefined8 *)(**(code **)(*param_5 + 0x58))();
  puVar1 = (undefined8 *)puVar2[1];
  for (puVar2 = (undefined8 *)*puVar2; puVar2 != puVar1; puVar2 = puVar2 + 2) {
    (**(code **)(*(long *)*puVar2 + 0x668))(param_1,param_2,param_3,param_4);
  }
  return;
}

