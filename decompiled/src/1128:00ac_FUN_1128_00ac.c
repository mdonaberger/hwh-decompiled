/* Function: FUN_1128_00ac at 1128:00ac */

void __cdecl16far FUN_1128_00ac(undefined4 *param_1)

{
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((*(int *)*param_1 == 0x7fff) && (*(int *)((int)*param_1 + 10) != 0)) {
    DELETEOBJECT();
  }
  FUN_1120_0e6c((undefined4 *)param_1,param_1._2_2_,10);
  *(undefined2 *)*param_1 = 10;
  return;
}


