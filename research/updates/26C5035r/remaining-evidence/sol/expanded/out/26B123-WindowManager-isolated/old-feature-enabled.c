
uint old_feature_enabled(undefined1 *param_1)

{
  undefined1 uVar1;
  uint uVar2;
  undefined1 auStack_48 [24];
  undefined *puStack_30;
  undefined8 uStack_28;
  
  uVar1 = *param_1;
  puStack_30 = &UNK_1e8286cc0;
  uStack_28 = func_0x0001d2a62834();
  auStack_48[0] = uVar1;
  uVar2 = func_0x0001d810bb30(auStack_48);
  func_0x0001d2a26650(auStack_48);
  return uVar2 & 1;
}

