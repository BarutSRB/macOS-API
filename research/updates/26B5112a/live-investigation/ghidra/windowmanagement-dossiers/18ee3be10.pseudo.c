
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018ee3c184: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018ee3c188) */
/* WARNING: Removing unreachable block (ram,0x00018ee3c1a4) */
/* WARNING: Removing unreachable block (ram,0x00018ee3c1a0) */

void __WMWindowPropertySnapshot_encodeWithCoder__
               (long param_1,undefined8 param_2,undefined8 param_3)

{
  code *pcVar1;
  long lVar2;
  uint uVar3;
  int iVar4;
  ulong uVar5;
  ulong unaff_x30;
  
  func_0x00019010ced0(param_3);
  func_0x0001900514a0();
  func_0x000190051470(param_3,param_2,*(undefined8 *)(param_1 + 0x10),&cfstringStruct_1e2e6b630);
  uVar5 = *(ulong *)(param_1 + 0x10);
  if (((uint)uVar5 >> 1 & 1) != 0) {
    func_0x0001900cf690(*(undefined8 *)(param_1 + 0xb8),*(undefined8 *)(param_1 + 0xc0),
                        *(undefined8 *)(param_1 + 200),*(undefined8 *)(param_1 + 0xd0),param_3,
                        param_2,&cfstringStruct_1e2e6b1d0);
    uVar5 = *(ulong *)(param_1 + 0x10);
  }
  if ((uVar5 & 1) == 0) {
    uVar3 = (uint)uVar5;
  }
  else {
    func_0x0001900514a0(param_3,param_2,*(undefined8 *)(param_1 + 0x30),&cfstringStruct_1e2e6b910);
    uVar5 = *(ulong *)(param_1 + 0x10);
    uVar3 = (uint)uVar5;
  }
  if ((uVar3 >> 3 & 1) == 0) {
    uVar3 = (uint)uVar5;
  }
  else {
    func_0x000190051460(param_3,param_2,*(undefined4 *)(param_1 + 8),&cfstringStruct_1e2e6b930);
    uVar5 = *(ulong *)(param_1 + 0x10);
    uVar3 = (uint)uVar5;
  }
  if ((uVar3 >> 6 & 1) == 0) {
    uVar3 = (uint)uVar5;
  }
  else {
    func_0x000190051440(param_3,param_2,*(undefined4 *)(param_1 + 0xc),&cfstringStruct_1e2e6b950);
    uVar5 = *(ulong *)(param_1 + 0x10);
    uVar3 = (uint)uVar5;
  }
  if ((uVar3 >> 7 & 1) == 0) {
    uVar3 = (uint)uVar5;
  }
  else {
    func_0x000190051440(param_3,param_2,*(undefined4 *)(param_1 + 0x38),&cfstringStruct_1e2e6b970);
    uVar5 = *(ulong *)(param_1 + 0x10);
    uVar3 = (uint)uVar5;
  }
  if ((uVar3 >> 8 & 1) == 0) {
    uVar3 = (uint)uVar5;
  }
  else {
    func_0x0001900514a0(param_3,param_2,*(undefined8 *)(param_1 + 0x40),&cfstringStruct_1e2e6b990);
    uVar5 = *(ulong *)(param_1 + 0x10);
    uVar3 = (uint)uVar5;
  }
  if ((uVar3 >> 9 & 1) == 0) {
    uVar3 = (uint)uVar5;
  }
  else {
    func_0x000190051440(param_3,param_2,*(undefined4 *)(param_1 + 0x48),&cfstringStruct_1e2e6b9b0);
    uVar5 = *(ulong *)(param_1 + 0x10);
    uVar3 = (uint)uVar5;
  }
  if ((uVar3 >> 0xc & 1) == 0) {
    uVar3 = (uint)uVar5;
  }
  else {
    func_0x0001900514a0(param_3,param_2,*(undefined8 *)(param_1 + 0x50),&cfstringStruct_1e2e6b9d0);
    uVar5 = *(ulong *)(param_1 + 0x10);
    uVar3 = (uint)uVar5;
  }
  if ((uVar3 >> 0xd & 1) == 0) {
    uVar3 = (uint)uVar5;
  }
  else {
    func_0x000190051440(param_3,param_2,*(undefined4 *)(param_1 + 0x58),&cfstringStruct_1e2e6b9f0);
    func_0x000190051440(param_3,param_2,*(undefined4 *)(param_1 + 0x5c),&cfstringStruct_1e2e6ba10);
    uVar5 = *(ulong *)(param_1 + 0x10);
    uVar3 = (uint)uVar5;
  }
  if ((uVar3 >> 0xe & 1) == 0) {
    uVar3 = (uint)uVar5;
  }
  else {
    func_0x000190051450(param_3,param_2,*(undefined8 *)(param_1 + 0x20),&cfstringStruct_1e2e6b8d0);
    uVar5 = *(ulong *)(param_1 + 0x10);
    uVar3 = (uint)uVar5;
  }
  if ((uVar3 >> 0x1e & 1) == 0) {
    uVar3 = (uint)uVar5;
  }
  else {
    func_0x000190051450(param_3,param_2,*(undefined8 *)(param_1 + 0x28),&cfstringStruct_1e2e6b8f0);
    uVar5 = *(ulong *)(param_1 + 0x10);
    uVar3 = (uint)uVar5;
  }
  if ((uVar3 >> 0xf & 1) == 0) {
    uVar3 = (uint)uVar5;
  }
  else {
    func_0x0001900514a0(param_3,param_2,*(undefined8 *)(param_1 + 0x60),&cfstringStruct_1e2e6ba50);
    uVar5 = *(ulong *)(param_1 + 0x10);
    uVar3 = (uint)uVar5;
  }
  if ((uVar3 >> 0x12 & 1) == 0) {
    uVar3 = (uint)uVar5;
  }
  else {
    func_0x0001900514a0(param_3,param_2,*(undefined8 *)(param_1 + 0x68),&cfstringStruct_1e2e6ba70);
    uVar5 = *(ulong *)(param_1 + 0x10);
    uVar3 = (uint)uVar5;
  }
  if ((uVar3 >> 0x16 & 1) == 0) {
    iVar4 = (int)uVar5;
  }
  else {
    func_0x000190051420(*(undefined8 *)(param_1 + 0x70),param_3,param_2,&cfstringStruct_1e2e6bab0);
    uVar5 = *(ulong *)(param_1 + 0x10);
    iVar4 = (int)uVar5;
  }
  if (iVar4 < 0) {
    func_0x0001900514a0(param_3,param_2,*(undefined8 *)(param_1 + 0x78),&cfstringStruct_1e2e6bad0);
    uVar5 = *(ulong *)(param_1 + 0x10);
  }
  if ((uVar5 >> 0x20 & 1) == 0) {
    uVar3 = (uint)uVar5;
  }
  else {
    func_0x0001900514a0(param_3,param_2,*(undefined8 *)(param_1 + 0x80),&cfstringStruct_1e2e6baf0);
    uVar3 = (uint)*(undefined8 *)(param_1 + 0x10);
  }
  if ((uVar3 >> 0x17 & 1) != 0) {
    func_0x000190051420(*(undefined8 *)(param_1 + 0x88),param_3,param_2,&cfstringStruct_1e2e6bb10);
    uVar3 = (uint)*(undefined8 *)(param_1 + 0x10);
  }
  if ((uVar3 >> 4 & 1) != 0) {
    func_0x0001900514a0(param_3,param_2,*(undefined8 *)(param_1 + 0xb0),&cfstringStruct_1e2e6ba30);
    uVar3 = (uint)*(undefined8 *)(param_1 + 0x10);
  }
  if ((uVar3 >> 0x14 & 1) != 0) {
    func_0x0001900cf690(*(undefined8 *)(param_1 + 0xd8),*(undefined8 *)(param_1 + 0xe0),
                        *(undefined8 *)(param_1 + 0xe8),*(undefined8 *)(param_1 + 0xf0),param_3,
                        param_2,&cfstringStruct_1e2e6ba90);
    uVar3 = (uint)*(undefined8 *)(param_1 + 0x10);
  }
  if ((uVar3 >> 0x19 & 1) != 0) {
    func_0x000190051470(param_3,param_2,*(undefined8 *)(param_1 + 0x90),&cfstringStruct_1e2e6bb30);
    uVar3 = (uint)*(undefined8 *)(param_1 + 0x10);
  }
  if ((uVar3 >> 0x1a & 1) != 0) {
    func_0x000190051470(param_3,param_2,*(undefined8 *)(param_1 + 0x98),&cfstringStruct_1e2e6bb50);
    uVar3 = (uint)*(undefined8 *)(param_1 + 0x10);
  }
  if ((uVar3 >> 0x1b & 1) != 0) {
    func_0x000190051470(param_3,param_2,*(undefined8 *)(param_1 + 0xa0),&cfstringStruct_1e2e6bb70);
    uVar3 = (uint)*(undefined8 *)(param_1 + 0x10);
  }
  if (((uVar3 >> 0x1d & 1) == 0) || (lVar2 = *(long *)(param_1 + 0xa8), lVar2 == 0)) {
    if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18ee3bed0);
      (*pcVar1)();
    }
  }
  else {
    func_0x000190041890();
    func_0x00019010cd00();
    func_0x0001900514a0(param_3,param_2,lVar2,&cfstringStruct_1e2e6bb90);
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

