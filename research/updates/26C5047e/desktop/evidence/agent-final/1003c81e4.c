
void FUN_1003c81e4(undefined8 param_1)

{
  undefined8 uVar1;
  undefined8 uVar2;
  long extraout_x8;
  long extraout_x9;
  long extraout_x16;
  long lVar3;
  
  uVar1 = FUN_1003fc0fc(0);
  FUN_100014444();
  (*(code *)PTR____chkstk_darwin_1005df8e0)(*(undefined8 *)(extraout_x16 + 0x40));
  FUN_10001409c();
  lVar3 = extraout_x9 - extraout_x8;
  FUN_1003ceaf8(param_1,lVar3,FUN_1001cf99c);
  uVar2 = FUN_1003aa5bc(0);
  _swift_storeEnumTagMultiPayload(lVar3,uVar2,0xb);
  _swift_storeEnumTagMultiPayload(lVar3,uVar1,1);
  FUN_1003c807c(lVar3);
  FUN_1003cea04(lVar3,FUN_1003fc0fc);
  return;
}

