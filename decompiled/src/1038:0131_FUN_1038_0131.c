/* Function: FUN_1038_0131 at 1038:0131 */

void __cdecl16far FUN_1038_0131(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(char *)(iVar1 + 0x1c) != '\0') {
    FUN_1038_01d7(*(undefined2 *)(iVar1 + 0x1d),*(undefined4 *)(iVar1 + 0x1f));
  }
  return;
}


