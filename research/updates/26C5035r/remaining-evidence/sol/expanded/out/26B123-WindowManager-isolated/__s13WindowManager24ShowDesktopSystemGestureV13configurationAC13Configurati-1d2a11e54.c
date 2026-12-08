
void __s13WindowManager24ShowDesktopSystemGestureV13configurationAC13Configurati_1d2a11e54
               (undefined1 *param_1)

{
  undefined1 uVar1;
  long unaff_x20;
  undefined8 uVar2;
  
  uVar1 = *(undefined1 *)(unaff_x20 + 0x28);
  *param_1 = *(undefined1 *)(unaff_x20 + 0x10);
  uVar2 = *(undefined8 *)(unaff_x20 + 0x18);
  *(undefined8 *)(param_1 + 0x10) = *(undefined8 *)(unaff_x20 + 0x20);
  *(undefined8 *)(param_1 + 8) = uVar2;
  param_1[0x18] = uVar1;
  return;
}

