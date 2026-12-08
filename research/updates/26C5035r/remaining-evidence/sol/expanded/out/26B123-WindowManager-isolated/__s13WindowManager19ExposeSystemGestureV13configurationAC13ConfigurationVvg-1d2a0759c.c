
void __s13WindowManager19ExposeSystemGestureV13configurationAC13ConfigurationVvg_1d2a0759c
               (undefined1 *param_1)

{
  undefined1 uVar1;
  undefined1 uVar2;
  undefined8 uVar3;
  long unaff_x20;
  
  uVar3 = *(undefined8 *)(unaff_x20 + 0x18);
  uVar1 = *(undefined1 *)(unaff_x20 + 0x20);
  uVar2 = *(undefined1 *)(unaff_x20 + 0x38);
  *param_1 = *(undefined1 *)(unaff_x20 + 0x10);
  *(undefined8 *)(param_1 + 8) = uVar3;
  param_1[0x10] = uVar1;
  uVar3 = *(undefined8 *)(unaff_x20 + 0x28);
  *(undefined8 *)(param_1 + 0x20) = *(undefined8 *)(unaff_x20 + 0x30);
  *(undefined8 *)(param_1 + 0x18) = uVar3;
  param_1[0x28] = uVar2;
  return;
}

