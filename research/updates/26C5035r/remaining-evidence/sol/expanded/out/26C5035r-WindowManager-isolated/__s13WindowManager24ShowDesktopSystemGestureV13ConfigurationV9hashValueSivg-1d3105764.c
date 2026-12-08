
void __s13WindowManager24ShowDesktopSystemGestureV13ConfigurationV9hashValueSivg_1d3105764(void)

{
  undefined1 uVar1;
  undefined1 uVar2;
  char cVar3;
  undefined1 *unaff_x20;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined1 auStack_88 [72];
  
  uVar1 = *unaff_x20;
  uVar2 = unaff_x20[1];
  uVar5 = *(undefined8 *)(unaff_x20 + 8);
  uVar4 = *(undefined8 *)(unaff_x20 + 0x10);
  cVar3 = unaff_x20[0x18];
  func_0x0001d80ea6f0(auStack_88,0);
  func_0x0001d80ebc40(uVar1);
  func_0x0001d80ebc40(uVar2);
  if (cVar3 == '\x01') {
    func_0x0001d80ebc50(0);
  }
  else {
    func_0x0001d80ebc50(1);
    func_0x0001d80f6a40(uVar5,auStack_88);
    func_0x0001d80f6a40(uVar4,auStack_88);
  }
  func_0x0001d80ea700();
  return;
}

