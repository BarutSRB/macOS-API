
undefined1  [16] gesture_source_description(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  char cVar4;
  char *unaff_x20;
  undefined1 auVar5 [16];
  
  cVar4 = *unaff_x20;
  uVar1 = 0x6461706b63617274;
  if (cVar4 != '\x01') {
    uVar1 = 0xd000000000000010;
  }
  uVar2 = 0xe800000000000000;
  if (cVar4 != '\x01') {
    uVar2 = 0x80000001d32189f0;
  }
  uVar3 = 0x6863756f74;
  if (cVar4 != '\0') {
    uVar3 = uVar1;
  }
  uVar1 = 0xe500000000000000;
  if (cVar4 != '\0') {
    uVar1 = uVar2;
  }
  auVar5._8_8_ = uVar1;
  auVar5._0_8_ = uVar3;
  return auVar5;
}

