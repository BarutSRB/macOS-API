
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b606c94: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b606c98) */
/* WARNING: Removing unreachable block (ram,0x00018b606ccc) */
/* WARNING: Removing unreachable block (ram,0x00018b606cc8) */

void f059(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
         undefined8 param_5,undefined8 param_6,undefined8 param_7,undefined8 param_8,
         undefined8 param_9,undefined8 param_10)

{
  undefined8 uVar1;
  undefined8 uVar2;
  
  uVar1 = func_0x000190108fc0(param_7);
  uVar2 = func_0x000190108fc0(param_8);
  func_0x000190108fc0(param_5);
  func_0x00018b60651c(param_1,param_2,param_3,param_4,uVar1,uVar2,param_9,param_10);
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

