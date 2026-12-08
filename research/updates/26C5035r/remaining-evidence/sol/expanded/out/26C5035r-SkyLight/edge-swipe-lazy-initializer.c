
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_182bfa6ac(void)

{
  undefined8 uVar1;
  long lVar2;
  long extraout_x8;
  undefined1 auStack_a0 [128];
  
  uVar1 = func_0x00018807cd90(0);
  ___swift_allocate_value_buffer(uVar1,&DAT_1eb1ade88);
  uVar1 = ___swift_project_value_buffer(uVar1,&DAT_1eb1ade88);
  lVar2 = func_0x00018807cea0(0);
  (*_DAT_1e2111118)(*(undefined8 *)(*(long *)(lVar2 + -8) + 0x40));
  func_0x00018807ceb0(auStack_a0 + (0x80 - (extraout_x8 + 0xfU & 0xfffffffffffffff0)),
                      0xd000000000000027,0x8000000182c78550);
  func_0x00018807cd70(uVar1,auStack_a0 + (0x80 - (extraout_x8 + 0xfU & 0xfffffffffffffff0)),
                      _DAT_1e01ca348);
  return;
}

