
undefined1  [16]
__s13WindowManager24ShowDesktopSystemGestureV3tag9direction8Gestures0F3TagV_1d3105970(char *param_1)

{
  undefined8 uVar1;
  char cVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined1 auVar5 [16];
  
  cVar2 = *param_1;
  auVar5 = func_0x0001d81004a0(0xd000000000000030,0x80000001d3218dc0);
  uVar3 = auVar5._8_8_;
  uVar4 = 0x74697865;
  if (cVar2 != '\x01') {
    uVar4 = 0x7265746e65;
  }
  uVar1 = 0xe400000000000000;
  if (cVar2 != '\x01') {
    uVar1 = 0xe500000000000000;
  }
  func_0x0001d80eb580(uVar4,uVar1);
  func_0x0001d80ea220(uVar1);
  func_0x0001d80ea230(uVar3);
  func_0x0001d80eb580(0x2e,0xe100000000000000);
  func_0x0001d80eb580(0,0xe000000000000000);
  auVar5 = func_0x0001d81004a0(auVar5._0_8_,uVar3);
  func_0x0001d80ea220(uVar3);
  func_0x0001d80ea220(0xe000000000000000);
  return auVar5;
}

