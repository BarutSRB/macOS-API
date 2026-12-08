
/* WARNING: Control flow encountered bad instruction data */

void focused_18a531048(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  code *pcVar1;
  int iVar2;
  undefined8 uVar3;
  ulong unaff_x30;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  
  func_0x00018a530fb0();
  func_0x000190002b60(param_3);
  uVar3 = param_1;
  uVar5 = param_2;
  func_0x000190063430(param_3);
  uVar4 = uVar3;
  uVar6 = uVar5;
  func_0x000190036520(param_3);
  func_0x00019002fe90(param_1,param_2,uVar3,uVar5,uVar4,uVar6,param_3);
  uVar3 = param_3;
  func_0x000190015740();
  iVar2 = (int)uVar3;
  func_0x000190084a10();
  func_0x000190083d00();
  if (iVar2 == 0) {
    return;
  }
  func_0x000190015740(param_3);
  func_0x000190084a10();
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18a5310f0);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

