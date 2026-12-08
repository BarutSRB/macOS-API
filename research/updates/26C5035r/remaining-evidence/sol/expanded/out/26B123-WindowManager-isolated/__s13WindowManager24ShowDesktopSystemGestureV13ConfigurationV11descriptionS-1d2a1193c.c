
undefined1  [16]
__s13WindowManager24ShowDesktopSystemGestureV13ConfigurationV11descriptionS_1d2a1193c(void)

{
  undefined8 uVar1;
  undefined8 extraout_x1;
  undefined8 uVar2;
  char *unaff_x20;
  
  func_0x0001d81099a0(0x38);
  func_0x0001d8109450(0x756f53746e657665,0xed0000203a656372);
  func_0x0001d8109450(0x6461706b63617274,0xe800000000000000);
  func_0x0001d8109450(0x746365726964202c,0xed0000203a6e6f69);
  uVar2 = 0x74697865;
  if (*unaff_x20 != '\x01') {
    uVar2 = 0x7265746e65;
  }
  uVar1 = 0xe400000000000000;
  if (*unaff_x20 != '\x01') {
    uVar1 = 0xe500000000000000;
  }
  func_0x0001d8109450(uVar2,uVar1);
  func_0x0001d810a350(uVar1);
  func_0x0001d8109450(0xd000000000000018,0x80000001d2b2b800);
  func_0x0001d29f9794(*(undefined8 *)(unaff_x20 + 8),*(undefined8 *)(unaff_x20 + 0x10),
                      unaff_x20[0x18]);
  func_0x0001d8109450();
  func_0x0001d810a350(extraout_x1);
  return ZEXT816(0xe000000000000000) << 0x40;
}

