
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b2742fc: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b274300) */
/* WARNING: Removing unreachable block (ram,0x00018b274328) */
/* WARNING: Removing unreachable block (ram,0x00018b274324) */

void f028(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  func_0x000190108fc0(param_3);
  func_0x000190108fc0(param_4);
  func_0x000190108fc0(param_1);
  func_0x00018b27482c(param_4);
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

