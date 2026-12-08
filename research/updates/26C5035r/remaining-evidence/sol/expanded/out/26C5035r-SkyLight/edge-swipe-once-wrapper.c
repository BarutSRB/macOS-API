
void FUN_182bfa794(undefined8 param_1,long *param_2,undefined8 param_3,undefined8 param_4)

{
  code *pcVar1;
  long lVar2;
  undefined8 uVar3;
  ulong unaff_x30;
  
  if (*param_2 != -1) {
    func_0x000188077cf0(param_2,param_4);
  }
  lVar2 = func_0x00018807cd90(0);
  uVar3 = ___swift_project_value_buffer(lVar2,param_3);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x182bfa810);
    (*pcVar1)();
  }
                    /* WARNING: Could not recover jumptable at 0x000182bfa814. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(*(long *)(lVar2 + -8) + 0x10))(param_1,uVar3,lVar2);
  return;
}

