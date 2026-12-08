
long FUN_1d29cbc0c(long param_1,long param_2)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  bool bVar3;
  long unaff_x19;
  long unaff_x20;
  long unaff_x21;
  long unaff_x22;
  
  if (*(long *)(param_1 + 0x10) != *(long *)(param_2 + 0x10)) {
    return 0;
  }
  if ((*(long *)(param_1 + 0x10) != 0) && (param_1 != param_2)) {
    _OUTLINED_FUNCTION_11();
    do {
      puVar1 = (undefined8 *)(unaff_x20 + unaff_x19 * 0x20);
      puVar2 = (undefined8 *)(unaff_x21 + unaff_x19 * 0x20);
      func_0x0001d8117f40(*puVar1,puVar1[1],puVar1[2],puVar1[3],*puVar2,puVar2[1],puVar2[2],
                          puVar2[3]);
      bVar3 = unaff_x22 != 0;
      unaff_x22 = unaff_x22 + -1;
      if ((int)param_1 == 0) {
        return param_1;
      }
      unaff_x19 = unaff_x19 + 1;
    } while (bVar3);
    return param_1;
  }
  return 1;
}

