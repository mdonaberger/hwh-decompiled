/* Function: FUN_10f8_02b6 at 10f8:02b6 */

void __cdecl16far FUN_10f8_02b6(int *param_1)

{
  ulong uVar1;
  int iVar2;
  int unaff_BP;
  long *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 == (int *)0x0) {
    return;
  }
  _local_8 = (long *)CONCAT22(((int *)param_1)[1],(long *)(*param_1 + 4));
  for (iVar2 = 0; iVar2 < **(int **)param_1; iVar2 = iVar2 + 1) {
    if (*_local_8 != 0) {
      *_local_8 = 0;
    }
    uVar1 = (ulong)_local_8 >> 0x10;
    _local_8 = (long *)CONCAT22((int)uVar1,local_8 + 1);
  }
  **(undefined2 **)param_1 = 0;
  return;
}


