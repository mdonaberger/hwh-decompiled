/* Function: FUN_1098_1744 at 1098:1744 */

void __cdecl16far FUN_1098_1744(int *param_1)

{
  int unaff_BP;
  undefined2 uVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*param_1 != 0) {
    if (*param_1 == 2) {
      uVar1 = (undefined2)((ulong)param_1 >> 0x10);
      FUN_1098_14d0(((int *)param_1)[1],((int *)param_1)[2]);
    }
    else {
      FUN_1098_125e(0,0,0,0);
    }
    *param_1 = 0;
  }
  return;
}


