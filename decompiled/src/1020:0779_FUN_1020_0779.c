/* Function: FUN_1020_0779 at 1020:0779 */

void __cdecl16far FUN_1020_0779(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(char *)(iVar1 + 0x2e) == '\0') {
    FUN_1020_01b0(iVar1,uVar2,iVar1 + 0xc,uVar2);
    *(undefined1 *)(iVar1 + 0x2e) = 1;
    *(undefined1 *)0xfee = 1;
  }
  return;
}


