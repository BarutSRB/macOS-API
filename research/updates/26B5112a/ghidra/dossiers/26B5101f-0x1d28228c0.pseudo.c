
undefined4 FUN_1d28228c0(char *param_1,char *param_2)

{
  undefined4 uVar1;
  double dVar2;
  double dVar3;
  
  if (*param_1 != *param_2 || param_1[1] != param_2[1]) {
    return 0;
  }
  dVar2 = *(double *)(param_2 + 0x28);
  dVar3 = *(double *)(param_1 + 0x28);
  func_0x0001d810e910(*(undefined8 *)(param_1 + 8),*(undefined8 *)(param_1 + 0x10),
                      *(undefined8 *)(param_1 + 0x18),*(undefined8 *)(param_1 + 0x20),
                      *(undefined8 *)(param_2 + 8),*(undefined8 *)(param_2 + 0x10),
                      *(undefined8 *)(param_2 + 0x18),*(undefined8 *)(param_2 + 0x20));
  uVar1 = 0;
  if (dVar3 == dVar2) {
    uVar1 = SUB84(param_1,0);
  }
  return uVar1;
}

