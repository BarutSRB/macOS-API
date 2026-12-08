
void FUN_1d2ab1890(undefined8 param_1,undefined8 param_2,code *param_3)

{
  undefined1 uVar1;
  long lVar3;
  undefined1 *extraout_x9;
  undefined8 unaff_x19;
  undefined8 unaff_x30;
  undefined8 uVar2;
  
  _OUTLINED_FUNCTION_170();
  _OUTLINED_FUNCTION_79();
  func_0x0001d810a3a0();
  _OUTLINED_FUNCTION_60();
  func_0x0001d8109f90();
  lVar3 = -0x1800000000000000;
  uVar2 = param_1;
  (*param_3)();
  uVar1 = (undefined1)uVar2;
  if (lVar3 == 0) {
    func_0x0001d8109f80(param_1);
    _OUTLINED_FUNCTION_73();
    func_0x0001d810a260();
    unaff_x19 = 0;
  }
  else {
    _OUTLINED_FUNCTION_50();
    *extraout_x9 = uVar1;
    *(undefined8 *)(extraout_x9 + 8) = param_2;
    *(long *)(extraout_x9 + 0x10) = lVar3;
    _OUTLINED_FUNCTION_42();
    _OUTLINED_FUNCTION_60();
    func_0x0001d8109f80();
  }
  _OUTLINED_FUNCTION_155(unaff_x19,unaff_x30);
  return;
}

