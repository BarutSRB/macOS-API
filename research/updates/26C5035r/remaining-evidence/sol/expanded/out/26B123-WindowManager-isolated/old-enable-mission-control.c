
uint old_enable_mission_control(void)

{
  uint uVar1;
  undefined1 auStack_48 [24];
  undefined *puStack_30;
  undefined8 uStack_28;
  
  puStack_30 = &UNK_1e8286cc0;
  uStack_28 = func_0x0001d2a62834();
  auStack_48[0] = 0;
  uVar1 = func_0x0001d810bb30(auStack_48);
  func_0x0001d2a26650(auStack_48);
  return uVar1 & 1;
}

