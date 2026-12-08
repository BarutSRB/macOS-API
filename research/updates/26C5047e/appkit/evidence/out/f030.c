
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b274390: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b274394) */
/* WARNING: Removing unreachable block (ram,0x00018b2743d8) */
/* WARNING: Removing unreachable block (ram,0x00018b2743d4) */

void f030(long param_1)

{
  func_0x000190109ba0(*(undefined8 *)(param_1 + lRam00000001eb4fac60 + 8));
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

