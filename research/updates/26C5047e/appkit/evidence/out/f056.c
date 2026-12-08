
/* WARNING: Control flow encountered bad instruction data */

void f056(long param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  code *pcVar4;
  long lVar5;
  long lVar6;
  undefined *puVar7;
  ulong unaff_x30;
  
  lVar5 = func_0x0001901070d0(param_3);
  if (lVar5 == 0) {
    puVar7 = (undefined *)0x0;
    lVar6 = 0;
  }
  else {
    lVar6 = func_0x000190109620(&UNK_1e2853168,0x18,7);
    *(long *)(lVar6 + 0x10) = lVar5;
    puVar7 = &DAT_18b60247c;
  }
  puVar1 = (undefined8 *)(param_1 + lRam00000001eb505a80);
  uVar2 = *puVar1;
  uVar3 = puVar1[1];
  *puVar1 = puVar7;
  puVar1[1] = lVar6;
  func_0x000190108fc0(param_1);
  func_0x00018a7384e0(uVar2,uVar3);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar4 = (code *)SoftwareBreakpoint(0xc471,0x18b606398);
    (*pcVar4)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

