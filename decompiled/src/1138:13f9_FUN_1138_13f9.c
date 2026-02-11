/* Function: FUN_1138_13f9 at 1138:13f9 */

void __cdecl16near
FUN_1138_13f9(undefined2 param_1,undefined2 param_2,code *param_3,undefined2 param_4,uint param_5)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 in_DX;
  uint local_6;
  
  iVar2 = FUN_1000_1b2b();
  uVar1 = *(undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar2 + 8) + 6);
  local_6 = param_5 & 1;
  if ((param_5 & 4) != 0) {
    local_6 = local_6 | 2;
  }
  if ((param_5 & 2) != 0) {
    local_6 = local_6 | 4;
  }
  if ((param_5 & 0x20) != 0) {
    local_6 = local_6 | 8;
  }
  switch(local_6) {
  case 0:
    (*param_3)(param_1);
    break;
  case 1:
    (*param_3)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,param_1);
    break;
  case 2:
    (*param_3)(param_1,param_2);
    break;
  case 3:
    (*param_3)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,param_1,param_2);
    break;
  case 4:
    (*param_3)(param_1);
    break;
  case 5:
    (*param_3)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,param_1);
    break;
  case 6:
  case 10:
    (*param_3)(param_1,param_2);
    break;
  case 7:
    (*param_3)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,param_1,param_2);
    break;
  case 8:
    (*param_3)((char *)s_AnimateIdle_____a_>things__1150_114b + 5);
  }
  return;
}


