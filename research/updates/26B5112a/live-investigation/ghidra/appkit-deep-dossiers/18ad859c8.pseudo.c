
/* WARNING: Control flow encountered bad instruction data */

void focused_18ad859c8(undefined8 param_1,undefined8 param_2,long param_3)

{
  undefined8 uVar1;
  code *pcVar2;
  ulong unaff_x30;
  
  uVar1 = uRam00000001e01bef80;
  if (param_3 != 0) {
    func_0x000190081740(uRam00000001e015fa78);
  }
  func_0x00019003fb30(uVar1);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) == 0) {
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
                    /* WARNING: Does not return */
  pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18ad85a3c);
  (*pcVar2)();
}

