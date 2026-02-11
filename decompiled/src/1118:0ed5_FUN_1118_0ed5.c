/* Function: FUN_1118_0ed5 at 1118:0ed5 */

undefined2 __cdecl16far FUN_1118_0ed5(int *param_1)

{
  int *piVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  piVar1 = (int *)param_1;
  if ((piVar1[1] < piVar1[3]) && (*param_1 < piVar1[2])) {
    uVar2 = 0;
  }
  else {
    uVar2 = 1;
  }
  return uVar2;
}


