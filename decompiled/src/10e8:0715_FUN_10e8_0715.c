/* Function: FUN_10e8_0715 at 10e8:0715 */

void __cdecl16far FUN_10e8_0715(int *param_1)

{
  int iVar1;
  int iVar2;
  int unaff_BP;
  int iVar3;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  for (iVar3 = 0; iVar3 < *param_1; iVar3 = iVar3 + 1) {
    iVar2 = ((int *)param_1)[iVar3 * 2 + 2];
    iVar1 = ((int *)param_1)[iVar3 * 2 + 1];
    if (*(long *)(iVar1 + 2) != 0) {
      FUN_1120_0ddd(*(undefined2 *)(iVar1 + 2),*(undefined2 *)(iVar1 + 4));
    }
    FUN_1120_0833(iVar2);
    iVar2 = FUN_1120_0284();
    if (iVar2 != 0) {
      FUN_1120_0284();
      FUN_1050_19ba((char *)s_Memory_error__1150_2af8);
    }
  }
  FUN_1120_0833((int *)param_1,param_1._2_2_);
  iVar3 = FUN_1120_0284();
  if (iVar3 != 0) {
    FUN_1120_0284();
    FUN_1050_19ba((char *)s_Memory_error__1150_2b18);
  }
  *(undefined2 *)0x631e = 0;
  return;
}


