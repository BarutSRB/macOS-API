
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018adac61c: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018adac654: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018adac620) */
/* WARNING: Removing unreachable block (ram,0x00018adac658) */
/* WARNING: Removing unreachable block (ram,0x00018adac6a0) */
/* WARNING: Removing unreachable block (ram,0x00018adac65c) */
/* WARNING: Removing unreachable block (ram,0x00018adac66c) */
/* WARNING: Removing unreachable block (ram,0x00018adac69c) */
/* WARNING: Removing unreachable block (ram,0x00018adac698) */

void focused_18adac590(long param_1,undefined8 param_2,int param_3,long param_4)

{
  long lVar1;
  undefined8 uVar2;
  
  lVar1 = param_1;
  func_0x000190028880();
  if ((param_3 == (int)lVar1) && (lVar1 = param_1, func_0x000190028890(), param_4 == lVar1)) {
    return;
  }
  uVar2 = uRam00000001e016dda0;
  func_0x000190066490(uRam00000001e016dda0);
  func_0x00019010cd00();
  func_0x00019010cf20(param_1,0x1f588c00e,uVar2,0x301);
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

