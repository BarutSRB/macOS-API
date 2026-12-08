
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x0001d30f78a0: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x0001d30f78a4) */
/* WARNING: Removing unreachable block (ram,0x0001d30f78cc) */
/* WARNING: Removing unreachable block (ram,0x0001d30f78c8) */

void __s13WindowManager19ExposeSystemGestureV13ConfigurationV4hash4intoys6Hasher_1d30f7808(void)

{
  undefined1 *unaff_x20;
  undefined8 uVar1;
  
  func_0x0001d80ebc40(*unaff_x20);
  func_0x0001d80ebc40(unaff_x20[1]);
  if (unaff_x20[0x10] == '\x01') {
    func_0x0001d80ebc50(0);
  }
  else {
    uVar1 = *(undefined8 *)(unaff_x20 + 8);
    func_0x0001d80ebc50(1);
    func_0x0001d80ebc40(uVar1);
  }
  if (unaff_x20[0x28] != '\x01') {
    func_0x0001d80ebc50(1);
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
  func_0x0001d80ebc50(0);
  return;
}

