
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong _SLSSetAccessibilityTouchEnabled(undefined1 param_1)

{
  ulong uVar1;
  undefined8 uVar2;
  long lVar3;
  undefined8 uVar4;
  ulong uVar5;
  ulong uVar6;
  undefined8 local_50;
  undefined4 local_48;
  undefined4 uStack_44;
  undefined4 local_40;
  undefined4 uStack_3c;
  undefined8 local_38;
  undefined1 local_30;
  undefined2 local_2f;
  undefined1 local_2d;
  long local_28;
  
  local_28 = *_DAT_1e01cbd68;
  local_48 = _CGSGetMainConnectionMachPort();
  local_38 = *_DAT_1e01cbf70;
  local_2f = 0;
  local_2d = 0;
  local_50 = DAT_182c55490;
  local_40 = 0;
  uStack_3c = 0x77b8;
  uStack_44 = 0;
  local_30 = param_1;
  func_0x000188078e60(&local_50);
  uVar1 = func_0x000188076b70(&local_50,1,0x24,0,0,0,0);
  if (*_DAT_1e01cbd68 == local_28) {
    return uVar1;
  }
  uVar2 = func_0x00018806c140();
  lVar3 = func_0x000188018410();
  if (lVar3 == *_DAT_1e017a1b0) {
    uVar1 = 0;
  }
  else {
    lVar3 = func_0x000188018410(uVar2);
    if (lVar3 == *_DAT_1e017a1a8) {
      uVar1 = 0;
    }
    else {
      lVar3 = func_0x000188018410(uVar2);
      if (lVar3 == *_DAT_1e017a1a0) {
        uVar1 = 0;
      }
      else {
        lVar3 = func_0x000188018410(uVar2);
        if (lVar3 == *_DAT_1e017a198) {
          uVar1 = 0;
        }
        else {
          lVar3 = func_0x000188018410(uVar2);
          if (lVar3 != *_DAT_1e017a190) {
            lVar3 = func_0x000188018410(uVar2);
            if ((lVar3 == *_DAT_1e017a140) ||
               (lVar3 = func_0x000188018410(uVar2), lVar3 == *_DAT_1e017a148)) {
              uVar1 = 0;
              uVar6 = 0xc;
            }
            else {
              lVar3 = func_0x000188018410(uVar2);
              if ((lVar3 == *_DAT_1e017a168) ||
                 ((lVar3 = func_0x000188018410(uVar2), lVar3 == *_DAT_1e017a160 ||
                  (lVar3 = func_0x000188018410(uVar2), lVar3 == *_DAT_1e017a158)))) {
                uVar1 = 0;
                uVar6 = 10;
              }
              else {
                lVar3 = func_0x000188018410(uVar2);
                uVar6 = 10;
                if (lVar3 != *_DAT_1e017a150) {
                  uVar6 = 8;
                }
                uVar1 = 0x100000000;
              }
            }
            goto LAB_1829161e8;
          }
          uVar1 = 0x100000000;
        }
      }
    }
  }
  uVar6 = 8;
LAB_1829161e8:
  uVar4 = func_0x0001880802d0(&cfstringStruct_1e2256670);
  uVar5 = func_0x00018806eaa0(uVar2,uVar4);
  if ((uVar5 & 1) != 0) {
    uVar6 = func_0x00018806ea50(uVar2,uVar4);
  }
  return uVar6 & 0xffffffff | uVar1;
}

