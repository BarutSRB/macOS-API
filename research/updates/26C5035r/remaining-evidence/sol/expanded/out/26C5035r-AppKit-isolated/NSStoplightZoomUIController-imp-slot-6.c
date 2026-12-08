
void NSStoplightZoomUIController_imp_slot_6(undefined8 param_1,undefined8 param_2,long param_3)

{
  undefined8 uStack_50;
  undefined8 uStack_48;
  undefined8 uStack_40;
  undefined8 uStack_38;
  
  if (param_3 == 0) {
    uStack_48 = 0;
    uStack_50 = 0;
    uStack_38 = 0;
    uStack_40 = 0;
    func_0x000190108f20(param_1);
  }
  else {
    func_0x000190108f20(param_1);
    func_0x000190109c40(param_3);
    func_0x0001900fd520(&uStack_50);
    func_0x000190109c20(param_3);
  }
  (*(code *)&DAT_18b4f10d8)(&uStack_50);
  func_0x000190108f10(param_1);
  ___swift_instantiateConcreteTypeFromMangledNameV2_anon6_18b219a74
            (&uStack_50,0x1ed99bec0,&UNK_18b7d7500);
  return;
}

