
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b22ab80: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b22ab84) */
/* WARNING: Removing unreachable block (ram,0x00018b22abb8) */
/* WARNING: Removing unreachable block (ram,0x00018b22abb4) */

void f004(long param_1)

{
  func_0x00018a7384e0(*(undefined8 *)(param_1 + lRam00000001eb505a80),
                      ((undefined8 *)(param_1 + lRam00000001eb505a80))[1]);
  func_0x00018a7384e0(*(undefined8 *)(param_1 + lRam00000001eb505a88),
                      ((undefined8 *)(param_1 + lRam00000001eb505a88))[1]);
  func_0x000190109d70(param_1 + lRam00000001eb505a90);
  func_0x000190109ba0(*(undefined8 *)(param_1 + lRam00000001eb505a98 + 8));
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

