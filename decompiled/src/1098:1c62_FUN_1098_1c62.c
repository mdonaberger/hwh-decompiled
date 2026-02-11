/* Function: FUN_1098_1c62 at 1098:1c62 */

void __cdecl16far FUN_1098_1c62(int *param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 uVar2;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = FUN_1128_078b((int *)param_1,param_1._2_2_);
  uVar2 = GETSTOCKOBJECT((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10,4);
  if (iVar1 == 0) {
    FUN_1098_183d(*param_1 + 2,((int *)param_1)[1],uVar2,param_2);
  }
  else {
    FRAMERGN((char *)s_AppEventMessage_1150_11da + 6,param_2,param_2,uVar2,iVar1);
  }
  return;
}


