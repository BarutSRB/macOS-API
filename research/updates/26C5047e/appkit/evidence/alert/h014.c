
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b606dc0: Changing call to branch */

void f060(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  code *pcVar1;
  undefined8 uVar2;
  long lVar3;
  long lVar4;
  ulong unaff_x30;
  
  uVar2 = func_0x000190108fc0(param_3);
  lVar3 = func_0x000190108fc0(param_1);
  lVar4 = func_0x000190085fa0(uVar2);
  if ((lVar4 == 1) && (*(long *)(lVar3 + lRam00000001eb505aa8) != 0)) {
    func_0x000190108fc0();
    func_0x000190048150();
  }
  else {
    func_0x000190108fb0(lVar3);
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b606dec);
      (*pcVar1)();
    }
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

