
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b52c280: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b52c290: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b52c284) */
/* WARNING: Removing unreachable block (ram,0x00018b52c294) */
/* WARNING: Removing unreachable block (ram,0x00018b52c2b4) */
/* WARNING: Removing unreachable block (ram,0x00018b52c2b0) */

void NSStoplightZoomInteraction_imp_slot_9
               (undefined8 param_1,undefined8 param_2,undefined8 param_3,long param_4)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined1 auVar3 [16];
  
  if (param_4 != 0) {
    func_0x000190108f20(param_3);
    uVar1 = func_0x000190108f20(param_1);
    uVar2 = func_0x000190108f20(param_4);
    func_0x000190062d00(uVar1);
    auVar3 = func_0x000190108f50();
    func_0x000190040720(uVar2,auVar3._8_8_,auVar3._0_8_);
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
  return;
}

