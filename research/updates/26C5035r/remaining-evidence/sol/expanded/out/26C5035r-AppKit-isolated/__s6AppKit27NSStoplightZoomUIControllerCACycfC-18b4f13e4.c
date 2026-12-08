
/* WARNING: Control flow encountered bad instruction data */

void __s6AppKit27NSStoplightZoomUIControllerCACycfC_18b4f13e4(void)

{
  code *pcVar1;
  ulong unaff_x30;
  
  func_0x000190108cd0();
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b4f140c);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

