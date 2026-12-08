
byte _CGXWindowIsOrderedIn(long param_1)

{
  undefined8 uVar1;
  int iVar2;
  undefined4 local_30;
  char *local_2c;
  
  uVar1 = _default_log;
  if (param_1 != 0) {
    return *(byte *)(param_1 + 0x976) >> 2 & 1;
  }
  iVar2 = func_0x0001880770b0(_default_log,0);
  if (iVar2 != 0) {
    local_30 = (undefined4)DAT_182c55298;
    local_2c = "CGXWindowIsOrderedIn";
    func_0x000188075f70(&MACH_HEADER,uVar1,0,"%s tripped null check.",&local_30,0xc);
  }
  if (__ZZL24logging_null_check_breakvE4once != -1) {
    func_0x000188076560(&__ZZL24logging_null_check_breakvE4once,&___block_literal_global_228);
  }
  return 0;
}

