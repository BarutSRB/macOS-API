
/* WARNING: Control flow encountered bad instruction data */

void ___WMDesktopBackgroundClickInfo_encodeWithCoder__
               (long param_1,undefined8 param_2,undefined8 param_3)

{
  code *pcVar1;
  undefined8 uVar2;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  undefined8 uVar3;
  ulong unaff_x30;
  undefined1 auVar4 [16];
  
  uVar3 = *(undefined8 *)(param_1 + 0x10);
  auVar4 = func_0x00018806eae0(param_3);
  uVar2 = auVar4._0_8_;
  func_0x00018800ab10(uVar2,auVar4._8_8_,uVar3,&cfstringStruct_1e274b758);
  func_0x00018800aab0(*(undefined8 *)(param_1 + 0x18),uVar2,extraout_x1,&cfstringStruct_1e274bb18);
  func_0x00018800aab0(*(undefined8 *)(param_1 + 0x20),uVar2,extraout_x1_00,&cfstringStruct_1e274bb38
                     );
  func_0x00018800aa20(uVar2,extraout_x1_01,*(undefined1 *)(param_1 + 8),&cfstringStruct_1e274bb58);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x187fb2274);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

