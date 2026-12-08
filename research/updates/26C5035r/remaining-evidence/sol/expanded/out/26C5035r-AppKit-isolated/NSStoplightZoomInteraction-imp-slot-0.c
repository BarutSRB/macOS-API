
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void NSStoplightZoomInteraction_imp_slot_0(undefined8 param_1)

{
  code *pcVar1;
  undefined8 uVar2;
  long lVar3;
  ulong unaff_x30;
  
  uVar2 = ___swift_instantiateConcreteTypeFromMangledNameV2_18b21978c(0x1ed9999e0,&UNK_18b7e2c70);
  lVar3 = func_0x000190109580(uVar2,0x28,7);
  uVar2 = _UNK_18b7e1590;
  *(undefined8 *)(lVar3 + 0x18) = _UNK_18b7e1598;
  *(undefined8 *)(lVar3 + 0x10) = uVar2;
  func_0x000190062d00(param_1);
  uVar2 = func_0x000190108f50();
  *(undefined8 *)(lVar3 + 0x20) = uVar2;
  uVar2 = __s6AppKit21NSHorizontalDirectionO3SetV6update4withACSgACn_tF_anon41_18b223a9c
                    (0,0x1eb4c97b0,0x1e076f708);
  func_0x0001900fc9f0(lVar3,uVar2);
  func_0x000190109b00(lVar3);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x18b52ac10);
    (*pcVar1)();
  }
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

