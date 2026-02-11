/* Function: FUN_1128_1109 at 1128:1109 */

void __cdecl16far FUN_1128_1109(int param_1,undefined1 param_2,int *param_3)

{
  int *piVar1;
  undefined2 uVar2;
  int unaff_SS;
  int local_c;
  int local_a;
  int *local_8;
  
  local_8 = (int *)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 3);
  FUN_1000_41cb();
  local_8 = &local_c;
  local_a = CONCAT11((char)((uint)local_8 >> 8),param_2);
  local_c = param_1;
  FUN_1128_10d7();
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  piVar1 = (int *)param_3;
  piVar1[1] = piVar1[1] - local_a;
  *param_3 = *param_3 - local_c;
  piVar1[3] = piVar1[3] - unaff_SS;
  piVar1[2] = piVar1[2] - (int)local_8;
  return;
}


