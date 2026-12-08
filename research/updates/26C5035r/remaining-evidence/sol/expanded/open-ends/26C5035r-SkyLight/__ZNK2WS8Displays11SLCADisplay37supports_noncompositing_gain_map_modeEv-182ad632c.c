
byte __ZNK2WS8Displays11SLCADisplay37supports_noncompositing_gain_map_modeEv(long *param_1)

{
  ulong uVar1;
  byte bVar2;
  
  uVar1 = (**(code **)(*param_1 + 0x248))();
  if ((uVar1 & 1) == 0) {
    if (__ZZL40ca_supports_noncompositing_gain_map_modevE4once != -1) {
      func_0x000188076560(&__ZZL40ca_supports_noncompositing_gain_map_modevE4once,
                          &___block_literal_global_1358);
    }
    bVar2 = __ZZL40ca_supports_noncompositing_gain_map_modevE13spi_supported;
  }
  else {
    bVar2 = 0;
  }
  return bVar2 & 1;
}

