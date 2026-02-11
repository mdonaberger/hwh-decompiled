/* Function: FUN_1128_0060 at 1128:0060 */

void __cdecl16far FUN_1128_0060(undefined4 *param_1)

{
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((*(int *)*param_1 == 0x7fff) && (*(int *)((int)*param_1 + 10) != 0)) {
    DELETEOBJECT(0x1000,*(undefined2 *)((int)*param_1 + 10));
  }
  FUN_1120_0ddd((undefined4 *)param_1,param_1._2_2_);
  return;
}


