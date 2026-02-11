/* Function: FUN_1020_2271 at 1020:2271 */

undefined2 __cdecl16far FUN_1020_2271(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(long *)(iVar1 + 0x14) != 0) {
    uVar2 = FUN_10f0_4eed(*(undefined2 *)(iVar1 + 0x14),*(undefined2 *)(iVar1 + 0x16));
    return uVar2;
  }
  return 0;
}


