
void __ZNK2CA6Render12GainMapLayer6encodeEPNS0_7EncoderE(long param_1,long param_2)

{
  undefined4 uVar1;
  undefined1 uVar2;
  code *pcVar3;
  undefined1 *puVar4;
  undefined4 *puVar5;
  ulong unaff_x30;
  
  __ZNK2CA6Render6Object6encodeEPNS0_7EncoderE();
  uVar2 = *(undefined1 *)(param_1 + 0x10);
  puVar4 = *(undefined1 **)(param_2 + 0x20);
  if (*(undefined1 **)(param_2 + 0x28) < puVar4 + 1) {
    __ZN2CA6Render7Encoder4growEm(param_2,1);
    puVar4 = *(undefined1 **)(param_2 + 0x20);
  }
  *(undefined1 **)(param_2 + 0x20) = puVar4 + 1;
  *puVar4 = uVar2;
  uVar1 = *(undefined4 *)(param_1 + 0x14);
  puVar5 = *(undefined4 **)(param_2 + 0x20);
  if (*(undefined4 **)(param_2 + 0x28) < puVar5 + 1) {
    __ZN2CA6Render7Encoder4growEm(param_2,4);
    puVar5 = *(undefined4 **)(param_2 + 0x20);
  }
  *puVar5 = uVar1;
  *(long *)(param_2 + 0x20) = *(long *)(param_2 + 0x20) + 4;
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar3 = (code *)SoftwareBreakpoint(0xc471,0x18e19e1dc);
    (*pcVar3)();
  }
  __ZN2CA6Render7Encoder19encode_sanity_checkEv(param_2);
  return;
}

