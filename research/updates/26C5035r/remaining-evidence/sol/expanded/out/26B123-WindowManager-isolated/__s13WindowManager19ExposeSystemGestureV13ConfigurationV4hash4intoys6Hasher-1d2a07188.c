
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x0001d2a07220: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x0001d2a07224) */
/* WARNING: Removing unreachable block (ram,0x0001d2a0724c) */
/* WARNING: Removing unreachable block (ram,0x0001d2a07248) */

void __s13WindowManager19ExposeSystemGestureV13ConfigurationV4hash4intoys6Hasher_1d2a07188(void)

{
  undefined1 *unaff_x20;
  undefined8 uVar1;
  
  func_0x0001d8109db0(0);
  func_0x0001d8109db0(*unaff_x20);
  if (unaff_x20[0x10] == '\x01') {
    func_0x0001d8109dc0(0);
  }
  else {
    uVar1 = *(undefined8 *)(unaff_x20 + 8);
    func_0x0001d8109dc0(1);
    func_0x0001d8109db0(uVar1);
  }
  if (unaff_x20[0x28] != '\x01') {
    func_0x0001d8109dc0(1);
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
  func_0x0001d8109dc0(0);
  return;
}

