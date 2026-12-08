
/* WARNING: Removing unreachable block (ram,0x0001d2ab1a20) */

void FUN_1d2ab1980(long param_1,undefined8 *param_2,code *param_3,long param_4)

{
  undefined8 uVar1;
  undefined8 uVar2;
  long lVar3;
  undefined1 *extraout_x9;
  undefined8 unaff_x30;
  undefined1 uStack000000000000000f;
  
  _OUTLINED_FUNCTION_183();
  _OUTLINED_FUNCTION_0(*param_2);
  uStack000000000000000f = *extraout_x9;
  uVar1 = *(undefined8 *)(extraout_x9 + 8);
  uVar2 = *(undefined8 *)(extraout_x9 + 0x10);
  func_0x0001d8109f70();
  _OUTLINED_FUNCTION_133();
  if (param_1 == 0) {
    func_0x0001d8108050();
    _OUTLINED_FUNCTION_132();
    func_0x0001d8108040();
    lVar3 = param_1;
    (*param_3)();
    func_0x0001d8108030(&stack0x0000000f,param_4,lVar3);
    _OUTLINED_FUNCTION_142();
    _OUTLINED_FUNCTION_77();
    _OUTLINED_FUNCTION_28();
    func_0x0001d8109f80(0);
    func_0x0001d8109f80(uVar1);
    _OUTLINED_FUNCTION_66();
    FUN_1d29f3b90();
    func_0x0001d810a480(param_1);
  }
  else {
    (*param_3)();
    _OUTLINED_FUNCTION_233(&stack0x0000000f,uVar1,uVar2);
    if (param_4 != 0) {
      func_0x0001d8108210(param_4);
      _OUTLINED_FUNCTION_45();
      func_0x0001d80281a0();
      func_0x0001d8109f80(param_1);
      func_0x0001d810a300(param_4);
    }
  }
  _OUTLINED_FUNCTION_184(unaff_x30);
  return;
}

