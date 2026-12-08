
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b4e9e2c: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b4e9e30) */
/* WARNING: Removing unreachable block (ram,0x00018b4e9e50) */
/* WARNING: Removing unreachable block (ram,0x00018b4e9e4c) */

void NSStoplightZoomUIController_imp_slot_7
               (undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 uVar1;
  
  uVar1 = func_0x000190108f20(param_3);
  func_0x000190108f20(param_1);
  func_0x00018b4e9e54(uVar1,0);
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

