
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b2741f8: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b2741fc) */
/* WARNING: Removing unreachable block (ram,0x00018b274224) */
/* WARNING: Removing unreachable block (ram,0x00018b274220) */

void f026(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  func_0x000190108fc0(param_3);
  func_0x000190108fc0(param_4);
  func_0x000190108fc0(param_1);
  f022();
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

