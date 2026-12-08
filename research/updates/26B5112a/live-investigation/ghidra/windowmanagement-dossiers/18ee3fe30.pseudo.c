
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __WMXPCInterface_serviceInterface_(undefined8 param_1,undefined8 param_2)

{
  code *pcVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  ulong unaff_x30;
  
  uVar2 = _DAT_1e018b570;
  func_0x0001900cf7e0();
  func_0x00019010cd00();
  func_0x0001900af9f0(uVar2,param_2,param_1);
  func_0x00019010cd00();
  func_0x00019010cec0(param_1);
  uVar3 = _DAT_1e018a788;
  func_0x0001900afc70(_DAT_1e018a788,param_2,&DAT_1000006d5b6c78);
  func_0x00019010cd00();
  func_0x0001900afec0(uVar2,param_2,uVar3);
  func_0x00019010cec0(uVar3);
  uVar3 = _DAT_1e018a788;
  func_0x0001900afc70(_DAT_1e018a788,param_2,&DAT_1000006d5b6c18);
  func_0x00019010cd00();
  func_0x000190074cb0(uVar2,param_2,uVar3);
  func_0x00019010cec0(uVar3);
  func_0x00019004afc0(uVar2);
  func_0x00019010cec0(uVar2);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ee3ff04);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

