
/* WARNING: Control flow encountered bad instruction data */

void g008(long param_1,long param_2)

{
  int iVar1;
  code *pcVar2;
  long lVar3;
  ulong unaff_x30;
  
  lVar3 = func_0x00018b229eac(0x1eb4fac48,&UNK_18b816780);
  iVar1 = *(int *)(lVar3 + 0x30);
  lVar3 = func_0x0001900f7100(0);
  (**(code **)(*(long *)(lVar3 + -8) + 0x10))(param_1,param_2,lVar3);
  lVar3 = func_0x00018b5a9f80(0);
  *(undefined8 *)(param_1 + iVar1) = *(undefined8 *)(param_2 + *(int *)(lVar3 + 0x1c));
  func_0x00018b44b0e8(0);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18b272c4c);
    (*pcVar2)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

