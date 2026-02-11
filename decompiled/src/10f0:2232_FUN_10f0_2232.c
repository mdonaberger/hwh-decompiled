/* Function: FUN_10f0_2232 at 10f0:2232 */

void __cdecl16far FUN_10f0_2232(long *param_1)

{
  long lVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  lVar1 = *param_1;
  if (lVar1 != 0) {
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    if ((char)((long *)param_1)[1] != '\x02') {
      *(undefined1 *)((int)lVar1 + 3) = (char)((long *)param_1)[1];
    }
    FUN_10f0_18f4((int)lVar1);
  }
  return;
}


