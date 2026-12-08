
void __ZN10CGSDecoder6decodeIhEEvPT_(undefined8 *param_1,undefined8 param_2)

{
  long lVar1;
  ulong uVar2;
  undefined8 uVar3;
  
  if (*(char *)(param_1 + 2) == '\x01') {
    lVar1 = param_1[1];
    __ZNKR2WS5CFRefIPK10__CFStringE3getEv(*param_1);
    uVar2 = func_0x000188072f30();
    if (uVar2 < lVar1 + 1U) {
      *(undefined1 *)(param_1 + 2) = 0;
    }
    else {
      uVar3 = __ZNKR2WS5CFRefIPK10__CFStringE3getEv(*param_1);
      func_0x00018807a4a0(uVar3,param_1[1],1,param_2);
      param_1[1] = param_1[1] + 1;
    }
  }
  return;
}

