
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b272ae8: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b272b20: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b272aec) */
/* WARNING: Removing unreachable block (ram,0x00018b272b24) */
/* WARNING: Removing unreachable block (ram,0x00018b272b28) */
/* WARNING: Removing unreachable block (ram,0x00018b272b64) */
/* WARNING: Removing unreachable block (ram,0x00018b272b60) */

void g007(void)

{
  long lVar1;
  long unaff_x20;
  
  if (lRam00000001eb4fac20 != -1) {
    func_0x000190109b70(0x1eb4fac20,g000);
  }
  lVar1 = func_0x000190109d90(0x1eb547f00);
  if (lVar1 == 0) {
    lVar1 = func_0x000190109d90(unaff_x20 + lRam00000001eb4faba8);
    if (lVar1 == 0) {
      return;
    }
    func_0x00019001fc20();
    func_0x000190108ff0();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

