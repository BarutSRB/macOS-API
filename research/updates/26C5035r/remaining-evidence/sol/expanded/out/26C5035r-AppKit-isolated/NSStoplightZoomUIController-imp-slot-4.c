
/* WARNING: Removing unreachable block (ram,0x00018b4f0dc0) */

void NSStoplightZoomUIController_imp_slot_4
               (undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  long lVar1;
  long lVar2;
  long extraout_x8;
  undefined1 auStack_b0 [128];
  
  lVar1 = func_0x0001900f6710(0);
  lVar2 = *(long *)(lVar1 + -8);
  (*pcRam00000001e2111118)(*(undefined8 *)(lVar2 + 0x40));
  func_0x0001900f66d0(auStack_b0 + (0x80 - (extraout_x8 + 0xfU & 0xfffffffffffffff0)),param_3);
  (**(code **)(lVar2 + 8))(auStack_b0 + (0x80 - (extraout_x8 + 0xfU & 0xfffffffffffffff0)),lVar1);
  return;
}

