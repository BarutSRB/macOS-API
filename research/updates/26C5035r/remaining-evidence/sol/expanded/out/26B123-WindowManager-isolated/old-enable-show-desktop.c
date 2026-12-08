
byte old_enable_show_desktop(void)

{
  byte bVar1;
  long unaff_x20;
  undefined1 auStack_48 [24];
  undefined *puStack_30;
  undefined8 uStack_28;
  
  bVar1 = *(byte *)(unaff_x20 + lRam00000001ed1a0420);
  if (bVar1 == 2) {
    puStack_30 = &UNK_1e8286cc0;
    uStack_28 = func_0x0001d2a62834();
    auStack_48[0] = 0;
    bVar1 = func_0x0001d810bb30(auStack_48);
    func_0x0001d2a26650(auStack_48);
  }
  return bVar1 & 1;
}

