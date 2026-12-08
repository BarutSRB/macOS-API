
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x000192a1024c: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x000192a10250) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
_AXTrustedCheckCopyTargetBundleIdentifiers(long param_1,undefined1 *param_2,undefined1 *param_3)

{
  code *pcVar1;
  int iVar2;
  long lVar3;
  long lVar4;
  undefined8 uVar5;
  long lVar6;
  long lVar7;
  long lVar8;
  undefined8 uVar9;
  ulong unaff_x30;
  
  *param_2 = 0;
  *param_3 = 0;
  if (param_1 != 0) {
    lVar3 = func_0x000198102b60();
    lVar4 = func_0x000198105f60();
    if (lVar3 == lVar4) {
      iVar2 = func_0x000198102b50(param_1,&cfstringStruct_1e32c28a0);
      if (iVar2 != 0) {
        *param_3 = 1;
        if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
          pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x192a10124);
          (*pcVar1)();
        }
                    /* WARNING: Bad instruction - Truncating control flow here */
        halt_baddata();
      }
      lVar3 = func_0x000198102c60(param_1);
      if (0 < lVar3) {
        halt_baddata();
      }
    }
    else {
      lVar3 = func_0x000198102b60(param_1);
      lVar4 = func_0x000198105e30();
      if ((lVar3 == lVar4) && (lVar3 = func_0x000198105e10(param_1), lVar3 != 0)) {
        lVar3 = func_0x000198105e10(param_1);
        uVar5 = func_0x000198102ad0(*_DAT_1e0183d18,lVar3,_DAT_1e01842c0);
        if (lVar3 < 1) {
          return uVar5;
        }
        lVar4 = 0;
        do {
          lVar6 = func_0x000198105e40(param_1,lVar4);
          if (lVar6 == 0) {
LAB_192a101dc:
            *param_2 = 1;
          }
          else {
            lVar7 = func_0x000198102b60();
            lVar8 = func_0x000198105f60();
            if ((lVar7 != lVar8) || (lVar7 = func_0x000198102c60(lVar6), lVar7 == 0))
            goto LAB_192a101dc;
            iVar2 = func_0x000198102b50(lVar6,&cfstringStruct_1e32c28a0);
            if (iVar2 == 0) {
              uVar9 = func_0x000198105e10(uVar5);
              iVar2 = func_0x00019810c190(uVar5,0,uVar9,lVar6);
              if (iVar2 == 0) {
                func_0x000198102ac0(uVar5,lVar6);
              }
            }
            else {
              *param_3 = 1;
            }
          }
          lVar4 = lVar4 + 1;
          if (lVar3 == lVar4) {
            return uVar5;
          }
        } while( true );
      }
    }
  }
  return 0;
}

