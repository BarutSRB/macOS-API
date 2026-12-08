
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Possible PIC construction at 0x00018ab58d50: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018ab58d9c: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018ab58de0: Changing call to branch */
/* WARNING: Possible PIC construction at 0x00018ab58df4: Changing call to branch */
/* WARNING: Removing unreachable block (ram,0x00018ab58de4) */
/* WARNING: Removing unreachable block (ram,0x00018ab58da0) */
/* WARNING: Removing unreachable block (ram,0x00018ab58dec) */
/* WARNING: Removing unreachable block (ram,0x00018ab58dbc) */
/* WARNING: Removing unreachable block (ram,0x00018ab58d54) */
/* WARNING: Removing unreachable block (ram,0x00018ab58df8) */
/* WARNING: Removing unreachable block (ram,0x00018ab58e34) */
/* WARNING: Removing unreachable block (ram,0x00018ab58e30) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __NSAnchoredChildWindow__dismissManagedChildWindow__18ab58ce8(long param_1)

{
  long lVar1;
  undefined1 auVar2 [16];
  
  lVar1 = (long)___MergedGlobals;
  if (*(long *)(param_1 + lVar1) != 0) {
    func_0x000190068430();
    func_0x000190108d50();
    func_0x00019004ea80(*(undefined8 *)(param_1 + lVar1));
    func_0x00018a4334b8();
    auVar2 = func_0x000190108d50();
    func_0x00019006dc80(auVar2._0_8_,auVar2._8_8_,param_1,
                        __NSViewGeometryInWindowDidChangeNotification,
                        *(undefined8 *)(param_1 + lVar1));
                    /* WARNING: Bad instruction - Truncating control flow here */
    halt_baddata();
  }
  return;
}

