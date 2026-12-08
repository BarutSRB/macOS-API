
undefined1  [16]
__s13WindowManager24ShowDesktopSystemGestureV13ConfigurationV11descriptionS_1d31054ec(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  char cVar3;
  undefined8 extraout_x1;
  undefined8 uVar4;
  char *unaff_x20;
  
  func_0x0001d80eb8b0(0x38);
  func_0x0001d80eb580(0x756f53746e657665,0xed0000203a656372);
  cVar3 = *unaff_x20;
  uVar4 = 0x6461706b63617274;
  if (cVar3 != '\x01') {
    uVar4 = 0xd000000000000010;
  }
  uVar2 = 0xe800000000000000;
  if (cVar3 != '\x01') {
    uVar2 = 0x80000001d32189f0;
  }
  uVar1 = 0x6863756f74;
  if (cVar3 != '\0') {
    uVar1 = uVar4;
  }
  uVar4 = 0xe500000000000000;
  if (cVar3 != '\0') {
    uVar4 = uVar2;
  }
  func_0x0001d80eb580(uVar1,uVar4);
  func_0x0001d80ea220(uVar4);
  func_0x0001d80eb580(0x746365726964202c,0xed0000203a6e6f69);
  uVar4 = 0x74697865;
  if (unaff_x20[1] != '\x01') {
    uVar4 = 0x7265746e65;
  }
  uVar2 = 0xe400000000000000;
  if (unaff_x20[1] != '\x01') {
    uVar2 = 0xe500000000000000;
  }
  func_0x0001d80eb580(uVar4,uVar2);
  func_0x0001d80ea220(uVar2);
  func_0x0001d80eb580(0xd000000000000018,0x80000001d3218a30);
  func_0x0001d30e8964(*(undefined8 *)(unaff_x20 + 8),*(undefined8 *)(unaff_x20 + 0x10),
                      unaff_x20[0x18]);
  func_0x0001d80eb580();
  func_0x0001d80ea220(extraout_x1);
  return ZEXT816(0xe000000000000000) << 0x40;
}

