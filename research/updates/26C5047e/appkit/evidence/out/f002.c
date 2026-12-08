
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b07b950: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b07b954) */
/* WARNING: Removing unreachable block (ram,0x00018b07b974) */
/* WARNING: Removing unreachable block (ram,0x00018b07b970) */

void f002(long param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined1 auVar3 [16];
  
  uVar1 = func_0x000190108fc0(param_3);
  func_0x0001900357f0(param_1);
  uVar2 = *(undefined8 *)(param_1 + 0x20);
  func_0x00019008f350(uVar1);
  auVar3 = func_0x000190108df0();
  func_0x0001900662f0(uVar2,auVar3._8_8_,auVar3._0_8_);
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

