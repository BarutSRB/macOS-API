
void ___WMWindow__markServerPropertiesDirty__(long param_1,ulong param_2,ulong param_3)

{
  if (((*(byte *)(param_1 + 8) & 1) != 0) ||
     (___WMWindow__markServerPropertiesDirty___cold_1(param_2,param_1,param_1 + 8),
     (param_2 & 1) != 0)) {
    *(ulong *)(param_1 + 0x18) = *(ulong *)(param_1 + 0x18) | param_3;
  }
  return;
}

