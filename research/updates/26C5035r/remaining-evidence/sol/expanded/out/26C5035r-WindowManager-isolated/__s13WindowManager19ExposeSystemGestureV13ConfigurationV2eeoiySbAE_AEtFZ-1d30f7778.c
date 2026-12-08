
undefined8
__s13WindowManager19ExposeSystemGestureV13ConfigurationV2eeoiySbAE_AEtFZ_1d30f7778
          (char *param_1,char *param_2)

{
  bool bVar1;
  bool bVar2;
  
  if (*param_1 == *param_2 && param_1[1] == param_2[1]) {
    if (param_1[0x10] == '\x01') {
      if (param_2[0x10] != '\x01') {
        return 0;
      }
    }
    else if (param_2[0x10] == '\x01' || *(long *)(param_1 + 8) != *(long *)(param_2 + 8)) {
      return 0;
    }
    if (param_1[0x28] == '\x01') {
      if (param_2[0x28] == '\x01') {
        return 1;
      }
    }
    else {
      bVar1 = false;
      if ((param_2[0x28] != '\x01') &&
         (bVar1 = false, !NAN(*(double *)(param_1 + 0x18)) && !NAN(*(double *)(param_2 + 0x18)))) {
        bVar1 = *(double *)(param_1 + 0x18) == *(double *)(param_2 + 0x18);
      }
      bVar2 = false;
      if ((bVar1) &&
         (bVar2 = false, !NAN(*(double *)(param_1 + 0x20)) && !NAN(*(double *)(param_2 + 0x20)))) {
        bVar2 = *(double *)(param_1 + 0x20) == *(double *)(param_2 + 0x20);
      }
      if (bVar2) {
        return 1;
      }
    }
  }
  return 0;
}

