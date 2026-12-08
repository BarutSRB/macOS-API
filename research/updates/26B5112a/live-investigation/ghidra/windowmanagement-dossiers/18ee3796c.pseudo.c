
/* WARNING: Control flow encountered bad instruction data */

void ___WMWindowConstraints_encodeWithCoder__(long param_1,undefined8 param_2,undefined8 param_3)

{
  code *pcVar1;
  ulong unaff_x30;
  undefined8 uVar2;
  undefined8 uVar3;
  
  uVar2 = *(undefined8 *)(param_1 + 8);
  uVar3 = *(undefined8 *)(param_1 + 0x10);
  func_0x00019010ced0(param_3);
  func_0x000190051540(uVar2,uVar3);
  func_0x000190051540(*(undefined8 *)(param_1 + 0x18),*(undefined8 *)(param_1 + 0x20),param_3,
                      param_2,&cfstringStruct_1e2e6b550);
  func_0x000190051540(*(undefined8 *)(param_1 + 0x28),*(undefined8 *)(param_1 + 0x30),param_3,
                      param_2,&cfstringStruct_1e2e6b570);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ee379f0);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

