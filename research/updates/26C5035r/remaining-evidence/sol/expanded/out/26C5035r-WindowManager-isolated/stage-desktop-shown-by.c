
void stage_desktop_shown_by(undefined1 *param_1,ulong *param_2)

{
  undefined1 uVar1;
  
  uVar1 = 8;
  if ((*param_2 & 0xff) == 2 || (*param_2 & 1) != 0) {
    uVar1 = 1;
  }
  *param_1 = uVar1;
  return;
}

