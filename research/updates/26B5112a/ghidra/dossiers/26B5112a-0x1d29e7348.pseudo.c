
uint FUN_1d29e7348(char *param_1,char *param_2)

{
  undefined8 uVar1;
  double dVar2;
  double dVar3;
  
  if (*param_1 != *param_2 || param_1[1] != param_2[1]) {
    return 0;
  }
  dVar2 = *(double *)(param_2 + 0x10);
  dVar3 = *(double *)(param_1 + 0x10);
  uVar1 = *(undefined8 *)(param_1 + 8);
  FUN_1d29cbc0c(uVar1,*(undefined8 *)(param_2 + 8));
  return (uint)uVar1 & (uint)(dVar3 == dVar2);
}

