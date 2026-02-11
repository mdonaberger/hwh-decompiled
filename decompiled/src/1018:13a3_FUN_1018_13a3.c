/* Function: FUN_1018_13a3 at 1018:13a3 */

void __cdecl16far FUN_1018_13a3(undefined2 *param_1,long param_2)

{
  undefined2 uVar1;
  int iVar2;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = FUN_10a0_16cf();
  *param_1 = uVar1;
  if (param_2 != 0) {
    uVar1 = (undefined2)((ulong)param_2 >> 0x10);
    iVar2 = (int)param_2;
    if (*(long *)(iVar2 + 8) != 0) {
      if (*(int *)((int)*(undefined4 *)(iVar2 + 8) + 0x3f) == -1) {
        return;
      }
      FUN_10a0_1745(*(undefined2 *)((int)*(undefined4 *)(iVar2 + 8) + 0x3f));
      return;
    }
  }
  FUN_10a0_1745(*(undefined2 *)0xf74);
  return;
}


