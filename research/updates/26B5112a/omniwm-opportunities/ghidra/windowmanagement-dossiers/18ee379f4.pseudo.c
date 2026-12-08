
/* WARNING: Control flow encountered bad instruction data */

void ___WMWindowConstraints_initWithCoder__
               (undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  code *pcVar1;
  ulong unaff_x30;
  
  func_0x00019010ced0(param_3);
  func_0x00019004cb40();
  func_0x00019004cb40(param_3,param_2,&cfstringStruct_1e2e6b550);
  func_0x00019004cb40(param_3,param_2,&cfstringStruct_1e2e6b570);
  func_0x00019010cec0(param_3);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ee37aac);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

