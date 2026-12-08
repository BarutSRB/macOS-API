
undefined8
__s13WindowManager24ShowDesktopSystemGestureV13ConfigurationV2eeoiySbAE_AEt_1d3105678
          (char *param_1,char *param_2)

{
  bool bVar1;
  bool bVar2;
  
  if (*param_1 == *param_2 && param_1[1] == param_2[1]) {
    if (param_1[0x18] == '\x01') {
      if (param_2[0x18] == '\x01') {
        return 1;
      }
    }
    else {
      bVar1 = false;
      if ((param_2[0x18] != '\x01') &&
         (bVar1 = false, !NAN(*(double *)(param_1 + 8)) && !NAN(*(double *)(param_2 + 8)))) {
        bVar1 = *(double *)(param_1 + 8) == *(double *)(param_2 + 8);
      }
      bVar2 = false;
      if ((bVar1) &&
         (bVar2 = false, !NAN(*(double *)(param_1 + 0x10)) && !NAN(*(double *)(param_2 + 0x10)))) {
        bVar2 = *(double *)(param_1 + 0x10) == *(double *)(param_2 + 0x10);
      }
      if (bVar2) {
        return 1;
      }
    }
  }
  return 0;
}

