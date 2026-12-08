
/* WARNING: Control flow encountered bad instruction data */

void __WMClientWindowManager_stageFrames_(undefined8 param_1,undefined8 param_2)

{
  code *pcVar1;
  undefined8 uVar2;
  ulong unaff_x30;
  
  uVar2 = param_1;
  func_0x00019010ce60();
  func_0x000190085000(param_1);
  func_0x00019010cd00();
  func_0x0001900cf920(uVar2,param_2,param_1);
  func_0x00019010cd00();
  func_0x00019010cec0(param_1);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ee2f9dc);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

