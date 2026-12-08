
void __s13WindowManager19ExposeSystemGestureV13ConfigurationV9hashValueSivg_1d30f78d0(void)

{
  undefined1 uVar1;
  undefined1 uVar2;
  char cVar3;
  char cVar4;
  undefined8 uVar5;
  undefined1 *unaff_x20;
  undefined8 uVar6;
  undefined8 uVar7;
  undefined1 auStack_98 [72];
  
  uVar1 = *unaff_x20;
  uVar2 = unaff_x20[1];
  uVar5 = *(undefined8 *)(unaff_x20 + 8);
  cVar3 = unaff_x20[0x10];
  uVar7 = *(undefined8 *)(unaff_x20 + 0x18);
  uVar6 = *(undefined8 *)(unaff_x20 + 0x20);
  cVar4 = unaff_x20[0x28];
  func_0x0001d80ea6f0(auStack_98,0);
  func_0x0001d80ebc40(uVar1);
  func_0x0001d80ebc40(uVar2);
  if (cVar3 == '\x01') {
    func_0x0001d80ebc50(0);
  }
  else {
    func_0x0001d80ebc50(1);
    func_0x0001d80ebc40(uVar5);
  }
  if (cVar4 == '\x01') {
    func_0x0001d80ebc50(0);
  }
  else {
    func_0x0001d80ebc50(1);
    func_0x0001d80f6a40(uVar7,auStack_98);
    func_0x0001d80f6a40(uVar6,auStack_98);
  }
  func_0x0001d80ea700();
  return;
}

