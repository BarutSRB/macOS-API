
ulong __s13WindowManager19ExposeSystemGestureV13ConfigurationV9DirectionO11descri_1d2a06d98
                (ulong param_1)

{
  byte bVar1;
  bool bVar2;
  ulong uVar3;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  uint in_w9;
  byte *unaff_x20;
  ulong in_stack_00000000;
  
  uVar3 = 0x736f707845707061;
  bVar1 = *unaff_x20;
  bVar2 = bVar1 == 3;
  if (3 < bVar1) {
    bVar1 = 0;
  }
                    /* WARNING (jumptable): Sanity check requires truncation of jumptable */
                    /* WARNING: Could not find normalized switch variable to match jumptable */
  switch(bVar1) {
  case 0:
    return 0x736f707845707061;
  default:
    return uVar3;
  case 2:
  case 0x31:
  case 0xb:
  case 0x33:
  case 0x16:
  case 0x20:
  case 0x36:
  case 0x38:
  case 0x42:
    param_1 = 0x12;
  case 7:
  case 0x1a:
  case 0x24:
  case 0x32:
  case 0x3c:
  case 0x46:
    param_1 = param_1 & 0xffffffffffff | 0xd000000000000000;
  case 8:
  case 0x2a:
    return param_1 | 1;
  case 3:
    uVar3 = 0x12;
  case 0x19:
  case 0x23:
  case 0x2c:
  case 0x37:
  case 0x3b:
  case 0x45:
    return uVar3 & 0xffffffffffff | 0xd000000000000000;
  case 4:
  case 0x12:
    return 0x736f707845707061;
  case 6:
  case 0x13:
    return uVar3;
  case 10:
    return uVar3;
  case 0xd:
  case 0xf:
    func_0x0001d2a098b0();
    func_0x0001d81099a0(0x4f);
    func_0x0001d8109450(0x756f53746e657665,0xed0000203a656372);
    func_0x0001d8109450(0x6461706b63617274,0xe800000000000000);
    func_0x0001d8109450(0x746365726964202c,0xed0000203a6e6f69);
    func_0x0001d2a06a78(*unaff_x20);
    func_0x0001d8109450(0xd000000000000015,0x80000001d2b2b7e0);
    func_0x0001d29f97f0(*(undefined8 *)(unaff_x20 + 8),unaff_x20[0x10]);
    func_0x0001d8109450();
    func_0x0001d810a350(extraout_x1);
    func_0x0001d8109450(0xd000000000000018,0x80000001d2b2b800);
    func_0x0001d29f9794(*(undefined8 *)(unaff_x20 + 0x18),*(undefined8 *)(unaff_x20 + 0x20),
                        unaff_x20[0x28]);
    func_0x0001d8109450();
    func_0x0001d810a350(extraout_x1_00);
    return in_stack_00000000;
  case 0xe:
    return uVar3;
  case 0x18:
  case 0x22:
  case 0x2e:
  case 0x3a:
  case 0x44:
    return 0x736f707845707061;
  case 0x1b:
  case 0x25:
  case 0x3d:
  case 0x47:
    return 0x736f707845707061;
  case 0x1d:
  case 0x27:
  case 0x34:
  case 0x3f:
  case 0x49:
    return 0x736f707845707061;
  case 0x1e:
  case 0x28:
  case 0x40:
  case 0x4a:
    uVar3 = func_0x0001d8109db0(0x736f707845707061,*unaff_x20);
    return uVar3;
  case 0x2d:
    param_1 = (ulong)bRam736f707845707061;
    in_w9 = (uint)bRamee007265746e4565;
  case 0x1f:
  case 0x29:
  case 0x41:
  case 0x4b:
    bVar2 = (uint)param_1 == in_w9;
  case 0x14:
  case 0x15:
    return (ulong)bVar2;
  case 0x2f:
    return uVar3;
  }
}

