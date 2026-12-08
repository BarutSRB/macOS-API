
uint __ZNK2WS8Displays7Display26current_mode_has_centerhudEv(long *param_1)

{
  uint uVar1;
  ulong uVar2;
  
  uVar2 = func_0x00018807eea0(param_1[0x3a],param_1[0x3b],param_1[0x3c],param_1[0x3d]);
  if ((uVar2 & 1) == 0) {
    uVar1 = (**(code **)(*param_1 + 0x160))(param_1);
    uVar1 = uVar1 ^ 1;
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}

