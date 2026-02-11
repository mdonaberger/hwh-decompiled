/* Function: FUN_1120_1b62 at 1120:1b62 */

void __cdecl16far FUN_1120_1b62(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = *(int *)((int)param_1 + 2);
  for (iVar2 = 0; iVar2 < iVar1; iVar2 = iVar2 + 1) {
    *(undefined4 *)((int)param_1 + iVar2 * 4 + 4) = 0x4000000;
  }
  return;
}


