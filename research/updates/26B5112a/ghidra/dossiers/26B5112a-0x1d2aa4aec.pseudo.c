
/* WARNING: Removing unreachable block (ram,0x0001d2aa4c1c) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

char FUN_1d2aa4aec(long param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 uVar1;
  long lVar2;
  long lVar3;
  long lVar4;
  long lVar5;
  ulong uVar6;
  char local_61 [16];
  char local_51;
  
  uVar1 = _DAT_1e016dcd0;
  func_0x0001d8109f70(_DAT_1e016dcd0);
  lVar2 = param_1;
  func_0x0001d810a2c0(param_1,uVar1);
  if (lVar2 == 0) {
    FUN_1d2a1ef3c();
    func_0x0001d8109310();
    if (lVar2 != 0) {
      lVar3 = 0;
      func_0x0001d8108020();
      uVar6 = (ulong)*(uint *)(lVar3 + 0x30);
      func_0x0001d810a0f0();
      func_0x0001d8108010();
      lVar4 = lVar2;
      func_0x0001d8109f90(lVar2);
      func_0x0001d81082d0(lVar2);
      lVar5 = lVar4;
      func_0x0001d8109f80(lVar4);
      FUN_1d2aba8a8();
      func_0x0001d8108000(&local_51,&DAT_1e82874b0,lVar2,uVar6,&DAT_1e82874b0,lVar5);
      func_0x0001d8109f80(param_1);
      func_0x0001d810a480(lVar3);
      func_0x0001d8109f80(lVar4);
      FUN_1d29f3b90(lVar2,uVar6);
      return local_51;
    }
    func_0x0001d810a150(param_3);
    func_0x0001d8109f80(param_1);
  }
  else {
    FUN_1d2aba8a8();
    func_0x0001d811e3c0(local_61,&DAT_1e82874b0,param_2,param_3,&DAT_1e82874b0,lVar2);
    func_0x0001d8109f80(param_1);
    if (local_61[0] != '\x02') {
      return local_61[0];
    }
    func_0x0001d810a150(param_3);
  }
  return '\0';
}

