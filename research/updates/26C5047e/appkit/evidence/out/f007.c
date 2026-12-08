
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b2731d0: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b2731d4) */

void f007(long param_1,long param_2)

{
  code *pcVar1;
  undefined8 extraout_x1;
  long lVar2;
  ulong unaff_x30;
  undefined1 auVar3 [16];
  
  lVar2 = *(long *)(param_2 + lRam00000001eb4faba0);
  *(long *)(param_2 + lRam00000001eb4faba0) = param_1;
  if (lVar2 == param_1) {
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b2731f8);
      (*pcVar1)();
    }
  }
  else {
    auVar3 = func_0x000190108fc0();
    func_0x000190075c70(param_2,auVar3._8_8_,auVar3._0_8_);
    func_0x000190030990(param_2,extraout_x1,1);
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

