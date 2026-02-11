/* Function: FUN_10f0_35b3 at 10f0:35b3 */

void __cdecl16far FUN_10f0_35b3(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(long *)(iVar1 + 8) != 0) {
    FUN_1128_0060(*(undefined2 *)(iVar1 + 8),*(undefined2 *)(iVar1 + 10));
    *(undefined4 *)(iVar1 + 8) = 0;
  }
  return;
}


