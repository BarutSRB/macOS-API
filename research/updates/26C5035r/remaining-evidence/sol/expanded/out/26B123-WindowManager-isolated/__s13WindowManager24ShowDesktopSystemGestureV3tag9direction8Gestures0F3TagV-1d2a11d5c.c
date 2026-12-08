
undefined1  [16]
__s13WindowManager24ShowDesktopSystemGestureV3tag9direction8Gestures0F3TagV_1d2a11d5c(char *param_1)

{
  undefined8 uVar1;
  char cVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined1 auVar5 [16];
  
  cVar2 = *param_1;
  auVar5 = func_0x0001d811d970(0xd000000000000030,0x80000001d2b2bad0);
  uVar3 = auVar5._8_8_;
  uVar4 = 0x74697865;
  if (cVar2 != '\x01') {
    uVar4 = 0x7265746e65;
  }
  uVar1 = 0xe400000000000000;
  if (cVar2 != '\x01') {
    uVar1 = 0xe500000000000000;
  }
  func_0x0001d8109450(uVar4,uVar1);
  func_0x0001d810a350(uVar1);
  func_0x0001d810a370(uVar3);
  func_0x0001d8109450(0x2e,0xe100000000000000);
  func_0x0001d8109450(0,0xe000000000000000);
  auVar5 = func_0x0001d811d970(auVar5._0_8_,uVar3);
  func_0x0001d810a350(uVar3);
  func_0x0001d810a350(0xe000000000000000);
  return auVar5;
}

