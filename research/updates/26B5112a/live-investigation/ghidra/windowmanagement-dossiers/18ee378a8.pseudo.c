
void ___WMWindowConstraints_initWithMinSize_maxSize_preferredSize__
               (undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
               undefined8 param_5,undefined8 param_6,undefined8 param_7)

{
  undefined8 *puVar1;
  undefined8 local_50;
  undefined1 *puStack_48;
  
  puVar1 = &local_50;
  puStack_48 = &DAT_1000006ebc0fd8;
  local_50 = param_7;
  func_0x00019010ce50(&local_50,0x1f520c230);
  if (puVar1 != (undefined8 *)0x0) {
    *(undefined8 *)((long)puVar1 + 8) = param_1;
    *(undefined8 *)((long)puVar1 + 0x10) = param_2;
    *(undefined8 *)((long)puVar1 + 0x18) = param_3;
    *(undefined8 *)((long)puVar1 + 0x20) = param_4;
    *(undefined8 *)((long)puVar1 + 0x28) = param_5;
    *(undefined8 *)((long)puVar1 + 0x30) = param_6;
  }
  return;
}

