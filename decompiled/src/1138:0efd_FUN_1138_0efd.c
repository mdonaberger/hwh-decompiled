/* Function: FUN_1138_0efd at 1138:0efd */

void __cdecl16near
FUN_1138_0efd(undefined4 param_1,undefined2 param_2,undefined2 param_3,code *param_4,
             undefined2 param_5,uint param_6)

{
  undefined2 uVar1;
  uint uVar2;
  int iVar3;
  undefined2 in_DX;
  uint local_6;
  
  iVar3 = FUN_1000_1b2b();
  uVar1 = *(undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar3 + 8) + 6);
  local_6 = param_6 & 1;
  if ((param_6 & 4) != 0) {
    local_6 = local_6 | 2;
  }
  uVar2 = local_6;
  if (((param_6 & 2) != 0) && (uVar2 = local_6 | 4, (param_6 & 0x100) == 0)) {
    uVar2 = local_6 | 0x24;
  }
  local_6 = uVar2;
  if ((param_6 & 0x20) != 0) {
    local_6 = local_6 | 8;
  }
  if ((param_6 & 0x80) != 0) {
    local_6 = local_6 | 0x10;
  }
  if ((param_6 & 0x1000) == 0) {
    switch(local_6) {
    case 0:
      (*param_4)((undefined2)param_1,param_2);
      break;
    case 1:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,(undefined2)param_1,
                 param_2);
      break;
    case 2:
      (*param_4)((undefined2)param_1,param_1._2_2_,param_2,param_3);
      break;
    case 3:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,(undefined2)param_1,
                 param_1._2_2_,param_2,param_3);
      break;
    case 4:
      (*param_4)((undefined2)param_1,param_2);
      break;
    case 5:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,(undefined2)param_1,
                 param_2);
      break;
    case 6:
      (*param_4)((undefined2)param_1,param_1._2_2_,param_2,param_3);
      break;
    case 7:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,(undefined2)param_1,
                 param_1._2_2_,param_2,param_3);
      break;
    case 8:
      (*param_4)();
      break;
    case 10:
      (*param_4)((undefined2)param_1,param_1._2_2_,param_2,param_3);
      break;
    case 0x10:
      (*param_4)(param_2);
      break;
    case 0x11:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,param_2);
      break;
    case 0x12:
      (*param_4)(param_2,param_3,uVar1);
      break;
    case 0x13:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,param_2,param_3,uVar1);
      break;
    case 0x14:
      (*param_4)(param_2);
      break;
    case 0x15:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,param_2);
      break;
    case 0x16:
      (*param_4)(param_2,param_3,uVar1);
      break;
    case 0x17:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,param_2,param_3,uVar1);
    }
  }
  else {
    switch(local_6) {
    case 0:
      (*param_4)((undefined2)param_1,0,param_2);
      break;
    case 1:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,(undefined2)param_1,0,
                 param_2);
      break;
    case 2:
      (*param_4)((undefined2)param_1,param_1._2_2_,0,param_2,param_3);
      break;
    case 3:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,(undefined2)param_1,
                 param_1._2_2_,0,param_2,param_3);
      break;
    case 4:
      (*param_4)((undefined2)param_1,param_2,0);
      break;
    case 5:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,(undefined2)param_1,
                 param_2,0);
      break;
    case 6:
      (*param_4)((undefined2)param_1,param_1._2_2_,param_2,param_3,0);
      break;
    case 7:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,(undefined2)param_1,
                 param_1._2_2_,param_2,param_3,0);
      break;
    case 8:
      (*param_4)();
      break;
    case 9:
    case 0xb:
    case 0xc:
    case 0xd:
    case 0xe:
    case 0xf:
      break;
    case 10:
      (*param_4)((undefined2)param_1,param_1._2_2_,param_2,param_3);
      break;
    case 0x10:
      (*param_4)(0,param_2);
      break;
    case 0x11:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,0,param_2);
      break;
    case 0x12:
      (*param_4)(0,param_2,param_3,uVar1);
      break;
    case 0x13:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,0,param_2,param_3,uVar1
                );
      break;
    case 0x14:
      (*param_4)(param_2,0);
      break;
    case 0x15:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,param_2,0);
      break;
    case 0x16:
      (*param_4)(param_2,param_3,0,uVar1);
      break;
    case 0x17:
      (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,param_2,param_3,0,uVar1
                 ,(char *)s_AnimateIdle_____a_>things__1150_114b + 5);
    }
  }
  return;
}


