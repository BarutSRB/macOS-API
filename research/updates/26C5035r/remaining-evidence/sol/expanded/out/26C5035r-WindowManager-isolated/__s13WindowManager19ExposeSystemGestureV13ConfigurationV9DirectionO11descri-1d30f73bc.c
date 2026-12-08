
ulong __s13WindowManager19ExposeSystemGestureV13ConfigurationV9DirectionO11descri_1d30f73bc
                (undefined8 *param_1)

{
  byte bVar1;
  bool bVar2;
  ulong uVar3;
  undefined8 in_x4;
  undefined8 in_x5;
  undefined1 in_w6;
  uint in_w9;
  byte *unaff_x20;
  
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
  case 0x1c:
    return 0x736f707845707061;
  default:
    return uVar3;
  case 2:
  case 6:
  case 10:
  case 0x3b:
  case 0x3d:
  case 0x20:
  case 0x2a:
  case 0x40:
  case 0x42:
  case 0x4c:
    param_1 = (undefined8 *)0x12;
  case 7:
  case 0x24:
  case 0x2e:
  case 0x3c:
  case 0x46:
  case 0x50:
    param_1 = (undefined8 *)((ulong)param_1 & 0xffffffffffff | 0xd000000000000000);
  case 0xb:
  case 0x34:
    return (ulong)param_1 | 1;
  case 3:
    uVar3 = 0x12;
  case 4:
  case 8:
  case 0x23:
  case 0x2d:
  case 0x36:
  case 0x41:
  case 0x45:
  case 0x4f:
    return uVar3 & 0xffffffffffff | 0xd000000000000000;
  case 0xd:
  case 0xf:
    param_1[3] = in_x4;
    param_1[4] = in_x5;
    *(undefined1 *)(param_1 + 5) = in_w6;
    return uVar3;
  case 0xe:
    return 0x736f707845707061;
  case 0x12:
    uVar3 = func_0x0001d80ea700();
    return uVar3;
  case 0x13:
    return 0x736f707845707061;
  case 0x14:
  case 0x15:
    *param_1 = &UNK_1e83303b8;
    return uVar3;
  case 0x18:
    return 0x736f707845707061;
  case 0x19:
    return uVar3;
  case 0x22:
  case 0x2c:
  case 0x38:
  case 0x44:
  case 0x4e:
    return 0x736f707845707061;
  case 0x25:
  case 0x2f:
  case 0x47:
  case 0x51:
    return 0x736f707845707061;
  case 0x27:
  case 0x31:
  case 0x3e:
  case 0x49:
  case 0x53:
    return 0x736f707845707061;
  case 0x28:
  case 0x32:
  case 0x4a:
  case 0x54:
    param_1 = (undefined8 *)0x736f707845707061;
  case 0x1e:
    uVar3 = func_0x0001d80ebc40(param_1,*unaff_x20);
    return uVar3;
  case 0x37:
    param_1 = (undefined8 *)(ulong)bRam736f707845707061;
    in_w9 = (uint)bRamee007265746e4565;
  case 0x29:
  case 0x33:
  case 0x4b:
  case 0x55:
    bVar2 = (uint)param_1 == in_w9;
  case 0x1a:
  case 0x1b:
    return (ulong)bVar2;
  case 0x39:
    return uVar3;
  }
}

