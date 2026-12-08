
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018b6065c0: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b60660c: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b60669c: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b6066c4: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b606774: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b6067ac: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b6067e0: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b606828: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b606854: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b60686c: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b60688c: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b6068b8: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b6068c8: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018b606914: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018b6068cc) */
/* WARNING: Removing unreachable block (ram,0x00018b606904) */
/* WARNING: Removing unreachable block (ram,0x00018b606900) */
/* WARNING: Removing unreachable block (ram,0x00018b6068bc) */
/* WARNING: Removing unreachable block (ram,0x00018b606890) */
/* WARNING: Removing unreachable block (ram,0x00018b606908) */
/* WARNING: Removing unreachable block (ram,0x00018b6068a4) */
/* WARNING: Removing unreachable block (ram,0x00018b606870) */
/* WARNING: Removing unreachable block (ram,0x00018b60682c) */
/* WARNING: Removing unreachable block (ram,0x00018b606858) */
/* WARNING: Removing unreachable block (ram,0x00018b606840) */
/* WARNING: Removing unreachable block (ram,0x000190107100) */
/* WARNING: Removing unreachable block (ram,0x00018b6067e4) */
/* WARNING: Removing unreachable block (ram,0x00018b606880) */
/* WARNING: Removing unreachable block (ram,0x00018b606810) */
/* WARNING: Removing unreachable block (ram,0x00018b6067b0) */
/* WARNING: Removing unreachable block (ram,0x00018b606778) */
/* WARNING: Removing unreachable block (ram,0x00018b606798) */
/* WARNING: Removing unreachable block (ram,0x00018b6066c8) */
/* WARNING: Removing unreachable block (ram,0x00018b60670c) */
/* WARNING: Removing unreachable block (ram,0x00018b606714) */
/* WARNING: Removing unreachable block (ram,0x00018b606954) */
/* WARNING: Removing unreachable block (ram,0x00018b606964) */
/* WARNING: Removing unreachable block (ram,0x00018b606718) */
/* WARNING: Removing unreachable block (ram,0x00018b6067a0) */
/* WARNING: Removing unreachable block (ram,0x00018b606720) */
/* WARNING: Removing unreachable block (ram,0x00018b606968) */
/* WARNING: Removing unreachable block (ram,0x00018b606728) */
/* WARNING: Removing unreachable block (ram,0x00018b606788) */
/* WARNING: Removing unreachable block (ram,0x00018b606740) */
/* WARNING: Removing unreachable block (ram,0x00018b60678c) */
/* WARNING: Removing unreachable block (ram,0x00018b60674c) */
/* WARNING: Removing unreachable block (ram,0x00018b606704) */
/* WARNING: Removing unreachable block (ram,0x00018b6066a0) */
/* WARNING: Removing unreachable block (ram,0x00018b606610) */
/* WARNING: Removing unreachable block (ram,0x00018b606648) */
/* WARNING: Removing unreachable block (ram,0x00018b6065c4) */
/* WARNING: Removing unreachable block (ram,0x00018b606918) */
/* WARNING: Removing unreachable block (ram,0x00018b60691c) */
/* WARNING: Removing unreachable block (ram,0x00018b606950) */
/* WARNING: Removing unreachable block (ram,0x00018b60694c) */

void h010(undefined8 param_1)

{
  long unaff_x20;
  
  if (*(long *)(unaff_x20 + lRam00000001eb505aa8) != 0) {
    func_0x000190048150();
  }
  h002();
  func_0x000190108d70(uRam00000001e078fd70);
  func_0x000190058ce0();
  func_0x00018b3437cc(0);
  func_0x000190108d70();
  func_0x000190058ce0();
  func_0x0001900f6c80(param_1);
  func_0x00018b34356c();
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}

