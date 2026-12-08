
/* WARNING: Control flow encountered bad instruction data */

void NSStoplightZoomUIController_imp_slot_2(long param_1)

{
  code *pcVar1;
  ulong unaff_x30;
  
  func_0x000190108f10(*(undefined8 *)(param_1 + lRam00000001eb4c8470));
  func_0x000190108f10(*(undefined8 *)(param_1 + lRam00000001eb4c8468));
  func_0x000190108f10(*(undefined8 *)(param_1 + lRam00000001eb4c8478));
  func_0x000190108f10(*(undefined8 *)(param_1 + lRam00000001eb4c8480));
  ___swift_instantiateConcreteTypeFromMangledNameV2_anon6_18b219a74
            (param_1 + lRam00000001eb4c8488,0x1ed99bec0,&UNK_18b7d7500);
  ___swift_instantiateConcreteTypeFromMangledNameV2_anon6_18b219a74
            (param_1 + lRam00000001eb4c8498,0x1ed99bec0,&UNK_18b7d7500);
  ___swift_instantiateConcreteTypeFromMangledNameV2_anon6_18b219a74
            (param_1 + lRam00000001eb4c84a0,0x1ed99bec0,&UNK_18b7d7500);
  ___swift_instantiateConcreteTypeFromMangledNameV2_anon6_18b219a74
            (param_1 + lRam00000001eb4c84a8,0x1ed99bec0,&UNK_18b7d7500);
  ___swift_instantiateConcreteTypeFromMangledNameV2_anon6_18b219a74
            (param_1 + lRam00000001eb4c84b0,0x1ed99bec0,&UNK_18b7d7500);
  ___swift_instantiateConcreteTypeFromMangledNameV2_anon6_18b219a74
            (param_1 + lRam00000001eb4c84b8,0x1ed99bec0,&UNK_18b7d7500);
  ___swift_instantiateConcreteTypeFromMangledNameV2_anon6_18b219a74
            (param_1 + lRam00000001eb4c84c0,0x1ed99bec0,&UNK_18b7d7500);
  func_0x000190108f10(*(undefined8 *)(param_1 + lRam00000001eb4c8458));
  func_0x0001901095f0(*(undefined8 *)(param_1 + lRam00000001eb4c8450));
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b4e9de0);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

