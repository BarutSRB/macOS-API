
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b274274: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b274280: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b274278) */
/* WARNING: Removing unreachable block (ram,0x00018b274284) */
/* WARNING: Removing unreachable block (ram,0x00018b2742ac) */
/* WARNING: Removing unreachable block (ram,0x00018b2742a8) */

void f027(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  func_0x000190108fc0();
  func_0x000190108fc0(param_3);
  func_0x000190108fc0(param_4);
  func_0x00019008efe0();
  func_0x000190108ff0();
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

