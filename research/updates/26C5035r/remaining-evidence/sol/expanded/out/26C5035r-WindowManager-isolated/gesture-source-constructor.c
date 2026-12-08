
void gesture_source_constructor(undefined1 *param_1,uint param_2,uint param_3)

{
  bool bVar1;
  undefined1 uVar2;
  undefined1 uVar3;
  
  bVar1 = (param_3 & 1) == 0;
  uVar2 = 2;
  if (bVar1) {
    uVar2 = 0;
  }
  uVar3 = 3;
  if (!bVar1) {
    uVar3 = 1;
  }
  if ((param_2 & 1) == 0) {
    uVar2 = uVar3;
  }
  *param_1 = uVar2;
  return;
}

