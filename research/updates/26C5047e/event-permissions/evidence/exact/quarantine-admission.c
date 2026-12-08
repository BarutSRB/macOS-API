
undefined8 _WSEventQuarantineDecideAdmission(long param_1,undefined8 param_2,undefined8 param_3)

{
  int iVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  ulong uVar4;
  
  iVar1 = _WSEventIsQuarantined();
  if (iVar1 != 0) {
    uVar2 = _CGXConnectionForConnectionID(param_2);
    uVar3 = _WSEventIsPerTargetPostableInteraction(param_1);
    uVar4 = _WSEventQuarantineCheck(param_1,uVar2,uVar3);
    if ((uVar4 & 1) == 0) {
      _WSEventQuarantineLogDrop(param_1,uVar2,param_3);
      return 0;
    }
    *(undefined8 *)(param_1 + 0xf8) = 0;
    *(undefined8 *)(param_1 + 0xf0) = 0;
    *(undefined8 *)(param_1 + 0x108) = 0;
    *(undefined8 *)(param_1 + 0x100) = 0;
  }
  return 1;
}

