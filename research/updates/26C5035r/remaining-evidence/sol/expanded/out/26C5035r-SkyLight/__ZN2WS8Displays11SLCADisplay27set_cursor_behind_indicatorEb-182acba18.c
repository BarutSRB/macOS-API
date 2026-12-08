
uint __ZN2WS8Displays11SLCADisplay27set_cursor_behind_indicatorEb(long param_1,undefined8 param_2)

{
  uint uVar1;
  undefined8 uVar2;
  
  uVar2 = func_0x0001880802d0(&cfstringStruct_1e225c870);
  uVar1 = func_0x00018806eaa0(*(undefined8 *)(param_1 + 0x408),uVar2);
  if ((uVar1 & 1) != 0) {
    func_0x00018806ea50(*(undefined8 *)(param_1 + 0x408),uVar2,param_2);
  }
  return uVar1 & 1;
}

