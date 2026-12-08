
/* WARNING: Control flow encountered bad instruction data */

void focused_18a4380a4(undefined8 param_1)

{
  code *pcVar1;
  int iVar2;
  ulong unaff_x30;
  undefined8 uVar3;
  
  uVar3 = param_1;
  func_0x0001900213e0();
  iVar2 = (int)uVar3;
  func_0x00018a439150();
  if (iVar2 != 0) {
    func_0x00019000f760(param_1);
  }
  func_0x0001900388f0(param_1);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18a4380f4);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

