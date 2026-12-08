
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018ee39d5c: Changing call to branch */

void ___WMWindow_performUpdatesUsingBlock__(long param_1,undefined8 param_2,long param_3)

{
  byte bVar1;
  code *pcVar2;
  ulong uVar3;
  ulong uVar4;
  ulong unaff_x30;
  
  bVar1 = *(byte *)(param_1 + 8);
  *(undefined1 *)(param_1 + 8) = 1;
  (**(code **)(param_3 + 0x10))(param_3,param_1);
  *(byte *)(param_1 + 8) = bVar1;
  if ((bVar1 & 1) != 0) {
    return;
  }
  if (*(long *)(param_1 + 0x10) == 0) {
    if (*(long *)(param_1 + 0x18) == 0) {
      return;
    }
    *(undefined8 *)(param_1 + 0x18) = 0;
    uVar3 = param_1 + 0x30;
    func_0x00019010ce00();
    uVar4 = uVar3;
    func_0x00019010ce90();
    if ((uVar4 & 1) != 0) {
      func_0x0001900cfe60(uVar3);
    }
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18ee39db8);
      (*pcVar2)();
    }
  }
  else {
    *(undefined8 *)(param_1 + 0x10) = 0;
    func_0x00019010ce00(param_1 + 0x30);
    func_0x0001900cfe50();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

