
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void f055(long param_1)

{
  long lVar1;
  code *pcVar2;
  long lVar3;
  long lVar4;
  ulong unaff_x30;
  undefined8 uStack_60;
  undefined8 uStack_58;
  undefined *puStack_50;
  undefined *puStack_48;
  long lStack_40;
  long lStack_38;
  
  lVar3 = *(long *)(param_1 + lRam00000001eb505a80);
  if (lVar3 != 0) {
    lVar4 = ((long *)(param_1 + lRam00000001eb505a80))[1];
    uStack_60 = uRam00000001e01eb5a8;
    uStack_58 = _UNK_18b7fcce0;
    puStack_50 = &DAT_18b32278c;
    puStack_48 = &_block_descriptor_21;
    lStack_40 = lVar3;
    lStack_38 = lVar4;
    func_0x0001901070d0(&puStack_50,&uStack_60);
    lVar1 = lStack_38;
    func_0x00018a738b1c(lVar3,lVar4);
    func_0x000190109ba0(lVar1);
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x18b60646c);
    (*pcVar2)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

