
/* WARNING: Control flow encountered bad instruction data */

void f053(undefined8 param_1)

{
  code *pcVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  ulong unaff_x30;
  
  uVar2 = func_0x0001900fcc80(0);
  func_0x000190108fc0(param_1);
  uVar3 = func_0x0001900fcc70();
  func_0x0001900fcc30(uVar2,uRam00000001e01ea320);
  func_0x000190109ba0(uVar3);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b6062c8);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

