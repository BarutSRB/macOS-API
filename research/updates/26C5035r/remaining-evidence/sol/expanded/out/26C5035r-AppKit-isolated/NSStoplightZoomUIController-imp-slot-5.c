
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b4eb7f8: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b4eb7fc) */
/* WARNING: Removing unreachable block (ram,0x00018b4eb824) */
/* WARNING: Removing unreachable block (ram,0x00018b4eb820) */

void NSStoplightZoomUIController_imp_slot_5
               (undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  undefined8 uVar1;
  undefined8 uVar2;
  
  uVar1 = func_0x000190108f20(param_3);
  uVar2 = func_0x000190108f20(param_4);
  func_0x000190108f20(param_1);
  __s6AppKit27NSStoplightZoomUIControllerCfD_anon7_18b4ea4dc(uVar1,uVar2);
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

