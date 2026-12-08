
void __ZNK2CA6Render21GainMapExclusionLayer6encodeEPNS0_7EncoderE(long param_1,long param_2)

{
  long lVar1;
  undefined4 uVar2;
  undefined1 uVar3;
  code *pcVar4;
  undefined1 *puVar5;
  undefined4 *puVar6;
  ulong unaff_x30;
  
  __ZNK2CA6Render6Object6encodeEPNS0_7EncoderE();
  uVar3 = *(undefined1 *)(param_1 + 0x10);
  puVar5 = *(undefined1 **)(param_2 + 0x20);
  if (*(undefined1 **)(param_2 + 0x28) < puVar5 + 1) {
    __ZN2CA6Render7Encoder4growEm(param_2,1);
    puVar5 = *(undefined1 **)(param_2 + 0x20);
  }
  *(undefined1 **)(param_2 + 0x20) = puVar5 + 1;
  *puVar5 = uVar3;
  uVar2 = *(undefined4 *)(param_1 + 0x14);
  puVar6 = *(undefined4 **)(param_2 + 0x20);
  if (*(undefined4 **)(param_2 + 0x28) < puVar6 + 1) {
    __ZN2CA6Render7Encoder4growEm(param_2,4);
    puVar6 = *(undefined4 **)(param_2 + 0x20);
  }
  *puVar6 = uVar2;
  lVar1 = *(long *)(param_2 + 0x20);
  puVar6 = (undefined4 *)(lVar1 + 4);
  *(undefined4 **)(param_2 + 0x20) = puVar6;
  uVar2 = *(undefined4 *)(param_1 + 0x18);
  if (*(ulong *)(param_2 + 0x28) < lVar1 + 8U) {
    __ZN2CA6Render7Encoder4growEm(param_2,4);
    puVar6 = *(undefined4 **)(param_2 + 0x20);
  }
  *puVar6 = uVar2;
  *(long *)(param_2 + 0x20) = *(long *)(param_2 + 0x20) + 4;
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar4 = (code *)SoftwareBreakpoint(0xc471,0x18e19e650);
    (*pcVar4)();
  }
  __ZN2CA6Render7Encoder19encode_sanity_checkEv(param_2);
  return;
}

