
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b157130: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b157134) */
/* WARNING: Removing unreachable block (ram,0x00018b15716c) */
/* WARNING: Removing unreachable block (ram,0x00018b157190) */
/* WARNING: Removing unreachable block (ram,0x00018b15718c) */

undefined1  [16]
focused_18b1570d8(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                 long param_5)

{
  int iVar1;
  long lVar2;
  undefined1 auVar3 [16];
  
  lVar2 = param_5;
  func_0x000190018880();
  if ((int)lVar2 != 0) {
    lVar2 = param_5;
    func_0x000190015740();
    iVar1 = (int)lVar2;
    func_0x000190084a10();
    func_0x000190088b30();
    lVar2 = param_5;
    func_0x000190015740();
    if (iVar1 != 0) {
      func_0x000190054850();
      func_0x0001900702a0();
      goto LAB_18b157158;
    }
    if (lVar2 != 0) {
      func_0x000190015740(param_5);
      func_0x000190054850();
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    }
  }
  func_0x000190054430(param_5);
LAB_18b157158:
  auVar3._8_8_ = param_4;
  auVar3._0_8_ = param_3;
  return auVar3;
}

