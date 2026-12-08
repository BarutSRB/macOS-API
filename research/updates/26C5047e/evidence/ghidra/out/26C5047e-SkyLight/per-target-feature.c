
bool _WSIsPerTargetTCCSupportAvailable(void)

{
  int iVar1;
  
  if (___PerTargetTCCSupportStorage == '\0') {
    iVar1 = __WSFeatureAvailabilityComputeBool
                      (&cfstringStruct_1e22697d8,1,0,&___PerTargetTCCSupportStorage,
                       &_PerTargetTCCSupportDefaultValueFunction);
    return iVar1 != 0;
  }
  return ___PerTargetTCCSupportStorage != '\x02';
}

