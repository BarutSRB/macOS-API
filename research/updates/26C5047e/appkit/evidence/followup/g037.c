
undefined8 g037(void)

{
  long lVar1;
  undefined8 uVar2;
  long unaff_x20;
  undefined1 auStack_38 [24];
  
  func_0x000190109680(unaff_x20 + 0x10,auStack_38,0,0);
  lVar1 = func_0x000190109d90(unaff_x20 + 0x10);
  if (lVar1 == 0) {
    if ((uRam00000001e01e9ba8 >> 0x3e == 0) ||
       (lVar1 = func_0x0001900fdc30(uRam00000001e01e9ba8), lVar1 == 0)) {
      uVar2 = uRam00000001e01e9bb8;
    }
    else {
      uVar2 = func_0x00018b32a6d8(uRam00000001e01e9ba8);
    }
  }
  else {
    uVar2 = f020();
    func_0x000190108fb0(lVar1);
  }
  return uVar2;
}

