
/* WARNING: Control flow encountered bad instruction data */

void _SLSWindowListSetLockedBounds(undefined8 param_1,undefined8 param_2,long param_3,ulong param_4)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  code *pcVar3;
  bool bVar4;
  int iVar5;
  long lVar6;
  ulong uVar7;
  long lVar8;
  ulong uVar9;
  ulong unaff_x30;
  undefined8 uVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  undefined8 uVar13;
  undefined8 uVar14;
  
  lVar6 = func_0x00018806c4f0((param_4 & 0xffffffff) << 5,0x1000040e0eab150);
  if ((int)param_4 == 0) {
    uVar11 = _CGSGetConnectionPortById(param_1);
    param_4 = 0;
  }
  else {
    lVar8 = 0;
    uVar9 = param_4 & 0xffffffff;
    do {
      puVar1 = (undefined8 *)(lVar6 + lVar8 * 0x20);
      puVar2 = (undefined8 *)(param_3 + lVar8 * 0x20);
      uVar11 = *puVar2;
      uVar12 = puVar2[1];
      uVar13 = puVar2[2];
      uVar14 = puVar2[3];
      uVar7 = func_0x00018807eea0(uVar11,uVar12,uVar13,uVar14);
      if ((uVar7 & 1) == 0) {
        iVar5 = func_0x00018807ee90(uVar11,uVar12,uVar13,uVar14);
        bVar4 = iVar5 == 0;
        uVar10 = 0;
        if (bVar4) {
          uVar10 = uVar11;
        }
        uVar11 = 0;
        if (bVar4) {
          uVar11 = uVar12;
        }
        uVar12 = 0x7ff0000000000000;
        if (bVar4) {
          uVar12 = uVar13;
        }
        uVar13 = 0x7ff0000000000000;
        if (bVar4) {
          uVar13 = uVar14;
        }
      }
      else {
        uVar10 = 0x7ff0000000000000;
        uVar11 = 0x7ff0000000000000;
        uVar12 = 0;
        uVar13 = 0;
      }
      *puVar1 = uVar10;
      puVar1[1] = uVar11;
      lVar8 = lVar8 + 1;
      puVar1[2] = uVar12;
      puVar1[3] = uVar13;
      uVar9 = uVar9 - 1;
    } while (uVar9 != 0);
    uVar11 = _CGSGetConnectionPortById(param_1);
  }
  __CGSWindowListSetLockedBounds(uVar11,param_2,param_4,lVar6,param_4);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar3 = (code *)SoftwareBreakpoint(0xc471,0x1829b5bf0);
    (*pcVar3)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

